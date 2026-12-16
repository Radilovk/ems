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

.field static final A_FEEL:I = 0x19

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

.field static final A_START:I = 0xb

.field static final A_STEP:I = 0x3

.field static final A_STOP:I = 0xf

.field static final A_TRAINING:I = 0x15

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

.field feelLine:Landroid/widget/TextView;

.field female:Z

.field footer:Landroid/widget/LinearLayout;

.field guestFemale:Z

.field header:Landroid/widget/LinearLayout;

.field hiding:Z

.field hint:Landroid/widget/TextView;

.field letter:Ljava/lang/String;

.field mac:Ljava/lang/String;

.field final main:Landroid/os/Handler;

.field final meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

.field pauseBtn:Landroid/widget/TextView;

.field prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

.field rhythm:Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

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
    .registers 6

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x3

    .line 142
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
    iput-boolean v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    .line 102
    iput-boolean v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->guestFemale:Z

    .line 105
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    .line 130
    new-array v0, v2, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    .line 131
    new-array v0, v2, [Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    .line 132
    new-array v0, v2, [Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    .line 133
    new-array v0, v2, [Landroid/view/View;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneBtns:[Landroid/view/View;

    .line 134
    new-array v0, v2, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    .line 135
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownOn:[I

    .line 138
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownState:I

    .line 139
    const/4 v0, -0x2

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownCur:I

    .line 143
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    .line 144
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->init(Landroid/content/Context;)V

    .line 145
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;-><init>(Z)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    .line 146
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-direct {v0, p1}, Lcom/isaigu/gymapp/bodytech/DwStore;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    .line 147
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Refresh;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Refresh;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwRun;-><init>(Lcom/isaigu/gymapp/bodytech/DwStore;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    .line 148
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
    .line 599
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 601
    :try_start_5
    invoke-static {}, Lcom/isaigu/gymapp/mgr/DataMgr;->getInstance()Lcom/isaigu/gymapp/mgr/DataMgr;

    move-result-object v1

    .line 602
    if-eqz v1, :cond_14

    iget-object v2, v1, Lcom/isaigu/gymapp/mgr/DataMgr;->trainUsers:Ljava/util/List;

    if-eqz v2, :cond_14

    iget-object v1, v1, Lcom/isaigu/gymapp/mgr/DataMgr;->trainUsers:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_14} :catch_1d

    .line 605
    :cond_14
    :goto_14
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$ByName;

    invoke-direct {v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$ByName;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 606
    return-object v0

    .line 603
    :catch_1d
    move-exception v1

    goto :goto_14
.end method

.method static bucket(I)I
    .registers 2

    .prologue
    .line 973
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
    .line 1390
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v1, v0

    .line 1391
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
    .line 1779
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

    .line 759
    move v0, v1

    :goto_2
    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    array-length v2, v2

    if-ge v0, v2, :cond_11

    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    aget-object v2, v2, v0

    if-ne v2, p0, :cond_e

    .line 760
    :goto_d
    return v0

    .line 759
    :cond_e
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_11
    move v0, v1

    .line 760
    goto :goto_d
.end method

.method static name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 592
    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->name:Ljava/lang/String;

    .line 593
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_10

    :cond_e
    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->nickName:Ljava/lang/String;

    .line 594
    :cond_10
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1e

    :cond_1c
    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->username:Ljava/lang/String;

    .line 595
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
    .line 779
    const/4 v0, 0x6

    if-ne p0, v0, :cond_6

    const-string v0, "\u0417\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0435"

    .line 781
    :goto_5
    return-object v0

    .line 780
    :cond_6
    const/4 v0, 0x7

    if-ne p0, v0, :cond_c

    const-string v0, "\u0411\u044a\u0440\u0437\u0438"

    goto :goto_5

    .line 781
    :cond_c
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/DwModel;->kind(I)Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->name:Ljava/lang/String;

    goto :goto_5
.end method

.method static weeks(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 977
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

    .line 978
    :goto_1a
    return-object v0

    .line 977
    :cond_1b
    const-string v0, " \u0441\u0435\u0434\u043c\u0438\u0446\u0438"

    goto :goto_12

    .line 978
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

    .line 1765
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_e

    const-string v0, "\u0441\u0435\u0433\u0430"

    .line 1775
    :goto_d
    return-object v0

    .line 1766
    :cond_e
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1767
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 1768
    invoke-virtual {v1, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1769
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 1770
    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v4

    sub-int/2addr v3, v4

    .line 1771
    invoke-virtual {v1, v5}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v0

    sub-int v0, v4, v0

    mul-int/lit16 v0, v0, 0x16d

    add-int/2addr v0, v3

    .line 1772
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

    .line 1773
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

    .line 1774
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

    .line 1775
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
    const/4 v3, 0x0

    const/4 v4, 0x2

    const-wide/16 v6, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1478
    invoke-static {p3}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 1479
    packed-switch p1, :pswitch_data_1bc

    .line 1598
    :cond_c
    :goto_c
    :pswitch_c
    return-void

    .line 1481
    :pswitch_d
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->closeTapped()V

    goto :goto_c

    .line 1484
    :pswitch_11
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->info()V

    goto :goto_c

    .line 1487
    :pswitch_15
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v2, 0x3

    if-ge v0, v2, :cond_c

    .line 1488
    if-ne p2, v1, :cond_20

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_c

    .line 1489
    :cond_20
    if-ne p2, v4, :cond_2a

    .line 1490
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    goto :goto_c

    .line 1493
    :cond_2a
    invoke-virtual {p0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_c

    .line 1496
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

    .line 1499
    :pswitch_44
    if-nez p2, :cond_4d

    move v0, v1

    :goto_47
    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->guestFemale:Z

    .line 1500
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pickClient(Lcom/isaigu/gymapp/bean/TrainUser;)V

    goto :goto_c

    :cond_4d
    move v0, v2

    .line 1499
    goto :goto_47

    .line 1503
    :pswitch_4f
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1504
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_5a
    :goto_5a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_89

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    .line 1505
    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v0

    .line 1506
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_86

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 1507
    :goto_7c
    invoke-interface {v4, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5a

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5a

    .line 1506
    :cond_86
    const-string v0, "#"

    goto :goto_7c

    .line 1509
    :cond_89
    invoke-static {v4}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 1510
    if-eqz p2, :cond_96

    add-int/lit8 v0, p2, -0x1

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_9e

    :cond_96
    move-object v0, v3

    :goto_97
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->letter:Ljava/lang/String;

    .line 1511
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1510
    :cond_9e
    add-int/lit8 v0, p2, -0x1

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_97

    .line 1515
    :pswitch_a7
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    aget-object v0, v0, p2

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 1516
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1519
    :pswitch_b2
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    aget-object v0, v0, p2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->programInfo(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V

    goto/16 :goto_c

    .line 1522
    :pswitch_bb
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    goto/16 :goto_c

    .line 1525
    :pswitch_c4
    invoke-virtual {p0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toggleZone(I)V

    goto/16 :goto_c

    .line 1528
    :pswitch_c9
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->startRun()V

    goto/16 :goto_c

    .line 1531
    :pswitch_ce
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->pause()V

    .line 1532
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto/16 :goto_c

    .line 1535
    :pswitch_d8
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 1536
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    .line 1537
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->start()V

    .line 1538
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto/16 :goto_c

    .line 1541
    :pswitch_eb
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->skip()V

    .line 1542
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto/16 :goto_c

    .line 1545
    :pswitch_f5
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    cmp-long v0, v0, v6

    if-nez v0, :cond_11e

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-wide v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v2

    const-wide v4, 0x3fe3333340000000L    # 0.6000000238418579

    mul-double/2addr v2, v4

    cmpg-double v0, v0, v2

    if-gez v0, :cond_11e

    .line 1546
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    .line 1547
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    const-string v1, "\u25a0  \u0421\u0438\u0433\u0443\u0440\u043d\u043e? \u0421\u043f\u0440\u0438"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_c

    .line 1550
    :cond_11e
    iput-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    .line 1551
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->stop()V

    .line 1552
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1555
    :pswitch_12b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraSheet()V

    goto/16 :goto_c

    .line 1558
    :pswitch_130
    if-ne p2, v1, :cond_139

    :goto_132
    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    .line 1559
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    :cond_139
    move v1, v2

    .line 1558
    goto :goto_132

    .line 1562
    :pswitch_13b
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    .line 1563
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v0, v6

    if-lez v0, :cond_14a

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->setContraOk(J)V

    .line 1564
    :cond_14a
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1567
    :pswitch_14f
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v1, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppCsection(J)Z

    move-result v1

    invoke-virtual {v0, v2, v3, p2, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->setBirth(JIZ)V

    .line 1568
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    goto/16 :goto_c

    .line 1571
    :pswitch_163
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    if-ne p2, v1, :cond_187

    move v0, v1

    :goto_16a
    invoke-virtual {v3, v4, v5, v0}, Lcom/isaigu/gymapp/bodytech/DwStore;->setCsection(JZ)V

    .line 1572
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppWeeks(J)I

    move-result v0

    if-gez v0, :cond_182

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const/16 v3, 0x9

    if-ne p2, v1, :cond_189

    :goto_17f
    invoke-virtual {v0, v4, v5, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->setBirth(JIZ)V

    .line 1573
    :cond_182
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    goto/16 :goto_c

    :cond_187
    move v0, v2

    .line 1571
    goto :goto_16a

    :cond_189
    move v1, v2

    .line 1572
    goto :goto_17f

    .line 1576
    :pswitch_18b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hide()V

    .line 1578
    :try_start_18e
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->goTraining()V
    :try_end_191
    .catch Ljava/lang/Throwable; {:try_start_18e .. :try_end_191} :catch_193

    goto/16 :goto_c

    .line 1579
    :catch_193
    move-exception v0

    .line 1580
    const-string v1, "DwScreen.training"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_c

    .line 1584
    :pswitch_19b
    invoke-virtual {p0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->feel(I)V

    goto/16 :goto_c

    .line 1587
    :pswitch_1a0
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v1, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwRun;->load(Lcom/isaigu/gymapp/bodytech/DwModel$Program;J)V

    .line 1588
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iput v2, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 1589
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    .line 1590
    iput-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 1591
    iput-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    .line 1592
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    .line 1593
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1479
    :pswitch_data_1bc
    .packed-switch 0x1
        :pswitch_d
        :pswitch_11
        :pswitch_15
        :pswitch_2e
        :pswitch_44
        :pswitch_4f
        :pswitch_a7
        :pswitch_b2
        :pswitch_bb
        :pswitch_c4
        :pswitch_c9
        :pswitch_ce
        :pswitch_d8
        :pswitch_eb
        :pswitch_f5
        :pswitch_12b
        :pswitch_130
        :pswitch_14f
        :pswitch_163
        :pswitch_c
        :pswitch_18b
        :pswitch_1a0
        :pswitch_13b
        :pswitch_c
        :pswitch_19b
    .end packed-switch
.end method

.method addButton(Landroid/widget/TextView;)V
    .registers 5

    .prologue
    .line 401
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x42600000    # 56.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 402
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 403
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 404
    return-void
.end method

.method adjust(II)V
    .registers 5

    .prologue
    .line 1280
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_f

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_f

    .line 1284
    :goto_e
    return-void

    .line 1281
    :cond_f
    if-gez p1, :cond_1a

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0, p2}, Lcom/isaigu/gymapp/bodytech/DwRun;->adjustAll(I)V

    .line 1283
    :goto_16
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto :goto_e

    .line 1282
    :cond_1a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwRun;->adjust(II)V

    goto :goto_16
.end method

.method blocker()Ljava/lang/String;
    .registers 5

    .prologue
    .line 1014
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-nez v0, :cond_7

    const-string v0, "\u0418\u0437\u0431\u0435\u0440\u0438 \u0446\u0435\u043b"

    .line 1023
    :cond_6
    :goto_6
    return-object v0

    .line 1015
    :cond_7
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    if-eqz v0, :cond_e

    const-string v0, "\u0418\u043c\u0430 \u043f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u0435 \u2014 \u0434\u043d\u0435\u0441 \u043d\u0435 \u043f\u0443\u0441\u043a\u0430\u043c\u0435 Deep Wave"

    goto :goto_6

    .line 1016
    :cond_e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->postpartum:Z

    if-eqz v0, :cond_2a

    .line 1017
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

    .line 1018
    if-nez v0, :cond_6

    .line 1020
    :cond_2a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneCount()I

    move-result v0

    if-nez v0, :cond_35

    const-string v0, "\u0418\u0437\u0431\u0435\u0440\u0438 \u043f\u043e\u043d\u0435 \u0435\u0434\u043d\u0430 \u0437\u043e\u043d\u0430"

    goto :goto_6

    .line 1021
    :cond_35
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-nez v0, :cond_3c

    const-string v0, "\u041a\u043e\u0441\u0442\u044e\u043c\u044a\u0442 bodytech \u043d\u0435 \u0435 \u0441\u0432\u044a\u0440\u0437\u0430\u043d \u2014 \u0441\u0432\u044a\u0440\u0436\u0438 \u0433\u043e \u043e\u0442 \u0435\u043a\u0440\u0430\u043d\u0430 \u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430"

    goto :goto_6

    .line 1022
    :cond_3c
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->training:Z

    if-eqz v0, :cond_43

    const-string v0, "\u041d\u0430 \u043a\u043e\u0441\u0442\u044e\u043c\u0430 \u0432\u044a\u0440\u0432\u0438 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430 \u2014 \u0441\u043f\u0440\u0438 \u044f, \u0437\u0430 \u0434\u0430 \u043f\u0443\u0441\u043d\u0435\u0448 Deep Wave"

    goto :goto_6

    .line 1023
    :cond_43
    const/4 v0, 0x0

    goto :goto_6
.end method

.method buildClient()Landroid/view/View;
    .registers 13

    .prologue
    .line 409
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 410
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 411
    const-string v0, "\u0417\u0430 \u043a\u043e\u0433\u043e \u0435 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430\u0442\u0430?"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 412
    const-string v0, "Deep Wave \u043f\u043e\u043c\u043d\u0438 \u043a\u0443\u0440\u0441\u0430 \u043d\u0430 \u043a\u043b\u0438\u0435\u043d\u0442\u0430, \u0441\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430 \u0438 \u043e\u0442\u0433\u043e\u0432\u043e\u0440\u0438\u0442\u0435 \u043c\u0443 \u2014 \u0441\u043b\u0435\u0434\u0432\u0430\u0449\u0438\u044f \u043f\u044a\u0442 \u0437\u0430\u043f\u043e\u0447\u0432\u0430 \u043e\u0442\u0442\u0430\u043c."

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 414
    const/4 v1, 0x0

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/4 v3, 0x0

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 415
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 416
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/DwScreen;->allUsers()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    .line 418
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 419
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

    .line 420
    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v0

    .line 421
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

    .line 422
    :goto_64
    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_40

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_40

    .line 421
    :cond_6e
    const-string v0, "#"

    goto :goto_64

    .line 424
    :cond_71
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 425
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    if-le v0, v2, :cond_15b

    .line 426
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v2, "\u041f\u044a\u0440\u0432\u0430 \u0431\u0443\u043a\u0432\u0430"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 427
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 428
    const/4 v0, 0x0

    .line 429
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 430
    const-string v2, "\u0412\u0441\u0438\u0447\u043a\u0438"

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 431
    invoke-interface {v8, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 432
    const/4 v1, 0x0

    move v4, v1

    :goto_9c
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_158

    .line 433
    if-eqz v0, :cond_ab

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_bb

    .line 434
    :cond_ab
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 435
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/4 v2, 0x6

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_bb
    move-object v1, v0

    .line 437
    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 438
    if-nez v4, :cond_12b

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->letter:Ljava/lang/String;

    if-nez v2, :cond_129

    const/4 v2, 0x1

    .line 439
    :goto_c9
    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v10, 0x41700000    # 15.0f

    if-eqz v2, :cond_132

    const/4 v3, -0x1

    :goto_d0
    const/4 v11, 0x1

    invoke-static {v9, v0, v10, v3, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 440
    const/16 v0, 0x11

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 441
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

    .line 443
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x6

    invoke-direct {v0, p0, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 444
    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 445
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

    .line 446
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 447
    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 432
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    move-object v0, v1

    goto/16 :goto_9c

    .line 438
    :cond_129
    const/4 v2, 0x0

    goto :goto_c9

    :cond_12b
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->letter:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    goto :goto_c9

    .line 439
    :cond_132
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_d0

    .line 442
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

    .line 445
    :cond_151
    const/high16 v0, 0x42400000    # 48.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    goto :goto_10f

    .line 449
    :cond_158
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 451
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

    .line 452
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->facts()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 453
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 454
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x1

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 456
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 457
    const-string v1, "\u0413\u043e\u0441\u0442 \u00b7 \u0436\u0435\u043d\u0430"

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 458
    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v3, 0x5

    const/4 v4, 0x0

    invoke-direct {v2, p0, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 459
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 460
    const-string v1, "\u0413\u043e\u0441\u0442 \u00b7 \u043c\u044a\u0436"

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 461
    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v3, 0x5

    const/4 v4, 0x1

    invoke-direct {v2, p0, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 462
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 463
    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 464
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 465
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/high16 v3, 0x42500000    # 52.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 466
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x43a50000    # 330.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 468
    new-instance v2, Landroid/widget/ScrollView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 469
    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 470
    const/4 v0, 0x2

    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 471
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 472
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 473
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 474
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 475
    const/4 v0, 0x0

    move v1, v0

    :goto_21c
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_266

    .line 476
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    .line 477
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->letter:Ljava/lang/String;

    if-eqz v7, :cond_248

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->letter:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_248

    .line 475
    :goto_244
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_21c

    .line 478
    :cond_248
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v8, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-virtual {v7, v8, v9}, Lcom/isaigu/gymapp/bodytech/DwStore;->lastUse(J)J

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    if-lez v0, :cond_25e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_244

    .line 479
    :cond_25e
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_244

    .line 481
    :cond_266
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-static {v4, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 482
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_282

    .line 483
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "\u0412 \u043a\u0443\u0440\u0441 Deep Wave"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 484
    invoke-virtual {p0, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->tiles(Landroid/widget/LinearLayout;Ljava/util/List;)V

    .line 486
    :cond_282
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2b3

    .line 487
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_323

    const-string v0, "\u041a\u043b\u0438\u0435\u043d\u0442\u0438"

    :goto_292
    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 488
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2ad

    const/4 v1, 0x0

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/4 v7, 0x0

    const/high16 v8, 0x41000000    # 8.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    invoke-virtual {v0, v1, v4, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 489
    :cond_2ad
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 490
    invoke-virtual {p0, v3, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->tiles(Landroid/widget/LinearLayout;Ljava/util/List;)V

    .line 492
    :cond_2b3
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2d0

    .line 493
    const-string v0, "\u041e\u0449\u0435 \u043d\u044f\u043c\u0430 \u043a\u043b\u0438\u0435\u043d\u0442\u0438 \u0432 \u0442\u0430\u0431\u043b\u0435\u0442\u0430 \u2014 \u0434\u043e\u0431\u0430\u0432\u0438 \u0433\u0438 \u043e\u0442 \u201e\u041f\u043e\u0442\u0440\u0435\u0431\u0438\u0442\u0435\u043b\u0438\u201c \u0438\u043b\u0438 \u0437\u0430\u043f\u043e\u0447\u043d\u0438 \u043a\u0430\u0442\u043e \u0433\u043e\u0441\u0442."

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 494
    const/4 v1, 0x0

    const/high16 v4, 0x42200000    # 40.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v0, v1, v4, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 495
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 497
    :cond_2d0
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v3, -0x1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 498
    const/high16 v1, 0x41f00000    # 30.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 499
    invoke-virtual {v5, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 501
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    move-result-object v1

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_327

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

    :goto_307
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 502
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_322

    .line 503
    const-string v0, "\u041a\u044a\u043c \u0446\u0435\u043b\u0442\u0430  \u203a"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 504
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x3

    const/4 v3, 0x1

    invoke-direct {v1, p0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 505
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 507
    :cond_322
    return-object v5

    .line 487
    :cond_323
    const-string v0, "\u0412\u0441\u0438\u0447\u043a\u0438 \u043a\u043b\u0438\u0435\u043d\u0442\u0438"

    goto/16 :goto_292

    .line 501
    :cond_327
    const-string v0, "\u0418\u0437\u0431\u0435\u0440\u0438 \u043a\u043b\u0438\u0435\u043d\u0442, \u0437\u0430 \u0434\u0430 \u043f\u0440\u043e\u0434\u044a\u043b\u0436\u0438\u0448."

    goto :goto_307
.end method

.method buildDone()Landroid/view/View;
    .registers 11

    .prologue
    .line 1397
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1398
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 1399
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 1400
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Done;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Done;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V

    .line 1401
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x1

    const v5, 0x3f666666    # 0.9f

    invoke-direct {v1, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1402
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1403
    const/16 v0, 0x10

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1404
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-boolean v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    .line 1405
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    if-eqz v1, :cond_17f

    const-string v0, "\u2713"

    :goto_46
    const/high16 v5, 0x42300000    # 44.0f

    const/4 v6, -0x1

    const/4 v7, 0x1

    invoke-static {v4, v0, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 1406
    const/16 v0, 0x11

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1407
    if-eqz v1, :cond_183

    const v0, -0xff5111

    const v5, -0x29e074

    invoke-virtual {p0, v0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->gradientOval(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    :goto_5f
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1408
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42b80000    # 92.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/high16 v6, 0x42b80000    # 92.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-direct {v0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1409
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

    .line 1410
    const/4 v4, 0x0

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1411
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1412
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v6, v6, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v4, v5, v6}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v4

    .line 1413
    if-eqz v1, :cond_1c7

    .line 1415
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 1414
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

    .line 1417
    :goto_c9
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v6, 0x41880000    # 17.0f

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    const/4 v8, 0x0

    invoke-static {v5, v0, v6, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1418
    const/4 v5, 0x0

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    const/4 v7, 0x0

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    invoke-virtual {v0, v5, v6, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1419
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1420
    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-lez v0, :cond_137

    if-eqz v1, :cond_137

    .line 1421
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

    .line 1422
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->readyAt(J)J

    move-result-wide v0

    .line 1423
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-lt v4, v6, :cond_1e9

    .line 1424
    const-string v0, "\u041a\u0443\u0440\u0441\u044a\u0442 \u0435 \u0437\u0430\u0432\u044a\u0440\u0448\u0435\u043d \ud83c\udf89  \u041f\u043e\u0434\u0434\u0440\u044a\u0436\u043a\u0430: \u0435\u0434\u043d\u0430 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430 \u043d\u0430 1\u20132 \u0441\u0435\u0434\u043c\u0438\u0446\u0438 \u043f\u0430\u0437\u0438 \u043f\u043e\u0441\u0442\u0438\u0433\u043d\u0430\u0442\u043e\u0442\u043e."

    .line 1425
    :goto_11d
    const/high16 v1, 0x41700000    # 15.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v6, 0x0

    .line 1423
    invoke-static {v5, v0, v1, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1426
    const/4 v1, 0x0

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1427
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1429
    :cond_137
    const-string v0, ""

    .line 1430
    const/4 v1, 0x0

    :goto_13a
    const/4 v4, 0x3

    if-ge v1, v4, :cond_214

    .line 1431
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

    .line 1430
    :cond_17c
    add-int/lit8 v1, v1, 0x1

    goto :goto_13a

    .line 1405
    :cond_17f
    const-string v0, "\u25a0"

    goto/16 :goto_46

    .line 1407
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

    .line 1409
    :cond_196
    const-string v0, "\u0421\u043f\u0440\u044f\u043d\u043e"

    goto/16 :goto_7c

    .line 1414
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

    .line 1416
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

    .line 1425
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

    .line 1431
    :cond_210
    const-string v0, ""

    goto/16 :goto_156

    .line 1433
    :cond_214
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_249

    .line 1434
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

    .line 1435
    const/4 v1, 0x0

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1436
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1438
    :cond_249
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "\u0427\u0430\u0448\u0430 \u0432\u043e\u0434\u0430 \u0438 10\u201320 \u043c\u0438\u043d\u0443\u0442\u0438 \u043b\u0435\u043a\u043e \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u0435 \u0441\u043b\u0435\u0434 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430\u0442\u0430 \u0437\u0430\u0441\u0438\u043b\u0432\u0430\u0442 \u0434\u0440\u0435\u043d\u0430\u0436\u0430 \u0438 \u0435\u0444\u0435\u043a\u0442\u0430. \u041b\u0435\u043a\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u0443\u043c\u043e\u0440\u0430 \u0443\u0442\u0440\u0435 \u0435 \u043d\u043e\u0440\u043c\u0430\u043b\u043d\u0430."

    const/high16 v4, 0x41500000    # 13.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    const/4 v6, 0x0

    invoke-static {v0, v1, v4, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1440
    const/4 v1, 0x0

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1441
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1442
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v4, -0x1

    const v5, 0x3f8ccccd    # 1.1f

    invoke-direct {v0, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1443
    const/high16 v1, 0x42100000    # 36.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1444
    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1446
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1447
    const-string v0, "\u0417\u0430\u0442\u0432\u043e\u0440\u0438"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1448
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct {v1, p0, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1449
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1450
    const-string v0, "\u0421\u043b\u0435\u0434\u0432\u0430\u0449 \u043a\u043b\u0438\u0435\u043d\u0442  \u203a"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1451
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v3, 0x16

    const/4 v4, 0x0

    invoke-direct {v1, p0, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1452
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1453
    return-object v2
.end method

.method buildGoal()Landroid/view/View;
    .registers 14

    .prologue
    .line 632
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 633
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 634
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v1, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 635
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual {v1, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 636
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v1, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V

    .line 637
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v2, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 638
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v1, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    .line 639
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {p0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->fillStrip(Lcom/isaigu/gymapp/bodytech/DwArt$Strip;Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V

    .line 640
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/high16 v4, 0x42200000    # 40.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 641
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 642
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 643
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v4, -0x1

    const v5, 0x3f51eb85    # 0.82f

    invoke-direct {v1, v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 645
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 646
    const-string v0, "\u041a\u0430\u043a\u0432\u0430 \u0435 \u0446\u0435\u043b\u0442\u0430?"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 647
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_f5

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->result:Ljava/lang/String;

    :goto_85
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 648
    const/4 v1, 0x0

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/4 v5, 0x0

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-virtual {v0, v1, v2, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 649
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 650
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 651
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwModel;->forSex(Z)Ljava/util/List;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 652
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 653
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    div-int/lit8 v7, v0, 0x2

    .line 654
    const/4 v0, 0x0

    move v2, v0

    :goto_bb
    if-ge v2, v7, :cond_11a

    .line 655
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 656
    const/4 v0, 0x0

    move v1, v0

    :goto_c5
    const/4 v0, 0x2

    if-ge v1, v0, :cond_100

    .line 657
    mul-int/lit8 v0, v2, 0x2

    add-int/2addr v0, v1

    .line 658
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, 0x0

    const/4 v11, -0x1

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 659
    if-lez v1, :cond_de

    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 660
    :cond_de
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-ge v0, v10, :cond_f8

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->programCard(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)Landroid/view/View;

    move-result-object v0

    :goto_ee
    invoke-virtual {v8, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 656
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_c5

    .line 647
    :cond_f5
    const-string v0, "\u041e\u0441\u0435\u043c \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0438, \u043f\u043e 20\u201325 \u043c\u0438\u043d\u0443\u0442\u0438, \u043a\u043b\u0438\u0435\u043d\u0442\u044a\u0442 \u043b\u0435\u0436\u0438 \u0438 \u0441\u0438 \u043f\u043e\u0447\u0438\u0432\u0430."

    goto :goto_85

    .line 660
    :cond_f8
    new-instance v0, Landroid/view/View;

    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v0, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    goto :goto_ee

    .line 662
    :cond_100
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 663
    if-lez v2, :cond_113

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 664
    :cond_113
    invoke-virtual {v6, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 654
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_bb

    .line 666
    :cond_11a
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 667
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/high16 v5, 0x3fa00000    # 1.25f

    invoke-direct {v0, v1, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 668
    const/high16 v1, 0x41e00000    # 28.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 669
    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 671
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    .line 672
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-nez v0, :cond_17a

    .line 673
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    const-string v1, "\u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u0446\u0435\u043b \u2014 \u0444\u0438\u0433\u0443\u0440\u0430\u0442\u0430 \u043f\u043e\u043a\u0430\u0437\u0432\u0430 \u043a\u0430\u043a \u0440\u0430\u0431\u043e\u0442\u0438. \u24d8 \u043d\u0430 \u043a\u0430\u0440\u0442\u0430\u0442\u0430: \u0444\u0438\u0437\u0438\u043e\u043b\u043e\u0433\u0438\u044f\u0442\u0430."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 686
    :goto_148
    const-string v0, "\u2039  \u041a\u043b\u0438\u0435\u043d\u0442"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 687
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x3

    const/4 v4, 0x0

    invoke-direct {v1, p0, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 688
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 689
    const-string v0, "\u0417\u043e\u043d\u0438 \u0438 \u0441\u0442\u0430\u0440\u0442  \u203a"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 690
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v2, 0x9

    const/4 v4, 0x0

    invoke-direct {v0, p0, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 691
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_273

    const/4 v0, 0x1

    :goto_173
    invoke-virtual {p0, v1, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->enable(Landroid/widget/TextView;Z)V

    .line 692
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 693
    return-object v3

    .line 675
    :cond_17a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v4, v5, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v0

    .line 676
    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-lez v1, :cond_224

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-lt v0, v1, :cond_200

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

    .line 678
    :goto_1af
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v1, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->readyAt(J)J

    move-result-wide v4

    .line 679
    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v8, 0x0

    cmp-long v1, v6, v8

    if-lez v1, :cond_243

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    cmp-long v1, v4, v6

    if-lez v1, :cond_243

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->motor()Z

    move-result v1

    if-eqz v1, :cond_243

    .line 680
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

    .line 681
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_148

    .line 677
    :cond_200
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

    goto :goto_1af

    :cond_224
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

    goto/16 :goto_1af

    .line 683
    :cond_243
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

    goto/16 :goto_148

    .line 691
    :cond_273
    const/4 v0, 0x0

    goto/16 :goto_173
.end method

.method buildHeader()V
    .registers 11

    .prologue
    const/high16 v9, 0x41900000    # 18.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v7, 0x1

    const/high16 v6, 0x42300000    # 44.0f

    const/4 v5, 0x0

    .line 238
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 239
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->letters:I

    invoke-direct {v0, v1, v2, v5, v5}, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;-><init>(Landroid/content/Context;IZZ)V

    .line 240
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

    .line 241
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 242
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 243
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 244
    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 245
    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 246
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 247
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    .line 248
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 249
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    const-string v0, ""

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-virtual {p0, v0, v1, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    .line 252
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 253
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->chipLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    const-string v0, ""

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-virtual {p0, v0, v1, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    .line 255
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->chipLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    const-string v0, "i"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->round(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 257
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 258
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 259
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 260
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 261
    const-string v0, "\u2715"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->round(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 262
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    invoke-direct {v1, p0, v7, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 263
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 264
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 265
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 266
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateHeader()V

    .line 267
    return-void
.end method

.method buildRun()Landroid/view/View;
    .registers 16

    .prologue
    const/high16 v14, 0x3f800000    # 1.0f

    const/16 v13, 0x11

    const/high16 v12, 0x41200000    # 10.0f

    const/4 v11, -0x1

    const/4 v1, 0x0

    .line 1068
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1069
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1070
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v2, v5}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 1071
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 1072
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Live;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Live;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V

    .line 1073
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setOnZone(Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;)V

    .line 1074
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1077
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1078
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1079
    new-instance v5, Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v5, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1080
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    .line 1081
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v6, v6, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iput-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->minutes:[I

    .line 1082
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwRun;->n:I

    new-array v6, v6, [I

    iput-object v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->colors:[I

    move v0, v1

    .line 1083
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

    .line 1084
    :cond_8e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1085
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1086
    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1087
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v7, ""

    const/high16 v8, 0x42600000    # 56.0f

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v6, v7, v8, v9, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    .line 1088
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    const-string v7, "sans-serif-light"

    invoke-static {v7, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1089
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 1090
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1091
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v7, ""

    const/high16 v8, 0x41500000    # 13.0f

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v6, v7, v8, v9, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    .line 1092
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 1093
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1094
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v7, ""

    const/high16 v8, 0x41800000    # 16.0f

    const/4 v9, 0x1

    invoke-static {v6, v7, v8, v11, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    .line 1095
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 1096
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

    .line 1097
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    const/16 v7, 0x8

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1098
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1099
    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1100
    const/4 v7, 0x1

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1101
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    invoke-virtual {v0, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1102
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v11, v11, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v5, v0, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1103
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

    .line 1104
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1105
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v6, 0x41c00000    # 24.0f

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v8, 0x1

    invoke-static {v0, v5, v6, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    .line 1106
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 1107
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v0, v1, v5, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1108
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1109
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v6, 0x41500000    # 13.0f

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v0, v5, v6, v7, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    .line 1110
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 1111
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v0, v1, v5, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1112
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1113
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v6, 0x41600000    # 14.0f

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v0, v5, v6, v7, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    .line 1114
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v6, 0x2

    invoke-static {v5, v6}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1115
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 1116
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    const/4 v5, 0x3

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1117
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-virtual {v0, v5, v6, v7, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1118
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    const v5, 0x3f59999a    # 0.85f

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1119
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1120
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v5, 0x3f733333    # 0.95f

    invoke-direct {v0, v1, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1123
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    move v2, v1

    move v0, v1

    .line 1125
    :goto_1fc
    const/4 v6, 0x3

    if-ge v2, v6, :cond_222

    .line 1126
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneControl(I)Landroid/view/View;

    move-result-object v6

    .line 1127
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v7, v7, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v7, v7, v2

    if-nez v7, :cond_20e

    .line 1125
    :goto_20b
    add-int/lit8 v2, v2, 0x1

    goto :goto_1fc

    .line 1128
    :cond_20e
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1129
    if-lez v0, :cond_21c

    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1130
    :cond_21c
    add-int/lit8 v0, v0, 0x1

    .line 1131
    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_20b

    .line 1134
    :cond_222
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1135
    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-virtual {v2, v6, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1136
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    const/high16 v7, 0x41900000    # 18.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    int-to-float v7, v7

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {p0, v14}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-static {v6, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1137
    new-instance v6, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v6, v7, v8}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->rhythm:Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

    .line 1138
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->rhythm:Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v11, v1, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1139
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v11, v1, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1140
    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1141
    invoke-virtual {v5, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1143
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    .line 1144
    const/4 v2, 0x2

    if-gt v0, v2, :cond_297

    .line 1145
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v2, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1146
    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1147
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelCard()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1149
    :cond_297
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1150
    const/16 v6, 0x10

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1151
    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-virtual {v2, v6, v1, v7, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1152
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    const/high16 v7, 0x41900000    # 18.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    int-to-float v7, v7

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {p0, v14}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-static {v6, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1153
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v7, "\u0412\u0441\u0438\u0447\u043a\u0438 \u0437\u043e\u043d\u0438"

    const/high16 v8, 0x41700000    # 15.0f

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    const/4 v10, 0x1

    invoke-static {v6, v7, v8, v9, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 1154
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v1, v8, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1155
    const-string v6, "\u2212"

    invoke-virtual {p0, v6, v11, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->stepBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42800000    # 64.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    const/high16 v9, 0x42400000    # 48.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1156
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42800000    # 64.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    const/high16 v8, 0x42400000    # 48.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1157
    const/high16 v7, 0x41000000    # 8.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1158
    const-string v7, "+"

    const/4 v8, 0x1

    invoke-virtual {p0, v7, v11, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->stepBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v2, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1159
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42800000    # 64.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-direct {v6, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1160
    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1161
    const/4 v7, 0x1

    if-le v0, v7, :cond_335

    invoke-virtual {v5, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1162
    :cond_335
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x43aa0000    # 340.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v0, v2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1163
    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1164
    invoke-virtual {v4, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1165
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11, v1, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1167
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    .line 1168
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->fillStrip(Lcom/isaigu/gymapp/bodytech/DwArt$Strip;Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V

    .line 1169
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iput-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 1170
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42180000    # 38.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v0, v11, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1171
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1172
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v3, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1174
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    .line 1175
    const-string v0, "\u23ed  \u0421\u043b\u0435\u0434\u0432\u0430\u0449\u0430 \u0444\u0430\u0437\u0430"

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1176
    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v4, 0xe

    invoke-direct {v2, p0, v4, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1177
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1178
    const-string v0, "\u275a\u275a  \u041f\u0430\u0443\u0437\u0430"

    const/4 v2, 0x4

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    .line 1179
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v4, 0xc

    invoke-direct {v2, p0, v4, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1180
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1181
    const-string v0, "\u25a0  \u041a\u0440\u0430\u0439"

    const/4 v2, 0x3

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    .line 1182
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v4, 0xf

    invoke-direct {v2, p0, v4, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1183
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1184
    return-object v3
.end method

.method buildZones()Landroid/view/View;
    .registers 16

    .prologue
    const/high16 v14, 0x42c00000    # 96.0f

    const/4 v13, 0x3

    const/4 v12, -0x1

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 787
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 788
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v1, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 789
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 790
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V

    .line 791
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setOnZone(Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;)V

    .line 792
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3f666666    # 0.9f

    invoke-direct {v1, v2, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 794
    new-instance v7, Landroid/widget/ScrollView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v7, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 795
    invoke-virtual {v7, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 796
    invoke-virtual {v7, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 797
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 798
    const/16 v0, 0x10

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 799
    const/high16 v0, 0x41c00000    # 24.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-virtual {v8, v2, v2, v2, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 800
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 801
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0417\u043e\u043d\u0438 \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v1, v2

    move v0, v2

    .line 803
    :goto_88
    if-ge v1, v13, :cond_97

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v4, v4, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v4, v4, v1

    if-eqz v4, :cond_94

    add-int/lit8 v0, v0, 0x1

    :cond_94
    add-int/lit8 v1, v1, 0x1

    goto :goto_88

    .line 804
    :cond_97
    if-ne v0, v3, :cond_ee

    .line 805
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0421\u0430\u043c\u043e "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v4, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    .line 804
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->firstAllowed()I

    move-result v5

    aget-object v4, v4, v5

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " \u2014 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438\u0442\u0435 \u0441\u0430 \u0442\u0430\u043c. \u0421\u0438\u043b\u0430\u0442\u0430 \u0441\u0435 \u0432\u0434\u0438\u0433\u0430 \u043f\u043e \u0443\u0441\u0435\u0449\u0430\u043d\u0435\u0442\u043e."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_c2
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 807
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v4, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 808
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 809
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v9

    move v5, v2

    move v1, v3

    .line 811
    :goto_e0
    if-ge v5, v13, :cond_121

    .line 812
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v4, v4, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v4, v4, v5

    if-nez v4, :cond_f1

    .line 811
    :goto_ea
    add-int/lit8 v4, v5, 0x1

    move v5, v4

    goto :goto_e0

    .line 806
    :cond_ee
    const-string v1, "\u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u0437\u043e\u043d\u0430 \u043d\u0430 \u0444\u0438\u0433\u0443\u0440\u0430\u0442\u0430 \u0438\u043b\u0438 \u0442\u0443\u043a. \u0421\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0441\u0435 \u0432\u0434\u0438\u0433\u0430 \u043e\u0442\u0434\u0435\u043b\u043d\u043e, \u043f\u043e \u0443\u0441\u0435\u0449\u0430\u043d\u0435\u0442\u043e."

    goto :goto_c2

    .line 814
    :cond_f1
    if-ne v0, v3, :cond_115

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x435c0000    # 220.0f

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    invoke-virtual {p0, v14}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v11

    invoke-direct {v4, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 816
    :goto_102
    if-nez v1, :cond_10c

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 818
    :cond_10c
    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneToggle(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v9, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v1, v2

    goto :goto_ea

    .line 815
    :cond_115
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v14}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v4, v2, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    goto :goto_102

    .line 820
    :cond_121
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 821
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->postpartum:Z

    if-eqz v0, :cond_139

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->postpartumCard()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/16 v4, 0xe

    invoke-static {v1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 822
    :cond_139
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->planCard()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/16 v4, 0xe

    invoke-static {v1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 823
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraLine()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/16 v4, 0xc

    invoke-static {v1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 824
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v1, 0x3f933333    # 1.15f

    invoke-direct {v0, v2, v12, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 825
    const/high16 v1, 0x41e00000    # 28.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 826
    invoke-virtual {v6, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 828
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    .line 829
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    if-eqz v0, :cond_1d0

    const-string v0, "\u2039  \u0426\u0435\u043b"

    :goto_173
    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 830
    new-instance v4, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    if-eqz v0, :cond_1d3

    move v0, v3

    :goto_17f
    invoke-direct {v4, p0, v13, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 831
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 832
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-nez v0, :cond_1a0

    .line 833
    const-string v0, "\u041a\u044a\u043c \u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430  \u203a"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 834
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v4, 0x15

    invoke-direct {v1, p0, v4, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 835
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 837
    :cond_1a0
    const-string v0, "\u25b6  \u0421\u0442\u0430\u0440\u0442"

    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 838
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v4, 0xb

    invoke-direct {v1, p0, v4, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 839
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 840
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->blocker()Ljava/lang/String;

    move-result-object v1

    .line 841
    if-nez v1, :cond_1d5

    :goto_1b9
    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->enable(Landroid/widget/TextView;Z)V

    .line 842
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    if-eqz v1, :cond_1d7

    move-object v0, v1

    :goto_1c1
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 843
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    if-eqz v1, :cond_1fd

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    :goto_1cc
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 844
    return-object v6

    .line 829
    :cond_1d0
    const-string v0, "\u2039  \u041a\u043b\u0438\u0435\u043d\u0442"

    goto :goto_173

    :cond_1d3
    move v0, v2

    .line 830
    goto :goto_17f

    :cond_1d5
    move v3, v2

    .line 841
    goto :goto_1b9

    .line 842
    :cond_1d7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->minutes:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u043c\u0438\u043d \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zonesLine()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u00b7 \u0441\u0438\u043b\u0430\u0442\u0430 \u0441\u0435 \u0432\u0434\u0438\u0433\u0430 \u0441\u043b\u0435\u0434 \u0441\u0442\u0430\u0440\u0442\u0430"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1c1

    .line 843
    :cond_1fd
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    goto :goto_1cc
.end method

.method button(Ljava/lang/String;I)Landroid/widget/TextView;
    .registers 9

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    const/high16 v3, 0x41c00000    # 24.0f

    .line 1686
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41800000    # 16.0f

    const/4 v2, -0x1

    invoke-static {v0, p1, v1, v2, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1687
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1688
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v4, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1689
    const/high16 v1, 0x430c0000    # 140.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1690
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1691
    invoke-virtual {p0, v0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->style(Landroid/widget/TextView;I)V

    .line 1692
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 1693
    return-object v0
.end method

.method card()Landroid/widget/LinearLayout;
    .registers 7

    .prologue
    const/high16 v4, 0x41600000    # 14.0f

    const/high16 v5, 0x41900000    # 18.0f

    .line 995
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 996
    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 997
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

    .line 998
    return-object v0
.end method

.method chip(Ljava/lang/String;IZ)Landroid/widget/TextView;
    .registers 9

    .prologue
    const/4 v3, 0x0

    const/high16 v2, 0x41800000    # 16.0f

    .line 276
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v0, p1, v1, p2, p3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 277
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 278
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 279
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 280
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

    .line 281
    return-object v0
.end method

.method chipLp()Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .prologue
    .line 270
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x42200000    # 40.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 271
    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 272
    return-object v0
.end method

.method close()V
    .registers 3

    .prologue
    .line 217
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->closed:Z

    .line 219
    :try_start_3
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->stop()V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_8} :catch_13

    .line 223
    :goto_8
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hide()V

    .line 224
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    if-ne v0, p0, :cond_12

    const/4 v0, 0x0

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 225
    :cond_12
    return-void

    .line 220
    :catch_13
    move-exception v0

    .line 221
    const-string v1, "DwScreen.stop"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8
.end method

.method closeTapped()V
    .registers 3

    .prologue
    .line 228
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

    .line 229
    :cond_13
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hide()V

    .line 233
    :goto_16
    return-void

    .line 232
    :cond_17
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->close()V

    goto :goto_16
.end method

.method contraLine()Landroid/view/View;
    .registers 8

    .prologue
    const/high16 v6, 0x40c00000    # 6.0f

    const/4 v1, 0x0

    .line 983
    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_4b

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->contraOk(J)Z

    move-result v0

    if-eqz v0, :cond_4b

    const/4 v0, 0x1

    .line 984
    :goto_16
    iget-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    if-eqz v2, :cond_4d

    const-string v2, "\u2298  \u0418\u043c\u0430 \u043f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u0435 \u2014 \u0434\u043d\u0435\u0441 \u0431\u0435\u0437 Deep Wave  \u00b7  \u043f\u0440\u043e\u043c\u0435\u043d\u0438 \u24d8"

    .line 987
    :goto_1c
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v4, 0x41500000    # 13.0f

    iget-boolean v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    if-eqz v5, :cond_78

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->danger:I

    :goto_28
    invoke-static {v3, v2, v4, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 988
    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 989
    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v3, 0x10

    invoke-direct {v2, p0, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 990
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 991
    return-object v0

    :cond_4b
    move v0, v1

    .line 983
    goto :goto_16

    .line 985
    :cond_4d
    if-eqz v0, :cond_75

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u2713  \u0411\u0435\u0437 \u043f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u044f \u00b7 \u043f\u0440\u043e\u0432\u0435\u0440\u0435\u043d\u043e "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v3, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->contraAt(J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->day(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  \u24d8"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1c

    .line 986
    :cond_75
    const-string v2, "\u041f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u044f  \u24d8   \u00b7   \u201e\u0421\u0442\u0430\u0440\u0442\u201c \u043f\u043e\u0442\u0432\u044a\u0440\u0436\u0434\u0430\u0432\u0430, \u0447\u0435 \u043d\u044f\u043c\u0430"

    goto :goto_1c

    .line 987
    :cond_78
    if-eqz v0, :cond_7f

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    goto :goto_28

    :cond_7f
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    goto :goto_28
.end method

.method contraSheet()V
    .registers 11

    .prologue
    const/high16 v9, 0x42500000    # 52.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 1649
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v2, "\u041f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u044f"

    const-string v3, "\u0410\u043a\u043e \u0438\u043c\u0430 \u043d\u0435\u0449\u043e \u043e\u0442 \u0442\u044f\u0445 \u2014 \u0434\u043d\u0435\u0441 \u0431\u0435\u0437 Deep Wave; \u043f\u0440\u0438 \u0441\u044a\u043c\u043d\u0435\u043d\u0438\u0435 \u2014 \u0431\u0435\u043b\u0435\u0436\u043a\u0430 \u043e\u0442 \u043b\u0435\u043a\u0430\u0440"

    const/16 v4, 0x2f8

    invoke-static {v0, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v2

    .line 1651
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1652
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

    .line 1653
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

    .line 1654
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3, v8}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1655
    iget-object v3, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1656
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v3, "\u0418\u043c\u0430 \u2014 \u043d\u0435 \u043f\u0443\u0441\u043a\u0430\u043c\u0435"

    const/4 v4, 0x4

    invoke-static {v0, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1657
    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;

    const/16 v4, 0x11

    const/4 v5, 0x1

    invoke-direct {v3, p0, v2, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;Lcom/isaigu/gymapp/widget/XemsUi$Shell;II)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1658
    iget-object v3, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-direct {v4, v1, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1659
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v3, "\u2713 \u041d\u044f\u043c\u0430 \u043d\u0438\u0449\u043e \u043e\u0442 \u0442\u044f\u0445"

    invoke-static {v0, v3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1660
    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;

    const/16 v4, 0x17

    invoke-direct {v3, p0, v2, v4, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;Lcom/isaigu/gymapp/widget/XemsUi$Shell;II)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1661
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v1, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1662
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1663
    iget-object v1, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1664
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 1665
    return-void
.end method

.method courseDots(III)Landroid/view/View;
    .registers 12

    .prologue
    const/high16 v1, 0x41900000    # 18.0f

    const/4 v3, 0x0

    .line 1457
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 1458
    const/16 v0, 0x10

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    move v4, v3

    .line 1459
    :goto_f
    if-ge v4, p2, :cond_63

    .line 1460
    new-instance v6, Landroid/view/View;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1461
    if-ge v4, p1, :cond_51

    const/4 v0, 0x1

    move v2, v0

    .line 1462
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

    .line 1463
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

    .line 1464
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iput v0, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1465
    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1459
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_f

    :cond_51
    move v2, v3

    .line 1461
    goto :goto_1c

    .line 1462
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

    .line 1463
    goto :goto_37

    .line 1467
    :cond_63
    return-object v5
.end method

.method dp(F)I
    .registers 3

    .prologue
    .line 151
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method enable(Landroid/widget/TextView;Z)V
    .registers 7

    .prologue
    .line 1725
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1726
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1727
    if-eqz p2, :cond_1e

    .line 1728
    invoke-virtual {p1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 1729
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_1c

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_18
    invoke-virtual {p0, p1, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->style(Landroid/widget/TextView;I)V

    .line 1734
    :goto_1b
    return-void

    .line 1729
    :cond_1c
    const/4 v0, 0x2

    goto :goto_18

    .line 1731
    :cond_1e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1732
    const/4 v0, 0x0

    const/high16 v1, 0x41e00000    # 28.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1b
.end method

.method facts()Landroid/view/View;
    .registers 14

    .prologue
    const/high16 v4, 0x40c00000    # 6.0f

    const v7, -0xff5111

    const/4 v6, 0x2

    const/4 v12, 0x1

    const/4 v1, 0x0

    .line 512
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 513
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

    .line 514
    const/16 v0, 0x12

    invoke-virtual {p0, v0, v1, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->glass(IZI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 515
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

    invoke-static {v12}, Lcom/isaigu/gymapp/bodytech/DwModel;->forSex(Z)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v2, "\u0433\u043e\u0442\u043e\u0432\u0438 \u0446\u0435\u043b\u0438"

    aput-object v2, v0, v12

    aput-object v0, v4, v6

    .line 516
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

    .line 517
    :goto_75
    array-length v2, v4

    if-ge v0, v2, :cond_d2

    .line 518
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 519
    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 520
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    aget-object v2, v4, v0

    aget-object v8, v2, v1

    const/high16 v9, 0x41f00000    # 30.0f

    aget v10, v5, v0

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v11, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v2, :cond_ce

    const v2, 0x3dcccccd    # 0.1f

    :goto_98
    invoke-static {v10, v11, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v2

    invoke-static {v7, v8, v9, v2, v12}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 521
    const/16 v7, 0x11

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 522
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 523
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    aget-object v7, v4, v0

    aget-object v7, v7, v12

    const/high16 v8, 0x41300000    # 11.0f

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v2, v7, v8, v9, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 524
    const/16 v7, 0x11

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 525
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 526
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 517
    add-int/lit8 v0, v0, 0x1

    goto :goto_75

    .line 520
    :cond_ce
    const v2, 0x3e99999a    # 0.3f

    goto :goto_98

    .line 528
    :cond_d2
    return-object v3
.end method

.method feel(I)V
    .registers 10

    .prologue
    const/4 v7, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v3, 0x0

    .line 1253
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v6, :cond_11

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v5, :cond_11

    .line 1267
    :goto_10
    return-void

    :cond_11
    move v2, v3

    move v0, v3

    move v1, v3

    .line 1255
    :goto_14
    if-ge v2, v7, :cond_2a

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v4, v4, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v4, v4, v2

    if-eqz v4, :cond_27

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v4, v4, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v4, v4, v2

    add-int/2addr v1, v4

    add-int/lit8 v0, v0, 0x1

    :cond_27
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 1256
    :cond_2a
    if-nez p1, :cond_37

    move v2, v3

    :goto_2d
    if-ge v2, v5, :cond_4a

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v4, v6}, Lcom/isaigu/gymapp/bodytech/DwRun;->adjustAll(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2d

    .line 1257
    :cond_37
    if-ne p1, v5, :cond_45

    move v2, v3

    :goto_3a
    if-ge v2, v7, :cond_4a

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Lcom/isaigu/gymapp/bodytech/DwRun;->adjustAll(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3a

    .line 1258
    :cond_45
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwRun;->keepAll()V

    :cond_4a
    move v4, v3

    move v2, v3

    .line 1259
    :goto_4c
    if-ge v4, v7, :cond_60

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v5, v5, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v5, v5, v4

    if-eqz v5, :cond_5d

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v5, v5, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v5, v5, v4

    add-int/2addr v2, v5

    :cond_5d
    add-int/lit8 v4, v4, 0x1

    goto :goto_4c

    .line 1260
    :cond_60
    if-lez v0, :cond_88

    sub-int v1, v2, v1

    int-to-float v1, v1

    int-to-float v0, v0

    div-float v0, v1, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 1261
    :goto_6c
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    if-eqz v1, :cond_84

    .line 1262
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    if-ne p1, v6, :cond_8a

    const-string v0, "\u2713 \u0441\u0438\u043b\u0430\u0442\u0430 \u0435 \u0437\u0430\u043f\u043e\u043c\u043d\u0435\u043d\u0430 \u0437\u0430 \u0441\u043b\u0435\u0434\u0432\u0430\u0449\u0438\u044f \u043f\u044a\u0442"

    :goto_76
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1264
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    if-ne p1, v6, :cond_b4

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    :goto_81
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1266
    :cond_84
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto :goto_10

    :cond_88
    move v0, v3

    .line 1260
    goto :goto_6c

    .line 1263
    :cond_8a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p1, :cond_ae

    const-string v1, "\u0421\u043b\u0430\u0431\u043e \u2192 "

    :goto_93
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-lez v0, :cond_b1

    const-string v1, "+"

    :goto_9b
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " %"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_76

    :cond_ae
    const-string v1, "\u0421\u0438\u043b\u043d\u043e \u2192 "

    goto :goto_93

    :cond_b1
    const-string v1, ""

    goto :goto_9b

    .line 1264
    :cond_b4
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_81
.end method

.method feelCard()Landroid/view/View;
    .registers 12

    .prologue
    const/4 v10, 0x3

    const/4 v8, 0x1

    const/high16 v7, 0x41400000    # 12.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 1226
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1227
    const/high16 v0, 0x41800000    # 16.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v2, v0, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1228
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-static {v0, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1229
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1230
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1231
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v4, "\u041a\u0430\u043a \u0441\u0435 \u0443\u0441\u0435\u0449\u0430?"

    const/high16 v5, 0x41500000    # 13.0f

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v3, v4, v5, v6, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v1, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1232
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v4, "\u043f\u043e \u0434\u0443\u043c\u0438\u0442\u0435 \u043d\u0430 \u043a\u043b\u0438\u0435\u043d\u0442\u0430"

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    invoke-static {v3, v4, v7, v5, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    .line 1233
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1234
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1235
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1236
    new-array v4, v10, [Ljava/lang/String;

    const-string v0, "\u0421\u043b\u0430\u0431\u043e"

    aput-object v0, v4, v1

    const-string v0, "\u041f\u0440\u0438\u044f\u0442\u043d\u043e"

    aput-object v0, v4, v8

    const/4 v0, 0x2

    const-string v5, "\u0421\u0438\u043b\u043d\u043e"

    aput-object v5, v4, v0

    .line 1237
    new-array v5, v10, [I

    const v0, -0xff5111

    aput v0, v5, v1

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    aput v0, v5, v8

    const/4 v0, 0x2

    const v6, -0x29e074

    aput v6, v5, v0

    move v0, v1

    .line 1238
    :goto_9f
    if-ge v0, v10, :cond_d3

    .line 1239
    aget-object v6, v4, v0

    aget v7, v5, v0

    invoke-virtual {p0, v6, v1, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v6

    .line 1240
    const/16 v7, 0x11

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 1241
    new-instance v7, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v8, 0x19

    invoke-direct {v7, p0, v8, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1242
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42300000    # 44.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    invoke-direct {v7, v1, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1243
    if-lez v0, :cond_cd

    const/high16 v8, 0x41000000    # 8.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1244
    :cond_cd
    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1238
    add-int/lit8 v0, v0, 0x1

    goto :goto_9f

    .line 1246
    :cond_d3
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1247
    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1248
    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1249
    return-object v2
.end method

.method fillStrip(Lcom/isaigu/gymapp/bodytech/DwArt$Strip;Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 764
    if-nez p2, :cond_8

    .line 765
    new-array v0, v0, [I

    iput-object v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 776
    :goto_7
    return-void

    .line 768
    :cond_8
    invoke-virtual {p2}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->minutesArray()[I

    move-result-object v1

    iput-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 769
    iget-object v1, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v1, v1

    new-array v1, v1, [I

    iput-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->colors:[I

    .line 770
    iget-object v1, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v1, v1

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->names:[Ljava/lang/String;

    .line 771
    :goto_1c
    iget-object v1, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v1, v1

    if-ge v0, v1, :cond_40

    .line 772
    iget-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->colors:[I

    iget-object v2, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v2

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    aput v2, v1, v0

    .line 773
    iget-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->names:[Ljava/lang/String;

    iget-object v2, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v2, v2, v0

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->kind:I

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->shortName(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    .line 771
    add-int/lit8 v0, v0, 0x1

    goto :goto_1c

    .line 775
    :cond_40
    invoke-virtual {p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->invalidate()V

    goto :goto_7
.end method

.method firstAllowed()I
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 1040
    move v0, v1

    :goto_2
    const/4 v2, 0x3

    if-ge v0, v2, :cond_11

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v2, v2, v0

    if-eqz v2, :cond_e

    .line 1041
    :goto_d
    return v0

    .line 1040
    :cond_e
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_11
    move v0, v1

    .line 1041
    goto :goto_d
.end method

.method glass(IZI)Landroid/graphics/drawable/GradientDrawable;
    .registers 7

    .prologue
    .line 1751
    if-eqz p2, :cond_2d

    .line 1752
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1753
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_2a

    const/16 v0, 0x22

    :goto_f
    invoke-static {p3, v0}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1754
    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-virtual {v1, v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    move-object v0, v1

    .line 1760
    :goto_20
    int-to-float v1, p1

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1761
    return-object v0

    .line 1753
    :cond_2a
    const/16 v0, 0x16

    goto :goto_f

    .line 1756
    :cond_2d
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1757
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1758
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_20
.end method

.method go(I)V
    .registers 11

    .prologue
    const/4 v8, -0x1

    const/4 v7, 0x3

    const/4 v1, 0x0

    const/4 v6, 0x0

    .line 339
    const/4 v0, 0x1

    if-ne p1, v0, :cond_45

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    if-nez v0, :cond_45

    .line 341
    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/DwModel;->forSex(Z)Ljava/util/List;

    move-result-object v0

    .line 342
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_25

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eq v2, v3, :cond_25

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 343
    :cond_25
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_45

    .line 344
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwRun;->load(Lcom/isaigu/gymapp/bodytech/DwModel$Program;J)V

    move v0, v1

    .line 345
    :goto_33
    if-ge v0, v7, :cond_44

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_41

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aput-boolean v1, v2, v0

    :cond_41
    add-int/lit8 v0, v0, 0x1

    goto :goto_33

    .line 346
    :cond_44
    const/4 p1, 0x2

    .line 349
    :cond_45
    iput p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    .line 350
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 351
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 352
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 353
    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 354
    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    .line 355
    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    .line 356
    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->rhythm:Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

    .line 357
    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    .line 358
    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    .line 359
    iput-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    move v0, v1

    .line 360
    :goto_6f
    if-ge v0, v7, :cond_80

    .line 361
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aput-object v6, v1, v0

    .line 362
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aput-object v6, v1, v0

    .line 363
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aput-object v6, v1, v0

    .line 360
    add-int/lit8 v0, v0, 0x1

    goto :goto_6f

    .line 366
    :cond_80
    packed-switch p1, :pswitch_data_be

    .line 371
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildDone()Landroid/view/View;

    move-result-object v0

    .line 373
    :goto_87
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->content:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 374
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->enter(Landroid/view/View;)V

    .line 375
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateHeader()V

    .line 376
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownState:I

    .line 377
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownCur:I

    .line 378
    if-ne p1, v7, :cond_a8

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    .line 379
    :cond_a8
    return-void

    .line 367
    :pswitch_a9
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildClient()Landroid/view/View;

    move-result-object v0

    goto :goto_87

    .line 368
    :pswitch_ae
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildGoal()Landroid/view/View;

    move-result-object v0

    goto :goto_87

    .line 369
    :pswitch_b3
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildZones()Landroid/view/View;

    move-result-object v0

    goto :goto_87

    .line 370
    :pswitch_b8
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildRun()Landroid/view/View;

    move-result-object v0

    goto :goto_87

    .line 366
    nop

    :pswitch_data_be
    .packed-switch 0x0
        :pswitch_a9
        :pswitch_ae
        :pswitch_b3
        :pswitch_b8
    .end packed-switch
.end method

.method gradient(FII)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 1738
    invoke-static {p2, p1, v0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    return-object v0
.end method

.method gradientOval(II)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .prologue
    .line 1742
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1743
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1744
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1745
    return-object v0
.end method

.method hide()V
    .registers 3

    .prologue
    .line 203
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hiding:Z

    .line 204
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 207
    :try_start_a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    if-eqz v0, :cond_19

    .line 208
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 209
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_19} :catch_1d

    .line 213
    :cond_19
    :goto_19
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hiding:Z

    .line 214
    return-void

    .line 211
    :catch_1d
    move-exception v0

    goto :goto_19
.end method

.method hintView()Landroid/widget/TextView;
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 392
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, ""

    const/high16 v2, 0x41600000    # 14.0f

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v0, v1, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    .line 393
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 394
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 395
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 396
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 397
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    return-object v0
.end method

.method info()V
    .registers 8

    .prologue
    .line 1603
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "Deep Wave \u2014 \u043a\u0430\u043a \u0434\u0435\u0439\u0441\u0442\u0432\u0430"

    const-string v2, "Aussie \u0442\u043e\u043a \u00b7 \u043a\u043e\u0440\u0435\u043c, \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435, \u0431\u0435\u0434\u0440\u0430 \u00b7 \u043f\u0430\u0441\u0438\u0432\u043d\u043e"

    const/16 v3, 0x3ac

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v1

    .line 1604
    const-string v0, "\u0422\u043e\u043a\u044a\u0442"

    const-string v2, "\u0421\u0438\u043d\u0443\u0441\u043e\u0438\u0434\u0430\u043b\u0435\u043d \u0442\u043e\u043a \u0441 \u0447\u0435\u0441\u0442\u043e\u0442\u0430 1 kHz (4 kHz \u0432 \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0435\u0442\u043e), \u043f\u043e\u0434\u0430\u0434\u0435\u043d \u043d\u0430 \u043a\u0440\u0430\u0442\u043a\u0438 \u043f\u0430\u043a\u0435\u0442\u0438 \u2014 \u0430\u0432\u0441\u0442\u0440\u0430\u043b\u0438\u0439\u0441\u043a\u0438\u044f\u0442 (Aussie) \u0442\u043e\u043a \u043d\u0430 Alex Ward, La Trobe University. \u041f\u0440\u0438 kHz \u043a\u043e\u0436\u0430\u0442\u0430 \u043f\u0440\u043e\u043f\u0443\u0441\u043a\u0430 \u0442\u043e\u043a\u0430 \u043f\u043e-\u043b\u0435\u0441\u043d\u043e, \u0430 \u043f\u0430\u043a\u0435\u0442\u0438\u0442\u0435 \u043e\u0442 2\u20134 ms \u0434\u0430\u0432\u0430\u0442 \u043d\u0430\u0439-\u0433\u043e\u043b\u044f\u043c\u0430\u0442\u0430 \u0441\u0438\u043b\u0430 (4 ms) \u0438\u043b\u0438 \u043d\u0430\u0439-\u0433\u043e\u043b\u044f\u043c \u043a\u043e\u043c\u0444\u043e\u0440\u0442 (2 ms) \u043e\u0442 kHz \u0442\u043e\u043a\u043e\u0432\u0435\u0442\u0435. \u0420\u0438\u0442\u044a\u043c\u044a\u0442 \u043d\u0430 \u043f\u0430\u043a\u0435\u0442\u0438\u0442\u0435 (2\u201380 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430) \u0440\u0435\u0448\u0430\u0432\u0430 \u043a\u0430\u043a\u0432\u043e \u043f\u0440\u0430\u0432\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u044a\u0442: \u043f\u043e\u0442\u0440\u0435\u043f\u0432\u0430\u043d\u0435, \u0432\u0438\u0431\u0440\u0430\u0446\u0438\u044f \u0438\u043b\u0438 \u043f\u044a\u043b\u043d\u043e \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435. \u041a\u043e\u0441\u0442\u044e\u043c\u044a\u0442 \u0434\u0430\u0432\u0430 \u0435\u0434\u043d\u0430 \u0444\u043e\u0440\u043c\u0430 \u043d\u0430 \u0442\u043e\u043a\u0430 \u043d\u0430 \u0432\u0441\u0438\u0447\u043a\u0438 \u0437\u043e\u043d\u0438, \u0430 \u0441\u0438\u043b\u0430\u0442\u0430 \u2014 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u043e\u0442\u0434\u0435\u043b\u043d\u043e."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1609
    const-string v0, "\u0415\u0434\u043d\u0430 \u0437\u043e\u043d\u0430 \u043d\u0430\u0432\u0435\u0434\u043d\u044a\u0436"

    const-string v2, "\u0417\u043e\u043d\u0438\u0442\u0435 \u043d\u0438\u043a\u043e\u0433\u0430 \u043d\u0435 \u0440\u0430\u0431\u043e\u0442\u044f\u0442 \u0435\u0434\u043d\u043e\u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e: \u0440\u0435\u0434\u0443\u0432\u0430\u0442 \u0441\u0435 \u043e\u0442 \u043a\u043e\u043b\u044f\u043d\u043e\u0442\u043e \u043d\u0430\u0433\u043e\u0440\u0435 \u2014 \u0431\u0435\u0434\u0440\u0430, \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435, \u043a\u043e\u0440\u0435\u043c \u2014 \u0441 \u043f\u043e\u043b\u043e\u0432\u0438\u043d \u0441\u0435\u043a\u0443\u043d\u0434\u0430 \u043f\u0430\u0443\u0437\u0430 \u043c\u0435\u0436\u0434\u0443 \u0442\u044f\u0445, \u0430 \u043f\u043e\u0447\u0438\u0432\u0430\u0449\u0430\u0442\u0430 \u0437\u043e\u043d\u0430 \u0435 \u0438\u0437\u043a\u043b\u044e\u0447\u0435\u043d\u0430. \u041a\u043e\u0441\u0442\u044e\u043c\u044a\u0442 \u043d\u044f\u043c\u0430 \u0433\u0430\u043b\u0432\u0430\u043d\u0438\u0447\u043d\u043e \u0440\u0430\u0437\u0434\u0435\u043b\u044f\u043d\u0435 \u043c\u0435\u0436\u0434\u0443 \u043a\u0430\u043d\u0430\u043b\u0438\u0442\u0435 \u0438 \u043f\u0440\u0438 Aussie \u0442\u043e\u043a\u0430 \u043f\u0430\u043a\u0435\u0442\u0438\u0442\u0435 \u043d\u0430 \u0437\u043e\u043d\u0438\u0442\u0435, \u043f\u0443\u0441\u043d\u0430\u0442\u0438 \u0437\u0430\u0435\u0434\u043d\u043e, \u0441\u0435 \u0437\u0430\u0441\u0442\u044a\u043f\u0432\u0430\u0442 \u043f\u0440\u0435\u0437 \u0446\u044f\u043b\u043e\u0442\u043e \u0432\u0440\u0435\u043c\u0435 \u2014 \u0442\u043e\u043a\u044a\u0442 \u0431\u0438 \u043c\u0438\u043d\u0430\u0432\u0430\u043b \u0438 \u043c\u0435\u0436\u0434\u0443 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438 \u043d\u0430 \u0440\u0430\u0437\u043b\u0438\u0447\u043d\u0438 \u0437\u043e\u043d\u0438 (\u043f\u0430\u0440\u0435\u043d\u0435 \u0432 \u0435\u0434\u043d\u0430 \u0442\u043e\u0447\u043a\u0430, \u043d\u0435\u0440\u0430\u0432\u043d\u0430 \u0441\u0438\u043b\u0430). \u041d\u0430 \u0441\u043c\u0435\u043d\u0438 \u0432\u0441\u0435\u043a\u0438 \u0442\u043e\u043a \u0441\u0435 \u0437\u0430\u0442\u0432\u0430\u0440\u044f \u0441\u0430\u043c\u043e \u043c\u0435\u0436\u0434\u0443 \u0441\u0432\u043e\u0438\u0442\u0435 \u0434\u0432\u0430 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0430. \u0412\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430 \u043f\u043e\u043b\u0443\u0447\u0430\u0432\u0430 \u043f\u044a\u043b\u043d\u043e\u0442\u043e \u0441\u0438 \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435 \u0438 \u043f\u043e\u0447\u0438\u0432\u043a\u0430\u0442\u0430, \u043a\u043e\u044f\u0442\u043e \u0444\u0438\u0437\u0438\u043e\u043b\u043e\u0433\u0438\u044f\u0442\u0430 \u0438\u0441\u043a\u0430 (\u043b\u0438\u0444\u0442: 6 \u0441 \u0440\u0430\u0431\u043e\u0442\u0430, \u2265 12 \u0441 \u043f\u043e\u0447\u0438\u0432\u043a\u0430)."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1615
    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwModel;->KIND:[Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    array-length v3, v2

    const/4 v0, 0x0

    :goto_1e
    if-ge v0, v3, :cond_55

    aget-object v4, v2, v0

    .line 1616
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

    .line 1615
    add-int/lit8 v0, v0, 0x1

    goto :goto_1e

    .line 1618
    :cond_55
    const-string v0, "\u0421\u0438\u043b\u0430\u0442\u0430"

    const-string v2, "\u0412\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430 \u0438\u043c\u0430 \u0441\u0432\u043e\u044f \u0441\u0438\u043b\u0430, \u0432\u0434\u0438\u0433\u0430\u043d\u0430 \u043f\u043e \u0443\u0441\u0435\u0449\u0430\u043d\u0435\u0442\u043e \u043d\u0430 \u043a\u043b\u0438\u0435\u043d\u0442\u0430: \u0434\u0432\u0438\u0433\u0430\u0442\u0435\u043b\u043d\u0438\u0442\u0435 \u0444\u0430\u0437\u0438 \u2014 \u201e\u043d\u0430\u0439-\u0441\u0438\u043b\u043d\u043e\u0442\u043e \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435, \u043a\u043e\u0435\u0442\u043e \u0441\u0435 \u0442\u044a\u0440\u043f\u0438 \u0441\u043f\u043e\u043a\u043e\u0439\u043d\u043e, \u0431\u0435\u0437 \u0431\u043e\u043b\u043a\u0430 \u0438 \u043f\u0430\u0440\u0435\u043d\u0435\u201c; \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0435\u0442\u043e \u2014 \u0441\u0430\u043c\u043e \u0438\u0437\u0442\u0440\u044a\u043f\u0432\u0430\u043d\u0435. Deep Wave \u043f\u043e\u043c\u043d\u0438 \u0441\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430 \u0437\u0430 \u0432\u0441\u0435\u043a\u0438 \u0432\u0438\u0434 \u0444\u0430\u0437\u0430 \u0438 \u0441\u043b\u0435\u0434\u0432\u0430\u0449\u0438\u044f \u043f\u044a\u0442 \u0437\u0430\u043f\u043e\u0447\u0432\u0430 \u043c\u0430\u043b\u043a\u043e \u043f\u043e-\u043d\u0438\u0441\u043a\u043e \u043e\u0442 \u043d\u0435\u044f. \u0423\u0441\u0438\u043b\u0432\u0430\u043d\u0435\u0442\u043e \u043d\u0430 \u043a\u0430\u043d\u0430\u043b\u0430 \u043e\u0442 \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u041a\u043e\u0441\u0442\u044e\u043c bodytech \u0441\u0435 \u043f\u0440\u0438\u043b\u0430\u0433\u0430 \u043e\u0442\u0433\u043e\u0440\u0435."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1622
    const-string v0, "\u041a\u0443\u0440\u0441 \u0438 \u043f\u043e\u0447\u0438\u0432\u043a\u0430"

    const-string v2, "\u0414\u0432\u0438\u0433\u0430\u0442\u0435\u043b\u043d\u0438\u0442\u0435 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0438 \u2014 \u043f\u0440\u0435\u0437 \u043f\u043e\u043d\u0435 48 \u0447\u0430\u0441\u0430 (\u043c\u0443\u0441\u043a\u0443\u043b\u044a\u0442 \u0443\u043a\u0440\u0435\u043f\u0432\u0430 \u0432 \u043f\u043e\u0447\u0438\u0432\u043a\u0430\u0442\u0430), \u201e\u0410\u043d\u0442\u0438\u0435\u0439\u0434\u0436\u0438\u043d\u0433\u201c \u2014 \u043f\u0440\u0435\u0437 72; \u201e\u0414\u0440\u0435\u043d\u0430\u0436\u201c \u2014 \u0438 \u043f\u0440\u0435\u0437 \u0434\u0435\u043d. \u041f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430\u0442\u0430 \u0441\u0435 \u0431\u0440\u043e\u0438 \u0437\u0430 \u043a\u0443\u0440\u0441\u0430 \u043e\u0442 60 % \u043e\u0442 \u043f\u043b\u0430\u043d\u0430."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1624
    const-string v0, "\u041a\u0430\u043a\u0432\u043e \u0435 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e"

    const-string v2, "\u0415\u043b\u0435\u043a\u0442\u0440\u043e\u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f\u0442\u0430 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e \u0443\u0432\u0435\u043b\u0438\u0447\u0430\u0432\u0430 \u0441\u0438\u043b\u0430\u0442\u0430, \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430\u0442\u0430 \u043c\u0430\u0441\u0430 \u0438 \u0441\u0438\u043d\u0442\u0435\u0437\u0430 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0435\u043d \u043f\u0440\u043e\u0442\u0435\u0438\u043d, \u0443\u0441\u0438\u043b\u0432\u0430 \u0432\u0435\u043d\u043e\u0437\u043d\u0438\u044f \u0438 \u043b\u0438\u043c\u0444\u043d\u0438\u044f \u043e\u0442\u0442\u043e\u043a \u0438 (\u0441 \u0443\u043f\u0440\u0430\u0436\u043d\u0435\u043d\u0438\u044f) \u043f\u0440\u0438\u0431\u0438\u0440\u0430 \u0434\u0438\u0430\u0441\u0442\u0430\u0437\u0430\u0442\u0430 \u0441\u043b\u0435\u0434 \u0440\u0430\u0436\u0434\u0430\u043d\u0435. kHz \u0442\u043e\u043a\u044a\u0442 \u043d\u0435 \u0435 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e \u043f\u043e-\u0441\u0438\u043b\u0435\u043d \u043e\u0442 \u043e\u0431\u0438\u043a\u043d\u043e\u0432\u0435\u043d\u0438\u0442\u0435 \u0438\u043c\u043f\u0443\u043b\u0441\u0438 \u2014 \u0441\u0440\u0430\u0432\u043d\u0438\u043c \u0435, \u0441 \u043f\u043e-\u0433\u043e\u043b\u044f\u043c \u043a\u043e\u043c\u0444\u043e\u0440\u0442 \u043f\u0440\u0438 2.5\u20134 kHz. \u041a\u043e\u043b\u0430\u0433\u0435\u043d\u044a\u0442 \u0438 \u0446\u0435\u043b\u0443\u043b\u0438\u0442\u044a\u0442 \u2014 \u043f\u043e\u0434\u043a\u0440\u0435\u043f\u0435\u043d\u0438 \u043d\u0435\u043f\u0440\u044f\u043a\u043e (\u043a\u0440\u044a\u0432\u043e\u0442\u043e\u043a, \u0434\u0440\u0435\u043d\u0430\u0436, \u043c\u0435\u0445\u0430\u043d\u0438\u0447\u0435\u043d \u0441\u0442\u0438\u043c\u0443\u043b). \u041c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u043d\u0435 \u0441\u0435 \u0442\u043e\u043f\u044f\u0442 \u043b\u043e\u043a\u0430\u043b\u043d\u043e. Deep Wave \u0435 \u043a\u043e\u0437\u043c\u0435\u0442\u0438\u0447\u043d\u0430 \u0438 \u0443\u0435\u043b\u043d\u0435\u0441 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430, \u043d\u0435 \u043b\u0435\u0447\u0435\u043d\u0438\u0435."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1629
    const-string v0, "\u041f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u044f"

    const-string v2, "\u041f\u0435\u0439\u0441\u043c\u0435\u0439\u043a\u044a\u0440, \u0434\u0435\u0444\u0438\u0431\u0440\u0438\u043b\u0430\u0442\u043e\u0440 \u0438\u043b\u0438 \u0434\u0440\u0443\u0433 \u0438\u043c\u043f\u043b\u0430\u043d\u0442\u0438\u0440\u0430\u043d \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u043d\u0435\u043d \u0443\u0440\u0435\u0434\n\u0411\u0440\u0435\u043c\u0435\u043d\u043d\u043e\u0441\u0442\n\u0415\u043f\u0438\u043b\u0435\u043f\u0441\u0438\u044f\n\u0422\u0440\u043e\u043c\u0431\u043e\u0437\u0430 \u0441\u0435\u0433\u0430 \u0438\u043b\u0438 \u0432 \u043c\u0438\u043d\u0430\u043b\u043e\u0442\u043e (\u043a\u0440\u0430\u043a\u0430\u0442\u0430)\n\u0410\u043a\u0442\u0438\u0432\u043d\u043e \u043e\u043d\u043a\u043e\u043b\u043e\u0433\u0438\u0447\u043d\u043e \u0437\u0430\u0431\u043e\u043b\u044f\u0432\u0430\u043d\u0435\n\u0422\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u0430, \u043e\u0441\u0442\u0440\u043e \u0432\u044a\u0437\u043f\u0430\u043b\u0435\u043d\u0438\u0435 \u0438\u043b\u0438 \u0438\u043d\u0444\u0435\u043a\u0446\u0438\u044f\n\u041c\u0435\u0442\u0430\u043b\u0435\u043d \u0438\u043c\u043f\u043b\u0430\u043d\u0442 \u0432 \u0437\u043e\u043d\u0430\u0442\u0430 \u043d\u0430 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438\u0442\u0435\n\u0420\u0430\u043d\u0430, \u0435\u043a\u0437\u0435\u043c\u0430, \u0438\u0437\u0433\u0430\u0440\u044f\u043d\u0435 \u0438\u043b\u0438 \u043f\u0440\u044f\u0441\u043d\u0430 \u043e\u043f\u0435\u0440\u0430\u0446\u0438\u044f \u0432 \u0437\u043e\u043d\u0430\u0442\u0430\n\u041d\u0435\u043a\u043e\u043d\u0442\u0440\u043e\u043b\u0438\u0440\u0430\u043d\u043e \u0432\u0438\u0441\u043e\u043a\u043e \u043a\u0440\u044a\u0432\u043d\u043e \u0438\u043b\u0438 \u0441\u044a\u0440\u0434\u0435\u0447\u043d\u043e \u0437\u0430\u0431\u043e\u043b\u044f\u0432\u0430\u043d\u0435\n\u041d\u0430\u0440\u0443\u0448\u0435\u043d\u0430 \u0447\u0443\u0432\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u043d\u043e\u0441\u0442 \u043d\u0430 \u043a\u043e\u0436\u0430\u0442\u0430 \u0432 \u0437\u043e\u043d\u0430\u0442\u0430"

    const-string v3, "\n"

    const-string v4, " \u00b7 "

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1630
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 1631
    return-void
.end method

.method lastLevel(I)I
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 936
    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_b

    move v0, v1

    .line 941
    :goto_a
    return v0

    .line 937
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->sessions(J)Ljava/util/List;

    move-result-object v3

    .line 938
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    :goto_1a
    if-ltz v2, :cond_3d

    .line 939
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

    .line 938
    :cond_39
    add-int/lit8 v0, v2, -0x1

    move v2, v0

    goto :goto_1a

    :cond_3d
    move v0, v1

    .line 941
    goto :goto_a
.end method

.method pickClient(Lcom/isaigu/gymapp/bean/TrainUser;)V
    .registers 10

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 610
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_48

    if-eqz p1, :cond_48

    iget-wide v4, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v4, v6

    if-nez v0, :cond_48

    move v3, v1

    .line 611
    :goto_11
    if-nez p1, :cond_4d

    .line 612
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    .line 613
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->guestFemale:Z

    if-eqz v0, :cond_4a

    const-string v0, "\u0413\u043e\u0441\u0442"

    :goto_1d
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    .line 614
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->guestFemale:Z

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    .line 620
    :goto_23
    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    .line 621
    if-nez v3, :cond_33

    .line 622
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->ongoing(J)Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 623
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    .line 625
    :cond_33
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwModel;->fits(Lcom/isaigu/gymapp/bodytech/DwModel$Program;Z)Z

    move-result v0

    if-nez v0, :cond_44

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 626
    :cond_44
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 627
    return-void

    :cond_48
    move v3, v2

    .line 610
    goto :goto_11

    .line 613
    :cond_4a
    const-string v0, "\u0413\u043e\u0441\u0442 \u00b7 \u043c\u044a\u0436"

    goto :goto_1d

    .line 616
    :cond_4d
    iget-wide v4, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iput-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    .line 617
    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    .line 618
    iget-object v0, p1, Lcom/isaigu/gymapp/bean/TrainUser;->gender:Lcom/isaigu/gymapp/bean/Gender;

    sget-object v4, Lcom/isaigu/gymapp/bean/Gender;->Male:Lcom/isaigu/gymapp/bean/Gender;

    if-eq v0, v4, :cond_61

    move v0, v1

    :goto_5e
    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    goto :goto_23

    :cond_61
    move v0, v2

    goto :goto_5e
.end method

.method pill(Ljava/lang/String;ZI)Landroid/widget/TextView;
    .registers 10

    .prologue
    const/high16 v4, 0x41800000    # 16.0f

    const/high16 v5, 0x41b00000    # 22.0f

    const/4 v3, 0x0

    .line 1002
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v2, 0x41600000    # 14.0f

    if-eqz p2, :cond_43

    const/4 v0, -0x1

    :goto_c
    invoke-static {v1, p1, v2, v0, p2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1003
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1004
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v1, v0, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1005
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1006
    if-eqz p2, :cond_48

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p3, v0, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 1007
    :goto_2f
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    int-to-float v3, v3

    .line 1006
    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1008
    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 1009
    return-object v1

    .line 1002
    :cond_43
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_c

    .line 1007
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
    .registers 14

    .prologue
    const/16 v12, 0x10

    const/high16 v11, 0x41400000    # 12.0f

    const/high16 v10, 0x41200000    # 10.0f

    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 849
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->card()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 850
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 851
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 852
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

    invoke-static {v2, v3, v4, v5, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v8, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 854
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->tag:Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41300000    # 11.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    invoke-static {v2, v3, v4, v5, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 855
    const v3, 0x3df5c28f    # 0.12f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 856
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 857
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 858
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    .line 859
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->fillStrip(Lcom/isaigu/gymapp/bodytech/DwArt$Strip;Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V

    .line 860
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v4, 0x42180000    # 38.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 861
    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 862
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 863
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v4, v4, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v2

    .line 864
    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-lez v0, :cond_15b

    if-lez v2, :cond_15b

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-lt v2, v0, :cond_138

    const-string v0, "\u041a\u0443\u0440\u0441\u044a\u0442 \u0435 \u043c\u0438\u043d\u0430\u0442 \u00b7 \u043f\u043e\u0434\u0434\u0440\u044a\u0436\u043a\u0430"

    .line 866
    :goto_ac
    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-lez v3, :cond_106

    if-lez v2, :cond_106

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-ge v2, v3, :cond_106

    .line 867
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 868
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 869
    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v3, v8, v4, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 870
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCol()I

    move-result v5

    invoke-virtual {p0, v2, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->courseDots(III)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 871
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0434\u043d\u0435\u0441 \u0435 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "-\u0430\u0442\u0430"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v4, v2, v11, v5, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 872
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 874
    :cond_106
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

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v2, v0, v11, v3, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 875
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v0, v8, v2, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 876
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 877
    return-object v1

    .line 864
    :cond_138
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041c\u0438\u043d\u0430\u0442\u0438 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u043e\u0442 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_ac

    .line 865
    :cond_15b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041a\u0443\u0440\u0441 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0438"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_ac
.end method

.method postpartumCard()Landroid/view/View;
    .registers 16

    .prologue
    const/4 v9, 0x4

    const/4 v14, -0x2

    const/high16 v13, 0x42300000    # 44.0f

    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 945
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->card()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 946
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppWeeks(J)I

    move-result v5

    .line 947
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppCsection(J)Z

    move-result v6

    .line 948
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

    .line 949
    :goto_3d
    const/high16 v7, 0x41800000    # 16.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    .line 948
    invoke-static {v2, v0, v7, v8, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 950
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v2, "\u041e\u0442 6-\u0430\u0442\u0430 \u0441\u0435\u0434\u043c\u0438\u0446\u0430 \u0438 \u0441 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 \u043e\u0442 \u043b\u0435\u043a\u0430\u0440; \u0441\u043b\u0435\u0434 \u0441\u0435\u043a\u0446\u0438\u043e \u043a\u043e\u0440\u0435\u043c\u044a\u0442 \u2014 \u043e\u0442 12-\u0430\u0442\u0430."

    const/high16 v7, 0x41400000    # 12.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v0, v2, v7, v8, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 952
    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/high16 v7, 0x41200000    # 10.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-virtual {v0, v1, v2, v1, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 953
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 954
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 955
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

    .line 956
    new-array v9, v9, [I

    fill-array-data v9, :array_10e

    move v0, v1

    .line 957
    :goto_8a
    array-length v2, v8

    if-ge v0, v2, :cond_cd

    .line 958
    if-ltz v5, :cond_cb

    invoke-static {v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->bucket(I)I

    move-result v2

    if-ne v2, v0, :cond_cb

    move v2, v3

    .line 959
    :goto_96
    aget-object v10, v8, v0

    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v11, v11, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    invoke-virtual {p0, v10, v2, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v2

    .line 960
    new-instance v10, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v11, 0x12

    aget v12, v9, v0

    invoke-direct {v10, p0, v11, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 961
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v11

    invoke-direct {v10, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 962
    const/high16 v11, 0x41000000    # 8.0f

    invoke-virtual {p0, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 963
    invoke-virtual {v7, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 957
    add-int/lit8 v0, v0, 0x1

    goto :goto_8a

    .line 948
    :cond_c3
    const-string v0, ""

    goto/16 :goto_35

    .line 949
    :cond_c7
    const-string v0, "\u041a\u043e\u0433\u0430 \u0431\u0435\u0448\u0435 \u0440\u0430\u0436\u0434\u0430\u043d\u0435\u0442\u043e?"

    goto/16 :goto_3d

    :cond_cb
    move v2, v1

    .line 958
    goto :goto_96

    .line 965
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

    .line 966
    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v5, 0x13

    if-eqz v6, :cond_10b

    :goto_f2
    invoke-direct {v2, p0, v5, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 967
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v1, v14, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 968
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 969
    return-object v4

    .line 965
    :cond_108
    const-string v0, ""

    goto :goto_d6

    :cond_10b
    move v1, v3

    .line 966
    goto :goto_f2

    .line 956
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
    .line 697
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-ne v0, p1, :cond_12e

    const/4 v0, 0x1

    .line 698
    :goto_5
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v3, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 699
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 700
    const/16 v1, 0x10

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 701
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

    .line 702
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

    .line 703
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x7

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->indexOf(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)I

    move-result v5

    invoke-direct {v1, p0, v2, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 704
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 705
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget v5, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->glyph:I

    iget v6, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    invoke-direct {v1, v2, v5, v6}, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;-><init>(Landroid/content/Context;II)V

    .line 706
    iput-boolean v0, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->solid:Z

    .line 707
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42580000    # 54.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/high16 v6, 0x42580000    # 54.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 708
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 709
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 710
    const/16 v1, 0x50

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 711
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v6, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->name:Ljava/lang/String;

    const/high16 v7, 0x41880000    # 17.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v9, 0x1

    invoke-static {v1, v6, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 712
    const/4 v6, 0x1

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 713
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 714
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 715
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

    .line 717
    const v1, 0x3df5c28f    # 0.12f

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 718
    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x40000000    # 2.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-virtual {v6, v1, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 719
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 720
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 721
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->result:Ljava/lang/String;

    const/high16 v7, 0x41500000    # 13.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    const/4 v9, 0x0

    invoke-static {v1, v2, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 722
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 723
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 724
    const/4 v2, 0x0

    const/high16 v7, 0x40800000    # 4.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    const/4 v8, 0x0

    const/high16 v9, 0x40800000    # 4.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-virtual {v1, v2, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 725
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 726
    const-string v1, ""

    .line 727
    const/4 v2, 0x0

    :goto_122
    const/4 v7, 0x3

    if-ge v2, v7, :cond_158

    .line 728
    iget-object v7, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->zones:[Z

    aget-boolean v7, v7, v2

    if-nez v7, :cond_133

    .line 727
    :goto_12b
    add-int/lit8 v2, v2, 0x1

    goto :goto_122

    .line 697
    :cond_12e
    const/4 v0, 0x0

    goto/16 :goto_5

    .line 715
    :cond_131
    const/4 v1, 0x0

    goto :goto_cd

    .line 729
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

    .line 731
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

    .line 732
    iget-wide v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v10, 0x0

    cmp-long v2, v8, v10

    if-lez v2, :cond_1a8

    .line 733
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v7, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v2, v8, v9, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v2

    .line 734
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

    .line 736
    :cond_1a8
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v7, 0x41400000    # 12.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    const/4 v9, 0x0

    invoke-static {v2, v1, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 737
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 738
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 739
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 740
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 741
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 742
    invoke-virtual {v4, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 743
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v5, -0x1

    invoke-direct {v1, v2, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 744
    if-eqz v0, :cond_258

    .line 745
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "i"

    const/high16 v2, 0x41600000    # 14.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v5, 0x1

    invoke-static {v0, v1, v2, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 746
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 747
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

    .line 748
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v2, 0x8

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->indexOf(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)I

    move-result v4

    invoke-direct {v0, p0, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 749
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/16 v5, 0x35

    invoke-direct {v0, v2, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 750
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 751
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 752
    invoke-virtual {v3, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 753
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

    .line 755
    :cond_258
    return-object v3

    .line 734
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

    .line 747
    :cond_274
    const v0, 0x1a0b2348

    goto :goto_1fe
.end method

.method programInfo(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V
    .registers 11

    .prologue
    .line 1634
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

    .line 1635
    const-string v0, "\u0417\u0430 \u043a\u043e\u0433\u043e"

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->forWhom:Ljava/lang/String;

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1636
    const-string v0, "\u041a\u0430\u043a \u0434\u0435\u0439\u0441\u0442\u0432\u0430"

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->how:Ljava/lang/String;

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1637
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1638
    iget-object v3, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v4, v3

    const/4 v0, 0x0

    :goto_3c
    if-ge v0, v4, :cond_8e

    aget-object v5, v3, v0

    .line 1639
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

    .line 1640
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

    .line 1638
    add-int/lit8 v0, v0, 0x1

    goto :goto_3c

    .line 1642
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

    .line 1643
    const-string v0, "\u041a\u0430\u043a\u0432\u043e \u0435 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e"

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->evidence:Ljava/lang/String;

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1644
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

    .line 1645
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 1646
    return-void
.end method

.method reshow(Landroid/app/Activity;)V
    .registers 4

    .prologue
    .line 193
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 199
    :goto_c
    return-void

    .line 194
    :cond_d
    if-eqz p1, :cond_11

    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    .line 195
    :cond_11
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->show()V
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_14} :catch_15

    goto :goto_c

    .line 196
    :catch_15
    move-exception v0

    .line 197
    const-string v1, "DwScreen.reshow"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c
.end method

.method round(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 8

    .prologue
    const/high16 v5, 0x41b00000    # 22.0f

    .line 285
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41880000    # 17.0f

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v3, 0x1

    invoke-static {v0, p1, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 286
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 287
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

    .line 288
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 289
    return-object v0
.end method

.method sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 1668
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v2, 0x41700000    # 15.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v4, 0x1

    invoke-static {v0, p2, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 1669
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

    .line 1670
    iget-object v0, p1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1671
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v2, 0x41600000    # 14.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, p3, v2, v3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1672
    const/high16 v1, 0x40400000    # 3.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1673
    iget-object v1, p1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1674
    return-void

    .line 1669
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

    .line 157
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const v2, 0x103000a

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    .line 158
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 159
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 160
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 162
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 163
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    .line 164
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 165
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42700000    # 60.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->content:Landroid/widget/FrameLayout;

    .line 167
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v6, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 168
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 169
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 170
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    .line 172
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 173
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42800000    # 64.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 176
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 177
    if-eqz v0, :cond_ce

    .line 178
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->bgTop:I

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 179
    invoke-virtual {v0, v6, v6}, Landroid/view/Window;->setLayout(II)V

    .line 181
    :cond_ce
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0, v8}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 182
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 183
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 184
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildHeader()V

    .line 185
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 186
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsFullscreen;->showDialog(Landroid/app/Dialog;)V

    .line 187
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 188
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 189
    return-void
.end method

.method showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V
    .registers 4

    .prologue
    .line 1677
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const v1, 0x3f666666    # 0.9f

    invoke-static {v0, p1, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->fitHeight(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;F)V

    .line 1678
    iget-object v0, p1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsFullscreen;->showDialog(Landroid/app/Dialog;)V

    .line 1679
    return-void
.end method

.method startRun()V
    .registers 5

    .prologue
    .line 1052
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 1053
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->blocker()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 1054
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 1063
    :goto_d
    return-void

    .line 1057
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

    .line 1058
    :cond_27
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    .line 1059
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    const/4 v1, 0x1

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->wave:I

    .line 1060
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->smooth()Z

    move-result v1

    iput-boolean v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    .line 1061
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->start()V

    .line 1062
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_d
.end method

.method status(J)Ljava/lang/String;
    .registers 10

    .prologue
    .line 580
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwStore;->last(J)Lcom/isaigu/gymapp/bodytech/DwStore$Entry;

    move-result-object v0

    .line 581
    if-nez v0, :cond_b

    const-string v0, "\u041d\u043e\u0432 \u0432 Deep Wave"

    .line 588
    :cond_a
    :goto_a
    return-object v0

    .line 582
    :cond_b
    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->prog:Ljava/lang/String;

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwModel;->byId(Ljava/lang/String;)Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    move-result-object v0

    .line 583
    if-nez v0, :cond_16

    const-string v0, "Deep Wave"

    goto :goto_a

    .line 584
    :cond_16
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v1, p1, p2, v2}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v1

    .line 585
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

    .line 586
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v1, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwStore;->readyAt(J)J

    move-result-wide v2

    .line 587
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

    .line 585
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

    .line 1270
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v2, 0x41c00000    # 24.0f

    if-lez p3, :cond_3b

    const/4 v0, -0x1

    :goto_c
    const/4 v3, 0x1

    invoke-static {v1, p1, v2, v0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1271
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1272
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 1273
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

    .line 1275
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Step;

    invoke-direct {v0, p0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Step;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;I)V

    invoke-static {v1, v0, p3}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 1276
    return-object v1

    .line 1270
    :cond_3b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_c

    .line 1274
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

    .line 1697
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 1699
    const/4 v0, -0x1

    .line 1700
    packed-switch p2, :pswitch_data_7a

    .line 1715
    :pswitch_11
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

    .line 1716
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    .line 1719
    :goto_28
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1720
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1721
    return-void

    .line 1702
    :pswitch_38
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const v2, -0x29e074

    const v3, 0x3f266666    # 0.65f

    invoke-static {v5, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v2

    invoke-virtual {p0, v1, v5, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->gradient(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    goto :goto_28

    .line 1705
    :pswitch_4c
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    goto :goto_28

    .line 1708
    :pswitch_5a
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->danger:I

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    goto :goto_28

    .line 1711
    :pswitch_68
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 1712
    const v0, -0xe4ed00

    .line 1713
    goto :goto_28

    .line 1700
    nop

    :pswitch_data_7a
    .packed-switch 0x0
        :pswitch_38
        :pswitch_4c
        :pswitch_11
        :pswitch_5a
        :pswitch_68
    .end packed-switch
.end method

.method sub(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 6

    .prologue
    .line 386
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41600000    # 14.0f

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    const/4 v3, 0x0

    invoke-static {v0, p1, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 387
    const/4 v1, 0x0

    const v2, 0x3f933333    # 1.15f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 388
    return-object v0
.end method

.method tile(Lcom/isaigu/gymapp/bean/TrainUser;I)Landroid/view/View;
    .registers 13

    .prologue
    const/high16 v9, 0x42500000    # 52.0f

    const/high16 v4, 0x41600000    # 14.0f

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 553
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_ca

    iget-wide v0, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_ca

    move v0, v6

    .line 554
    :goto_13
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 555
    const/16 v1, 0x10

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 556
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v8, v1, v7, v2, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 557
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

    .line 558
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 559
    invoke-static {v8}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 560
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/isaigu/gymapp/bean/TrainUser;->iconUrl:Ljava/lang/String;

    iget-wide v4, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-direct/range {v0 .. v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    .line 561
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 562
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 563
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41800000    # 16.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v1, v2, v3, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 564
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 565
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 566
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 567
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-wide v2, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-virtual {p0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->status(J)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41500000    # 13.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v1, v2, v3, v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 568
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 569
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 570
    const/high16 v2, 0x40a00000    # 5.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v1, v7, v2, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 571
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 572
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v7, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 573
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 574
    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 575
    return-object v8

    :cond_ca
    move v0, v7

    .line 553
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

    .line 532
    const/4 v0, 0x0

    move v4, v2

    .line 533
    :goto_9
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_64

    .line 534
    rem-int/lit8 v1, v4, 0x3

    if-nez v1, :cond_8e

    .line 535
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 536
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    if-nez v4, :cond_61

    move v0, v2

    :goto_1e
    invoke-static {v3, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v3, v1

    .line 538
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

    .line 539
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-direct {v5, v2, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 540
    rem-int/lit8 v1, v4, 0x3

    if-lez v1, :cond_4b

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 541
    :cond_4b
    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->tile(Lcom/isaigu/gymapp/bean/TrainUser;I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v3, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 533
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    move-object v0, v3

    goto :goto_9

    .line 536
    :cond_61
    const/16 v0, 0xa

    goto :goto_1e

    .line 543
    :cond_64
    if-eqz v0, :cond_8d

    .line 544
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    rem-int/lit8 v1, v1, 0x3

    :goto_6c
    if-lez v1, :cond_8d

    const/4 v3, 0x3

    if-ge v1, v3, :cond_8d

    .line 545
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 546
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 547
    new-instance v4, Landroid/view/View;

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 544
    add-int/lit8 v1, v1, 0x1

    goto :goto_6c

    .line 550
    :cond_8d
    return-void

    :cond_8e
    move-object v3, v0

    goto :goto_26
.end method

.method title(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 6

    .prologue
    .line 382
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

    .line 1046
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwRun;->load(Lcom/isaigu/gymapp/bodytech/DwModel$Program;J)V

    move v0, v1

    .line 1047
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

    .line 1048
    :cond_1d
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 1049
    return-void
.end method

.method toggleZone(I)V
    .registers 7

    .prologue
    const/4 v4, 0x2

    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 1027
    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-ne v2, v4, :cond_22

    .line 1028
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_e

    .line 1037
    :cond_d
    :goto_d
    return-void

    .line 1029
    :cond_e
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v3, v3, p1

    if-nez v3, :cond_20

    :goto_1a
    aput-boolean v0, v2, p1

    .line 1030
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_d

    :cond_20
    move v0, v1

    .line 1029
    goto :goto_1a

    .line 1031
    :cond_22
    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_d

    .line 1032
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

    .line 1033
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v2, v2, p1

    if-eqz v2, :cond_4b

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneCount()I

    move-result v2

    if-eq v2, v0, :cond_d

    .line 1034
    :cond_4b
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v3, v3, p1

    if-nez v3, :cond_5d

    :goto_57
    aput-boolean v0, v2, p1

    .line 1035
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto :goto_d

    :cond_5d
    move v0, v1

    .line 1034
    goto :goto_57
.end method

.method updateHeader()V
    .registers 15

    .prologue
    const/4 v2, 0x2

    const/high16 v13, 0x41800000    # 16.0f

    const/4 v3, 0x1

    const/4 v1, 0x3

    const/4 v4, 0x0

    .line 293
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 294
    new-array v9, v1, [Ljava/lang/String;

    const-string v0, "\u041a\u043b\u0438\u0435\u043d\u0442"

    aput-object v0, v9, v4

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    if-eqz v0, :cond_b8

    const-string v0, "\u0426\u0435\u043b"

    :goto_17
    aput-object v0, v9, v3

    const-string v0, "\u0417\u043e\u043d\u0438 \u0438 \u0441\u0442\u0430\u0440\u0442"

    aput-object v0, v9, v2

    .line 295
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-le v0, v2, :cond_bc

    move v0, v1

    :goto_22
    move v8, v4

    .line 296
    :goto_23
    if-ge v8, v1, :cond_f0

    .line 297
    if-ne v8, v0, :cond_c0

    move v7, v3

    :goto_28
    if-ge v8, v0, :cond_c3

    move v2, v3

    .line 298
    :goto_2b
    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v2, :cond_c6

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

    .line 299
    if-eqz v7, :cond_dd

    const/4 v5, -0x1

    move v6, v5

    :goto_4a
    if-nez v7, :cond_4e

    if-eqz v2, :cond_ed

    :cond_4e
    move v5, v3

    .line 298
    :goto_4f
    invoke-static {v10, v11, v12, v6, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 300
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 301
    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    invoke-virtual {v5, v6, v4, v10, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 302
    if-eqz v7, :cond_87

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    const/high16 v7, 0x41900000    # 18.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    int-to-float v7, v7

    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v10, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/16 v11, 0x40

    invoke-static {v10, v11}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v10

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual {p0, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v11

    invoke-static {v6, v7, v10, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 303
    :cond_87
    if-eqz v2, :cond_98

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-ge v2, v1, :cond_98

    .line 304
    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    invoke-direct {v2, p0, v1, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 305
    invoke-static {v5}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 307
    :cond_98
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x42100000    # 36.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-direct {v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 308
    if-lez v8, :cond_ae

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 309
    :cond_ae
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 296
    add-int/lit8 v2, v8, 0x1

    move v8, v2

    goto/16 :goto_23

    .line 294
    :cond_b8
    const-string v0, "\u041a\u043e\u0440\u0435\u043c"

    goto/16 :goto_17

    .line 295
    :cond_bc
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    goto/16 :goto_22

    :cond_c0
    move v7, v4

    .line 297
    goto/16 :goto_28

    :cond_c3
    move v2, v4

    goto/16 :goto_2b

    .line 298
    :cond_c6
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

    .line 299
    :cond_dd
    if-eqz v2, :cond_e6

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    move v6, v5

    goto/16 :goto_4a

    :cond_e6
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    move v6, v5

    goto/16 :goto_4a

    :cond_ed
    move v5, v4

    goto/16 :goto_4f

    .line 311
    :cond_f0
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-lt v0, v1, :cond_130

    const/16 v0, 0x8

    :goto_f8
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 312
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_132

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

    :goto_116
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 313
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_135

    move v0, v4

    :goto_120
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 314
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-ge v2, v1, :cond_138

    :goto_129
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 315
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 316
    return-void

    :cond_130
    move v0, v4

    .line 311
    goto :goto_f8

    .line 312
    :cond_132
    const-string v0, ""

    goto :goto_116

    .line 313
    :cond_135
    const/16 v0, 0x8

    goto :goto_120

    :cond_138
    move v3, v4

    .line 314
    goto :goto_129
.end method

.method updateRun()V
    .registers 12

    .prologue
    .line 1288
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_9

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    if-nez v0, :cond_a

    .line 1387
    :cond_9
    :goto_9
    return-void

    .line 1289
    :cond_a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_16

    .line 1290
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_9

    .line 1293
    :cond_16
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-nez v0, :cond_21

    .line 1294
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_9

    .line 1297
    :cond_21
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->kind()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v10

    .line 1298
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v2

    .line 1299
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-wide v4, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iput-wide v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->elapsed:D

    .line 1300
    const/4 v1, 0x0

    .line 1301
    const/4 v0, 0x0

    :goto_37
    const/4 v4, 0x3

    if-ge v0, v4, :cond_47

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v4, v4, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v4, v4, v0

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_37

    .line 1302
    :cond_47
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->live:F

    .line 1303
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget v1, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->liveColor:I

    .line 1304
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->minutes:[I

    .line 1305
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->invalidate()V

    .line 1306
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-wide v4, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    sub-double v4, v2, v4

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->clock(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1307
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_1b9

    const-string v0, "\u041f\u0410\u0423\u0417\u0410"

    :goto_78
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1308
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1d2

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    :goto_88
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1309
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_1d8

    const-string v0, "\u0421\u0442\u0430\u0440\u0442\u2026"

    :goto_95
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1310
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    iget v2, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_1dc

    const/high16 v0, 0x3e800000    # 0.25f

    :goto_a8
    invoke-static {v2, v3, v0}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1311
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u043e\u0449\u0435 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseLeft()D

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->clock(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  \u00b7  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneCount()I

    move-result v2

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-boolean v3, v3, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    invoke-virtual {v10, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->rhythm(IZ)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  \u00b7  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v10}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->spec()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1312
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    iget-object v1, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->feel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1313
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->rhythm:Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

    if-eqz v0, :cond_133

    .line 1314
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->rhythm:Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

    iget v1, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-boolean v3, v3, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    const-wide/16 v4, 0x0

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v6}, Lcom/isaigu/gymapp/bodytech/DwRun;->inPhase()D

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v6}, Lcom/isaigu/gymapp/bodytech/DwRun;->phaseLeft()D

    move-result-wide v6

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v9, 0x1

    if-ne v8, v9, :cond_1e1

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-ltz v8, :cond_1e1

    const/4 v8, 0x1

    :goto_12e
    iget-boolean v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual/range {v0 .. v9}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->set(I[ZZDDZZ)V

    .line 1317
    :cond_133
    iget-boolean v0, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->cue:Z

    if-eqz v0, :cond_1fb

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1fb

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-ltz v0, :cond_1fb

    .line 1318
    iget v0, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/DwRun;->inPhase()D

    move-result-wide v2

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    invoke-static {v0, v2, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwModel;->squeeze(IDZ)Z

    move-result v1

    .line 1319
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v1, :cond_1e4

    const-string v0, "\u0421\u0422\u0415\u0413\u041d\u0418  "

    :goto_15f
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v4}, Lcom/isaigu/gymapp/bodytech/DwRun;->inPhase()D

    move-result-wide v4

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-boolean v6, v6, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    invoke-static {v3, v4, v5, v6}, Lcom/isaigu/gymapp/bodytech/DwModel;->cueLeft(IDZ)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1320
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    if-eqz v1, :cond_1e8

    iget v0, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    :goto_184
    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v0, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1321
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    if-eqz v1, :cond_1f6

    const/4 v0, -0x1

    :goto_199
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1322
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1326
    :goto_1a2
    const/4 v0, 0x0

    move v3, v0

    :goto_1a4
    const/4 v0, 0x3

    if-ge v3, v0, :cond_40a

    .line 1327
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v0, v0, v3

    if-eqz v0, :cond_1b5

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, v3

    if-nez v0, :cond_203

    .line 1326
    :cond_1b5
    :goto_1b5
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1a4

    .line 1307
    :cond_1b9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u043e\u0441\u0442\u0430\u0432\u0430\u0442 \u043e\u0442 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->clock(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_78

    .line 1308
    :cond_1d2
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    goto/16 :goto_88

    .line 1309
    :cond_1d8
    iget-object v0, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->name:Ljava/lang/String;

    goto/16 :goto_95

    .line 1310
    :cond_1dc
    const v0, 0x3eb33333    # 0.35f

    goto/16 :goto_a8

    .line 1314
    :cond_1e1
    const/4 v8, 0x0

    goto/16 :goto_12e

    .line 1319
    :cond_1e4
    const-string v0, "\u041e\u0422\u041f\u0423\u0421\u041d\u0418  "

    goto/16 :goto_15f

    .line 1320
    :cond_1e8
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_1f2

    const v0, 0x33ffffff

    goto :goto_184

    :cond_1f2
    const v0, 0x330b2348

    goto :goto_184

    .line 1321
    :cond_1f6
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_199

    .line 1324
    :cond_1fb
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1a2

    .line 1328
    :cond_203
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v4, v0, v3

    .line 1329
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v0, v0, v3

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCol()I

    move-result v1

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->color:I

    .line 1330
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v0, v0, v3

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v1, v1, v3

    int-to-float v1, v1

    const/high16 v2, 0x42700000    # 60.0f

    div-float/2addr v1, v2

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->level:F

    .line 1331
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v1, v0, v3

    if-eqz v4, :cond_37b

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v0, v0, v3

    :goto_22f
    iput v0, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->live:F

    .line 1332
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v0, v0, v3

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->invalidate()V

    .line 1333
    invoke-static {v3}, Lcom/isaigu/gymapp/bodytech/DwRun;->hasChannel(I)Z

    move-result v0

    if-eqz v0, :cond_37e

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, v3

    if-eqz v0, :cond_37e

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_37e

    const/4 v0, 0x1

    move v1, v0

    .line 1334
    :goto_24e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownOn:[I

    aget v2, v0, v3

    if-eqz v4, :cond_382

    const/4 v0, 0x1

    :goto_255
    if-eq v2, v0, :cond_2a0

    .line 1336
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownOn:[I

    if-eqz v4, :cond_385

    const/4 v0, 0x1

    :goto_25c
    aput v0, v2, v3

    .line 1337
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneBtns:[Landroid/view/View;

    aget-object v2, v0, v3

    if-eqz v4, :cond_388

    const/4 v0, 0x0

    :goto_265
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1338
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v2, v0, v3

    if-eqz v4, :cond_38c

    const/4 v0, 0x0

    :goto_26f
    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->setVisibility(I)V

    .line 1339
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v0, v0, v3

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 1340
    const/4 v2, -0x2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 1341
    const/4 v2, 0x0

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1342
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v2, v2, v3

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1343
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    aget-object v2, v0, v3

    if-eqz v4, :cond_390

    invoke-static {v3}, Lcom/isaigu/gymapp/bodytech/DwRun;->channels(I)Ljava/lang/String;

    move-result-object v0

    :goto_293
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1345
    if-eqz v4, :cond_3a6

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v0, v0, v3

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1348
    :cond_2a0
    :goto_2a0
    if-eqz v4, :cond_2f2

    .line 1350
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v0, v0, v3

    const v2, 0x3ca3d70a    # 0.02f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_3b8

    const/4 v0, 0x1

    .line 1351
    :goto_2b0
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    aget-object v5, v2, v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_3bb

    const-string v2, "\u25cf  \u0440\u0430\u0431\u043e\u0442\u0438 \u0441\u0435\u0433\u0430"

    :goto_2bd
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "  \u00b7  "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v3}, Lcom/isaigu/gymapp/bodytech/DwRun;->channels(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1352
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    aget-object v2, v2, v3

    if-eqz v0, :cond_3c4

    iget v5, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_3bf

    const v0, 0x3e4ccccd    # 0.2f

    :goto_2eb
    invoke-static {v5, v6, v0}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v0

    :goto_2ef
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1354
    :cond_2f2
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v2, v0, v3

    if-eqz v4, :cond_3ca

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v5, v5, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v5, v5, v3

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "%"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_311
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1355
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v2, v0, v3

    if-eqz v4, :cond_3d4

    const/high16 v0, 0x41f00000    # 30.0f

    :goto_31c
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1356
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v2, v0, v3

    if-eqz v4, :cond_3d8

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    :goto_329
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1357
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v2, v0, v3

    if-eqz v4, :cond_3e4

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_334
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1358
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v1, v0, v3

    if-eqz v4, :cond_3ef

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v0, v0, v3

    const v2, 0x3d4ccccd    # 0.05f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_3ef

    .line 1359
    iget v0, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    const/high16 v2, 0x41a00000    # 20.0f

    const/high16 v4, 0x42400000    # 48.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v5, v5, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v5, v5, v3

    mul-float/2addr v4, v5

    add-float/2addr v2, v4

    float-to-int v2, v2

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v0

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget v4, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    const/16 v5, 0x99

    .line 1360
    invoke-static {v4, v5}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    .line 1359
    invoke-static {v0, v2, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 1358
    :goto_376
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_1b5

    .line 1331
    :cond_37b
    const/4 v0, 0x0

    goto/16 :goto_22f

    .line 1333
    :cond_37e
    const/4 v0, 0x0

    move v1, v0

    goto/16 :goto_24e

    .line 1334
    :cond_382
    const/4 v0, 0x0

    goto/16 :goto_255

    .line 1336
    :cond_385
    const/4 v0, 0x0

    goto/16 :goto_25c

    .line 1337
    :cond_388
    const/16 v0, 0x8

    goto/16 :goto_265

    .line 1338
    :cond_38c
    const/16 v0, 0x8

    goto/16 :goto_26f

    .line 1343
    :cond_390
    if-eqz v1, :cond_396

    const-string v0, "\u0438\u0437\u043a\u043b\u044e\u0447\u0435\u043d\u0430 \u00b7 \u0434\u043e\u043a\u043e\u0441\u043d\u0438, \u0437\u0430 \u0434\u0430 \u044f \u0432\u043a\u043b\u044e\u0447\u0438\u0448"

    goto/16 :goto_293

    .line 1344
    :cond_396
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, v3

    if-eqz v0, :cond_3a2

    const-string v0, "\u043d\u044f\u043c\u0430 \u043a\u0430\u043d\u0430\u043b"

    goto/16 :goto_293

    :cond_3a2
    const-string v0, "\u043d\u0435 \u0435 \u0432 \u0442\u0430\u0437\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430"

    goto/16 :goto_293

    .line 1346
    :cond_3a6
    if-eqz v1, :cond_2a0

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v0, v0, v3

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v5, 0xa

    invoke-direct {v2, p0, v5, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto/16 :goto_2a0

    .line 1350
    :cond_3b8
    const/4 v0, 0x0

    goto/16 :goto_2b0

    .line 1351
    :cond_3bb
    const-string v2, "\u043f\u043e\u0447\u0438\u0432\u0430"

    goto/16 :goto_2bd

    .line 1352
    :cond_3bf
    const v0, 0x3ecccccd    # 0.4f

    goto/16 :goto_2eb

    :cond_3c4
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    goto/16 :goto_2ef

    .line 1354
    :cond_3ca
    if-eqz v1, :cond_3d0

    const-string v0, "+"

    goto/16 :goto_311

    :cond_3d0
    const-string v0, ""

    goto/16 :goto_311

    .line 1355
    :cond_3d4
    const/high16 v0, 0x41b00000    # 22.0f

    goto/16 :goto_31c

    .line 1356
    :cond_3d8
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/16 v5, 0x99

    invoke-static {v0, v5}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v0

    goto/16 :goto_329

    .line 1357
    :cond_3e4
    if-eqz v1, :cond_3ea

    const/high16 v0, 0x3f400000    # 0.75f

    goto/16 :goto_334

    :cond_3ea
    const v0, 0x3ecccccd    # 0.4f

    goto/16 :goto_334

    .line 1361
    :cond_3ef
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-static {v0, v2, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto/16 :goto_376

    .line 1363
    :cond_40a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-wide v2, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iput-wide v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->elapsed:D

    .line 1364
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 1365
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->invalidate()V

    .line 1366
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_48d

    const/4 v0, 0x1

    .line 1367
    :goto_427
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_44b

    .line 1368
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_48f

    const-string v1, "\u25b6  \u041f\u0440\u043e\u0434\u044a\u043b\u0436\u0438"

    :goto_431
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1369
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_492

    const/4 v1, 0x1

    :goto_439
    invoke-virtual {p0, v2, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->style(Landroid/widget/TextView;I)V

    .line 1370
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    if-eqz v0, :cond_494

    const/16 v0, 0xd

    :goto_444
    const/4 v3, 0x0

    invoke-direct {v2, p0, v0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1372
    :cond_44b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_46f

    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_46f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-lez v0, :cond_46f

    .line 1373
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    .line 1374
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    const-string v1, "\u25a0  \u041a\u0440\u0430\u0439"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1376
    :cond_46f
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    .line 1377
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    if-eqz v0, :cond_497

    .line 1378
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1379
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_9

    .line 1366
    :cond_48d
    const/4 v0, 0x0

    goto :goto_427

    .line 1368
    :cond_48f
    const-string v1, "\u275a\u275a  \u041f\u0430\u0443\u0437\u0430"

    goto :goto_431

    .line 1369
    :cond_492
    const/4 v1, 0x4

    goto :goto_439

    .line 1370
    :cond_494
    const/16 v0, 0xc

    goto :goto_444

    .line 1381
    :cond_497
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v0

    .line 1382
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

    if-lez v3, :cond_532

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

    :goto_4e1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1383
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-ltz v0, :cond_535

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    add-int/lit8 v0, v0, 0x1

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwRun;->n:I

    if-ge v0, v3, :cond_535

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

    :goto_51c
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1382
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1384
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_9

    .line 1382
    :cond_532
    const-string v0, ""

    goto :goto_4e1

    .line 1383
    :cond_535
    const-string v0, ""

    goto :goto_51c
.end method

.method updateSuit()V
    .registers 5

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 319
    new-array v2, v0, [I

    .line 320
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/bodytech/BtBridge;->connectedMac(Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    .line 321
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-eqz v3, :cond_1b

    aget v2, v2, v1

    if-ne v2, v0, :cond_1b

    :goto_14
    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->training:Z

    .line 322
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    if-nez v0, :cond_1d

    .line 334
    :goto_1a
    return-void

    :cond_1b
    move v0, v1

    .line 321
    goto :goto_14

    .line 323
    :cond_1d
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-nez v0, :cond_32

    .line 324
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    const-string v1, "\u25cb  \u041d\u044f\u043c\u0430 \u043a\u043e\u0441\u0442\u044e\u043c"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 325
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1a

    .line 326
    :cond_32
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->training:Z

    if-eqz v0, :cond_47

    .line 327
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    const-string v1, "\u25cf  \u041d\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 328
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1a

    .line 330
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

    .line 331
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

    .line 332
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1a

    .line 330
    :cond_80
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    goto :goto_5e
.end method

.method zoneCol()I
    .registers 3

    .prologue
    .line 899
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneColor(ZF)I

    move-result v0

    return v0
.end method

.method zoneControl(I)Landroid/view/View;
    .registers 14

    .prologue
    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v10, 0x1

    const/4 v9, -0x1

    const/high16 v8, 0x42500000    # 52.0f

    const/4 v7, 0x0

    .line 1188
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1189
    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1190
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {p0, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-static {v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1191
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aput-object v0, v1, p1

    .line 1192
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1193
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1194
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1195
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    sget-object v4, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v4, v4, p1

    const/high16 v5, 0x41880000    # 17.0f

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v3, v4, v5, v6, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 1196
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1197
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwRun;->channels(I)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41300000    # 11.0f

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    invoke-static {v3, v4, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 1198
    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v3, v7, v4, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1199
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1200
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    aput-object v3, v4, p1

    .line 1201
    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v4, 0xa

    invoke-direct {v3, p0, v4, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1202
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownOn:[I

    aput v9, v3, p1

    .line 1203
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v7, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1205
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1206
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1207
    const-string v3, "\u2212"

    invoke-virtual {p0, v3, p1, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->stepBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1208
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v6, 0x41e00000    # 28.0f

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v4, v5, v6, v7, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    aput-object v4, v3, p1

    .line 1209
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v3, v3, p1

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1210
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v3, v3, p1

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42a80000    # 84.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1211
    const-string v3, "+"

    invoke-virtual {p0, v3, p1, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->stepBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1212
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1213
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneBtns:[Landroid/view/View;

    aput-object v2, v3, p1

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

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v1, v9, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1217
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1218
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v2, v2, p1

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1219
    return-object v0
.end method

.method zoneLock(I)Ljava/lang/String;
    .registers 6

    .prologue
    .line 888
    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwRun;->hasChannel(I)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "\u043d\u044f\u043c\u0430 \u043a\u0430\u043d\u0430\u043b \u2014 \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u041a\u043e\u0441\u0442\u044e\u043c bodytech"

    .line 894
    :goto_8
    return-object v0

    .line 889
    :cond_9
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_14

    const-string v0, "\u043d\u0435 \u0435 \u0437\u0430 \u0442\u0430\u0437\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430"

    goto :goto_8

    .line 890
    :cond_14
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->postpartum:Z

    if-eqz v0, :cond_37

    if-nez p1, :cond_37

    .line 891
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppWeeks(J)I

    move-result v0

    .line 892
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

    .line 894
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

    .line 903
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v4

    .line 904
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_b2

    if-nez v4, :cond_b2

    move v0, v1

    .line 905
    :goto_17
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 906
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

    .line 907
    const/16 v3, 0x12

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCol()I

    move-result v6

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

    .line 908
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 909
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v8, v3, p1

    if-eqz v4, :cond_b5

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    :goto_60
    invoke-static {v7, v8, v11, v3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 910
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v2, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 911
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    if-eqz v4, :cond_ba

    const-string v3, "\u2298"

    :goto_75
    if-eqz v0, :cond_c2

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCol()I

    move-result v0

    :goto_7b
    invoke-static {v7, v3, v11, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 912
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 913
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 915
    if-eqz v4, :cond_c7

    move-object v0, v4

    .line 921
    :goto_88
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v1, v0, v10, v3, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 922
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 923
    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 924
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 925
    if-nez v4, :cond_ff

    .line 926
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v1, 0xa

    invoke-direct {v0, p0, v1, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 927
    invoke-static {v5}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 931
    :goto_b1
    return-object v5

    :cond_b2
    move v0, v2

    .line 904
    goto/16 :goto_17

    .line 909
    :cond_b5
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_60

    .line 911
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

    .line 918
    :cond_c7
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->lastLevel(I)I

    move-result v0

    .line 919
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

    .line 929
    :cond_ff
    const v0, 0x3f19999a    # 0.6f

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    goto :goto_b1
.end method

.method zonesLine()Ljava/lang/String;
    .registers 4

    .prologue
    .line 881
    const-string v0, ""

    .line 882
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

    .line 883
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
