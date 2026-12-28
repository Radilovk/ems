.class public final Lcom/isaigu/gymapp/bodytech/DwScreen;
.super Ljava/lang/Object;
.source "DwScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Refresh;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$LogoHold;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Click;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$ByName;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Live;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Step;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Done;,
        Lcom/isaigu/gymapp/bodytech/DwScreen$Reshow;
    }
.end annotation


# static fields
.field static final A_AGAIN:I = 0x16

.field static final A_CLIENT:I = 0x4

.field static final A_CLIENTS:I = 0x1a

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

.field static final SHOWN_CLIENTS:I = 0x5

.field static final TICK_MS:J = 0x1f4L

.field static final ZONES:I = 0x2

.field private static current:Lcom/isaigu/gymapp/bodytech/DwScreen;


# instance fields
.field a:Landroid/app/Activity;

.field age:I

.field body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

.field chosen:Z

.field clientChip:Landroid/widget/TextView;

.field clientList:Landroid/widget/LinearLayout;

.field clientSheet:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

.field closed:Z

.field compactZ:Z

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

.field final suitWatch:Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;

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
    .registers 7

    .prologue
    const/4 v4, -0x1

    const/4 v3, 0x1

    const/4 v2, 0x5

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    .line 104
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    .line 108
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    .line 112
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    .line 113
    iput-boolean v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    .line 115
    iput v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->age:I

    .line 117
    iput-boolean v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->guestFemale:Z

    .line 120
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    .line 145
    new-array v0, v2, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    .line 146
    new-array v0, v2, [Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    .line 147
    new-array v0, v2, [Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    .line 148
    new-array v0, v2, [Landroid/view/View;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneBtns:[Landroid/view/View;

    .line 149
    new-array v0, v2, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    .line 150
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownOn:[I

    .line 153
    iput v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownState:I

    .line 154
    const/4 v0, -0x2

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownCur:I

    .line 276
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitWatch:Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;

    .line 158
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    .line 159
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->init(Landroid/content/Context;)V

    .line 160
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;-><init>(Z)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    .line 161
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-direct {v0, p1}, Lcom/isaigu/gymapp/bodytech/DwStore;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    .line 162
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Refresh;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Refresh;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwRun;-><init>(Lcom/isaigu/gymapp/bodytech/DwStore;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    .line 163
    return-void
.end method

.method static ageOf(Lcom/isaigu/gymapp/bean/TrainUser;)I
    .registers 7

    .prologue
    const/4 v1, -0x1

    .line 736
    if-eqz p0, :cond_13

    :try_start_3
    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->birtyday:Ljava/util/Date;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->birtyday:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_14

    .line 743
    :cond_13
    :goto_13
    return v1

    .line 737
    :cond_14
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    .line 738
    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->birtyday:Ljava/util/Date;

    invoke-virtual {v2, v0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 739
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    sub-int/2addr v0, v4

    .line 740
    const/4 v4, 0x6

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    const/4 v4, 0x6

    invoke-virtual {v2, v4}, Ljava/util/Calendar;->get(I)I
    :try_end_35
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_35} :catch_44

    move-result v2

    if-ge v3, v2, :cond_3a

    add-int/lit8 v0, v0, -0x1

    .line 741
    :cond_3a
    if-ltz v0, :cond_42

    const/16 v2, 0x78

    if-ge v0, v2, :cond_42

    :goto_40
    move v1, v0

    goto :goto_13

    :cond_42
    move v0, v1

    goto :goto_40

    .line 742
    :catch_44
    move-exception v0

    goto :goto_13
.end method

.method static allUsers()Ljava/util/List;
    .registers 8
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
    .line 717
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 719
    :try_start_5
    invoke-static {}, Lcom/isaigu/gymapp/mgr/DataMgr;->getInstance()Lcom/isaigu/gymapp/mgr/DataMgr;

    move-result-object v0

    .line 720
    if-eqz v0, :cond_14

    iget-object v1, v0, Lcom/isaigu/gymapp/mgr/DataMgr;->trainUsers:Ljava/util/List;

    if-eqz v1, :cond_14

    iget-object v0, v0, Lcom/isaigu/gymapp/mgr/DataMgr;->trainUsers:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 722
    :cond_14
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBridge;->app()Landroid/content/Context;

    move-result-object v0

    .line 723
    if-eqz v0, :cond_45

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->only(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_45

    .line 724
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_27
    if-ltz v1, :cond_45

    .line 725
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3d

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v4, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-gez v0, :cond_40

    :cond_3d
    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_40} :catch_44

    .line 724
    :cond_40
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_27

    .line 728
    :catch_44
    move-exception v0

    .line 730
    :cond_45
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$ByName;

    invoke-direct {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen$ByName;-><init>()V

    invoke-static {v2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 731
    return-object v2
.end method

.method static bucket(I)I
    .registers 2

    .prologue
    .line 1147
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
    .line 1575
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v1, v0

    .line 1576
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
    .line 1964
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

    .line 917
    move v0, v1

    :goto_2
    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    array-length v2, v2

    if-ge v0, v2, :cond_11

    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    aget-object v2, v2, v0

    if-ne v2, p0, :cond_e

    .line 918
    :goto_d
    return v0

    .line 917
    :cond_e
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_11
    move v0, v1

    .line 918
    goto :goto_d
.end method

.method static motion(Lcom/isaigu/gymapp/bodytech/DwModel$Kind;)I
    .registers 4

    .prologue
    const/4 v0, 0x3

    .line 2144
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_8

    const/4 v0, 0x2

    .line 2147
    :cond_7
    :goto_7
    return v0

    .line 2145
    :cond_8
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    const/16 v2, 0x8

    if-eq v1, v2, :cond_7

    .line 2146
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    if-eq v1, v0, :cond_17

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_19

    :cond_17
    const/4 v0, 0x0

    goto :goto_7

    .line 2147
    :cond_19
    const/4 v0, 0x1

    goto :goto_7
.end method

.method static name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 710
    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->name:Ljava/lang/String;

    .line 711
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_10

    :cond_e
    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->nickName:Ljava/lang/String;

    .line 712
    :cond_10
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1e

    :cond_1c
    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->username:Ljava/lang/String;

    .line 713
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
    .registers 4

    .prologue
    .line 68
    :try_start_0
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 69
    if-eqz v0, :cond_c

    iget-boolean v1, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->closed:Z

    if-nez v1, :cond_c

    .line 70
    invoke-virtual {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->reshow(Landroid/app/Activity;)V

    .line 86
    :cond_b
    :goto_b
    return-void

    .line 73
    :cond_c
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/BtSettings;->load(Landroid/content/Context;)V

    .line 74
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;-><init>(Landroid/app/Activity;)V

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 75
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->show()V

    .line 76
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->only(Landroid/content/Context;)Z
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1e} :catch_3a

    move-result v0

    if-eqz v0, :cond_b

    .line 79
    :try_start_21
    const-string v0, "com.isaigu.gymapp.widget.XemsClientSync"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "poke"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_37
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_37} :catch_38

    goto :goto_b

    .line 80
    :catch_38
    move-exception v0

    goto :goto_b

    .line 83
    :catch_3a
    move-exception v0

    .line 84
    const-string v1, "DwScreen.open"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_b
.end method

.method public static running()Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 95
    sget-object v1, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 96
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
    .line 937
    const/4 v0, 0x6

    if-ne p0, v0, :cond_6

    const-string v0, "\u0417\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0435"

    .line 939
    :goto_5
    return-object v0

    .line 938
    :cond_6
    const/4 v0, 0x7

    if-ne p0, v0, :cond_c

    const-string v0, "\u0411\u044a\u0440\u0437\u0438"

    goto :goto_5

    .line 939
    :cond_c
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/DwModel;->kind(I)Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->name:Ljava/lang/String;

    goto :goto_5
.end method

.method static weeks(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 1151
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

    .line 1152
    :goto_1a
    return-object v0

    .line 1151
    :cond_1b
    const-string v0, " \u0441\u0435\u0434\u043c\u0438\u0446\u0438"

    goto :goto_12

    .line 1152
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

    .line 1950
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_e

    const-string v0, "\u0441\u0435\u0433\u0430"

    .line 1960
    :goto_d
    return-object v0

    .line 1951
    :cond_e
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1952
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 1953
    invoke-virtual {v1, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1954
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 1955
    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v4

    sub-int/2addr v3, v4

    .line 1956
    invoke-virtual {v1, v5}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v0

    sub-int v0, v4, v0

    mul-int/lit16 v0, v0, 0x16d

    add-int/2addr v0, v3

    .line 1957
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

    .line 1958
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

    .line 1959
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

    .line 1960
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
    const/4 v2, 0x0

    const/4 v4, 0x2

    const-wide/16 v6, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1665
    invoke-static {p3}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 1666
    packed-switch p1, :pswitch_data_190

    .line 1783
    :cond_c
    :goto_c
    :pswitch_c
    return-void

    .line 1668
    :pswitch_d
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->closeTapped()V

    goto :goto_c

    .line 1671
    :pswitch_11
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->info()V

    goto :goto_c

    .line 1674
    :pswitch_15
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_c

    .line 1675
    if-ne p2, v4, :cond_24

    .line 1676
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    goto :goto_c

    .line 1679
    :cond_24
    invoke-virtual {p0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_c

    .line 1682
    :pswitch_28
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

    .line 1685
    :pswitch_3e
    if-nez p2, :cond_46

    :goto_40
    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->guestFemale:Z

    .line 1686
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pickClient(Lcom/isaigu/gymapp/bean/TrainUser;)V

    goto :goto_c

    :cond_46
    move v0, v1

    .line 1685
    goto :goto_40

    .line 1689
    :pswitch_48
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->letters()Ljava/util/List;

    move-result-object v0

    .line 1690
    if-eqz p2, :cond_56

    add-int/lit8 v1, p2, -0x1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v1, v3, :cond_5d

    :cond_56
    move-object v0, v2

    :goto_57
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->letter:Ljava/lang/String;

    .line 1691
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->fillClients()V

    goto :goto_c

    .line 1690
    :cond_5d
    add-int/lit8 v1, p2, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_57

    .line 1695
    :pswitch_66
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientsSheet()V

    goto :goto_c

    .line 1698
    :pswitch_6a
    sget-object v1, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    aget-object v1, v1, p2

    iput-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 1699
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_c

    .line 1702
    :pswitch_74
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    aget-object v0, v0, p2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->programInfo(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V

    goto :goto_c

    .line 1705
    :pswitch_7c
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    goto :goto_c

    .line 1708
    :pswitch_88
    invoke-virtual {p0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toggleZone(I)V

    goto :goto_c

    .line 1711
    :pswitch_8c
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->startRun()V

    goto/16 :goto_c

    .line 1714
    :pswitch_91
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->pause()V

    .line 1715
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto/16 :goto_c

    .line 1718
    :pswitch_9b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 1719
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    .line 1720
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->start()V

    .line 1721
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto/16 :goto_c

    .line 1724
    :pswitch_ae
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->skip()V

    .line 1725
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto/16 :goto_c

    .line 1728
    :pswitch_b8
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    cmp-long v0, v0, v6

    if-nez v0, :cond_e1

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-wide v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v2

    const-wide v4, 0x3fe3333340000000L    # 0.6000000238418579

    mul-double/2addr v2, v4

    cmpg-double v0, v0, v2

    if-gez v0, :cond_e1

    .line 1729
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    .line 1730
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    const-string v1, "\u25a0  \u0421\u0438\u0433\u0443\u0440\u043d\u043e? \u0421\u043f\u0440\u0438"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_c

    .line 1733
    :cond_e1
    iput-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    .line 1734
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->stop()V

    .line 1735
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1738
    :pswitch_ee
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraSheet()V

    goto/16 :goto_c

    .line 1741
    :pswitch_f3
    if-ne p2, v0, :cond_fc

    :goto_f5
    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    .line 1742
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    :cond_fc
    move v0, v1

    .line 1741
    goto :goto_f5

    .line 1745
    :pswitch_fe
    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    .line 1746
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v0, v6

    if-lez v0, :cond_10d

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->setContraOk(J)V

    .line 1747
    :cond_10d
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1750
    :pswitch_112
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v1, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppCsection(J)Z

    move-result v1

    invoke-virtual {v0, v2, v3, p2, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->setBirth(JIZ)V

    .line 1751
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    goto/16 :goto_c

    .line 1754
    :pswitch_126
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    if-ne p2, v0, :cond_14a

    move v2, v0

    :goto_12d
    invoke-virtual {v3, v4, v5, v2}, Lcom/isaigu/gymapp/bodytech/DwStore;->setCsection(JZ)V

    .line 1755
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v2, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppWeeks(J)I

    move-result v2

    if-gez v2, :cond_145

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const/16 v3, 0x9

    if-ne p2, v0, :cond_14c

    :goto_142
    invoke-virtual {v2, v4, v5, v3, v0}, Lcom/isaigu/gymapp/bodytech/DwStore;->setBirth(JIZ)V

    .line 1756
    :cond_145
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    goto/16 :goto_c

    :cond_14a
    move v2, v1

    .line 1754
    goto :goto_12d

    :cond_14c
    move v0, v1

    .line 1755
    goto :goto_142

    .line 1759
    :pswitch_14e
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hide()V

    .line 1761
    :try_start_151
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->goTraining()V
    :try_end_154
    .catch Ljava/lang/Throwable; {:try_start_151 .. :try_end_154} :catch_15f

    .line 1765
    :goto_154
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->kiosk()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->watchSuit()V

    goto/16 :goto_c

    .line 1762
    :catch_15f
    move-exception v0

    .line 1763
    const-string v1, "DwScreen.training"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_154

    .line 1768
    :pswitch_166
    invoke-virtual {p0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->feel(I)V

    goto/16 :goto_c

    .line 1771
    :pswitch_16b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v3, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwRun;->load(Lcom/isaigu/gymapp/bodytech/DwModel$Program;J)V

    .line 1772
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->whoName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->who:Ljava/lang/String;

    .line 1773
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 1774
    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    .line 1775
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 1776
    iput-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    .line 1777
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    .line 1778
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1666
    nop

    :pswitch_data_190
    .packed-switch 0x1
        :pswitch_d
        :pswitch_11
        :pswitch_15
        :pswitch_28
        :pswitch_3e
        :pswitch_48
        :pswitch_6a
        :pswitch_74
        :pswitch_7c
        :pswitch_88
        :pswitch_8c
        :pswitch_91
        :pswitch_9b
        :pswitch_ae
        :pswitch_b8
        :pswitch_ee
        :pswitch_f3
        :pswitch_112
        :pswitch_126
        :pswitch_c
        :pswitch_14e
        :pswitch_16b
        :pswitch_fe
        :pswitch_c
        :pswitch_166
        :pswitch_66
    .end packed-switch
.end method

.method addButton(Landroid/widget/TextView;)V
    .registers 5

    .prologue
    .line 497
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x42600000    # 56.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 498
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 499
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 500
    return-void
.end method

.method adjust(II)V
    .registers 5

    .prologue
    .line 1464
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_f

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_f

    .line 1468
    :goto_e
    return-void

    .line 1465
    :cond_f
    if-gez p1, :cond_1a

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0, p2}, Lcom/isaigu/gymapp/bodytech/DwRun;->adjustAll(I)V

    .line 1467
    :goto_16
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto :goto_e

    .line 1466
    :cond_1a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwRun;->adjust(II)V

    goto :goto_16
.end method

.method blocker()Ljava/lang/String;
    .registers 5

    .prologue
    .line 1188
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-nez v0, :cond_7

    const-string v0, "\u0418\u0437\u0431\u0435\u0440\u0438 \u0446\u0435\u043b"

    .line 1197
    :cond_6
    :goto_6
    return-object v0

    .line 1189
    :cond_7
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    if-eqz v0, :cond_e

    const-string v0, "\u0418\u043c\u0430 \u043f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u0435 \u2014 \u0434\u043d\u0435\u0441 \u043d\u0435 \u043f\u0443\u0441\u043a\u0430\u043c\u0435 Deep Wave"

    goto :goto_6

    .line 1190
    :cond_e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->postpartum:Z

    if-eqz v0, :cond_2a

    .line 1191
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

    .line 1192
    if-nez v0, :cond_6

    .line 1194
    :cond_2a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneCount()I

    move-result v0

    if-nez v0, :cond_35

    const-string v0, "\u0418\u0437\u0431\u0435\u0440\u0438 \u043f\u043e\u043d\u0435 \u0435\u0434\u043d\u0430 \u0437\u043e\u043d\u0430"

    goto :goto_6

    .line 1195
    :cond_35
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-nez v0, :cond_3c

    const-string v0, "\u041a\u043e\u0441\u0442\u044e\u043c\u044a\u0442 bodytech \u043d\u0435 \u0435 \u0441\u0432\u044a\u0440\u0437\u0430\u043d \u2014 \u0441\u0432\u044a\u0440\u0436\u0438 \u0433\u043e \u043e\u0442 \u0435\u043a\u0440\u0430\u043d\u0430 \u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430"

    goto :goto_6

    .line 1196
    :cond_3c
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->training:Z

    if-eqz v0, :cond_43

    const-string v0, "\u041d\u0430 \u043a\u043e\u0441\u0442\u044e\u043c\u0430 \u0432\u044a\u0440\u0432\u0438 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430 \u2014 \u0441\u043f\u0440\u0438 \u044f, \u0437\u0430 \u0434\u0430 \u043f\u0443\u0441\u043d\u0435\u0448 Deep Wave"

    goto :goto_6

    .line 1197
    :cond_43
    const/4 v0, 0x0

    goto :goto_6
.end method

.method buildDone()Landroid/view/View;
    .registers 11

    .prologue
    .line 1582
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1583
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 1584
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 1585
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Done;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Done;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V

    .line 1586
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x1

    const v5, 0x3f666666    # 0.9f

    invoke-direct {v1, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1587
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1588
    const/16 v0, 0x10

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1589
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-boolean v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    .line 1590
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    if-eqz v1, :cond_17f

    const-string v0, "\u2713"

    :goto_46
    const/high16 v5, 0x42300000    # 44.0f

    const/4 v6, -0x1

    const/4 v7, 0x1

    invoke-static {v4, v0, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 1591
    const/16 v0, 0x11

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1592
    if-eqz v1, :cond_183

    const v0, -0xff5111

    const v5, -0x29e074

    invoke-virtual {p0, v0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->gradientOval(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    :goto_5f
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1593
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42b80000    # 92.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/high16 v6, 0x42b80000    # 92.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-direct {v0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1594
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

    .line 1595
    const/4 v4, 0x0

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1596
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1597
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v6, v6, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v4, v5, v6}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v4

    .line 1598
    if-eqz v1, :cond_1c7

    .line 1600
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 1599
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

    .line 1602
    :goto_c9
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v6, 0x41880000    # 17.0f

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    const/4 v8, 0x0

    invoke-static {v5, v0, v6, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1603
    const/4 v5, 0x0

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    const/4 v7, 0x0

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    invoke-virtual {v0, v5, v6, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1604
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1605
    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-lez v0, :cond_137

    if-eqz v1, :cond_137

    .line 1606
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

    .line 1607
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->readyAt(J)J

    move-result-wide v0

    .line 1608
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-lt v4, v6, :cond_1e9

    .line 1609
    const-string v0, "\u041a\u0443\u0440\u0441\u044a\u0442 \u0435 \u0437\u0430\u0432\u044a\u0440\u0448\u0435\u043d \ud83c\udf89  \u041f\u043e\u0434\u0434\u0440\u044a\u0436\u043a\u0430: \u0435\u0434\u043d\u0430 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430 \u043d\u0430 1\u20132 \u0441\u0435\u0434\u043c\u0438\u0446\u0438 \u043f\u0430\u0437\u0438 \u043f\u043e\u0441\u0442\u0438\u0433\u043d\u0430\u0442\u043e\u0442\u043e."

    .line 1610
    :goto_11d
    const/high16 v1, 0x41700000    # 15.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v6, 0x0

    .line 1608
    invoke-static {v5, v0, v1, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1611
    const/4 v1, 0x0

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1612
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1614
    :cond_137
    const-string v0, ""

    .line 1615
    const/4 v1, 0x0

    :goto_13a
    const/4 v4, 0x5

    if-ge v1, v4, :cond_214

    .line 1616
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

    .line 1615
    :cond_17c
    add-int/lit8 v1, v1, 0x1

    goto :goto_13a

    .line 1590
    :cond_17f
    const-string v0, "\u25a0"

    goto/16 :goto_46

    .line 1592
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

    .line 1594
    :cond_196
    const-string v0, "\u0421\u043f\u0440\u044f\u043d\u043e"

    goto/16 :goto_7c

    .line 1599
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

    .line 1601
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

    .line 1610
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

    .line 1616
    :cond_210
    const-string v0, ""

    goto/16 :goto_156

    .line 1618
    :cond_214
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_249

    .line 1619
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

    .line 1620
    const/4 v1, 0x0

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1621
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1623
    :cond_249
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "\u0427\u0430\u0448\u0430 \u0432\u043e\u0434\u0430 \u0438 10\u201320 \u043c\u0438\u043d\u0443\u0442\u0438 \u043b\u0435\u043a\u043e \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u0435 \u0441\u043b\u0435\u0434 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430\u0442\u0430 \u0437\u0430\u0441\u0438\u043b\u0432\u0430\u0442 \u0434\u0440\u0435\u043d\u0430\u0436\u0430 \u0438 \u0435\u0444\u0435\u043a\u0442\u0430. \u041b\u0435\u043a\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u0443\u043c\u043e\u0440\u0430 \u0443\u0442\u0440\u0435 \u0435 \u043d\u043e\u0440\u043c\u0430\u043b\u043d\u0430."

    const/high16 v4, 0x41500000    # 13.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    const/4 v6, 0x0

    invoke-static {v0, v1, v4, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1625
    const/4 v1, 0x0

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1626
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1627
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v4, -0x1

    const v5, 0x3f8ccccd    # 1.1f

    invoke-direct {v0, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1628
    const/high16 v1, 0x42100000    # 36.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1629
    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1631
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1632
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->kiosk()Z

    move-result v0

    if-nez v0, :cond_29f

    .line 1633
    const-string v0, "\u0417\u0430\u0442\u0432\u043e\u0440\u0438"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1634
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct {v1, p0, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1635
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1637
    :cond_29f
    const-string v0, "\u0421\u043b\u0435\u0434\u0432\u0430\u0449 \u043a\u043b\u0438\u0435\u043d\u0442  \u203a"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1638
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v3, 0x16

    const/4 v4, 0x0

    invoke-direct {v1, p0, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1639
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1640
    return-object v2
.end method

.method buildGoal()Landroid/view/View;
    .registers 14

    .prologue
    .line 785
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 786
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 787
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v1, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 788
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual {v1, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 789
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v1, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V

    .line 790
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v2, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 791
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v1, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    .line 792
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {p0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->fillStrip(Lcom/isaigu/gymapp/bodytech/DwArt$Strip;Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V

    .line 793
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/high16 v4, 0x42200000    # 40.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 794
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 795
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 796
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v4, -0x1

    const v5, 0x3f51eb85    # 0.82f

    invoke-direct {v1, v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 798
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 799
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "\u0417\u0430 \u043a\u043e\u0433\u043e"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 800
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x42400000    # 48.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 801
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 802
    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 803
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientRow()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v4, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 804
    const-string v0, "\u041a\u0430\u043a\u0432\u0430 \u0435 \u0446\u0435\u043b\u0442\u0430?"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 805
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_125

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->result:Ljava/lang/String;

    :goto_b3
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 806
    const/4 v1, 0x0

    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/4 v5, 0x0

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-virtual {v0, v1, v2, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 807
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 808
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 809
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->age:I

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwModel;->forClient(ZI)Ljava/util/List;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 810
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 811
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    div-int/lit8 v7, v0, 0x2

    .line 812
    const/4 v0, 0x0

    move v2, v0

    :goto_eb
    if-ge v2, v7, :cond_168

    .line 813
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 814
    const/4 v0, 0x0

    move v1, v0

    :goto_f5
    const/4 v0, 0x2

    if-ge v1, v0, :cond_14e

    .line 815
    mul-int/lit8 v0, v2, 0x2

    add-int/2addr v0, v1

    .line 816
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, 0x0

    const/4 v11, -0x1

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 817
    if-lez v1, :cond_10e

    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 818
    :cond_10e
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-ge v0, v10, :cond_146

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->programCard(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)Landroid/view/View;

    move-result-object v0

    :goto_11e
    invoke-virtual {v8, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 814
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_f5

    .line 805
    :cond_125
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->age:I

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/bodytech/DwModel;->forClient(ZI)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0438, \u043f\u043e 20\u201325 \u043c\u0438\u043d\u0443\u0442\u0438, \u043a\u043b\u0438\u0435\u043d\u0442\u044a\u0442 \u043b\u0435\u0436\u0438 \u0438 \u0441\u0438 \u043f\u043e\u0447\u0438\u0432\u0430."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_b3

    .line 818
    :cond_146
    new-instance v0, Landroid/view/View;

    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v0, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    goto :goto_11e

    .line 820
    :cond_14e
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 821
    if-lez v2, :cond_161

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 822
    :cond_161
    invoke-virtual {v6, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 812
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_eb

    .line 824
    :cond_168
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 825
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/high16 v5, 0x3fa00000    # 1.25f

    invoke-direct {v0, v1, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 826
    const/high16 v1, 0x41e00000    # 28.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 827
    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 829
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    .line 830
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-nez v0, :cond_1bf

    .line 831
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-nez v0, :cond_1bc

    const-string v0, "\u0418\u0437\u0431\u0435\u0440\u0438 \u0437\u0430 \u043a\u043e\u0433\u043e \u0438 \u0446\u0435\u043b\u0442\u0430 \u2014 \u0444\u0438\u0433\u0443\u0440\u0430\u0442\u0430 \u043f\u043e\u043a\u0430\u0437\u0432\u0430 \u043a\u0430\u043a \u0440\u0430\u0431\u043e\u0442\u0438."

    :goto_197
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 847
    :goto_19a
    const-string v0, "\u0417\u043e\u043d\u0438 \u0438 \u0441\u0442\u0430\u0440\u0442  \u203a"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 848
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v2, 0x9

    const/4 v4, 0x0

    invoke-direct {v0, p0, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 849
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_2c4

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_2c4

    const/4 v0, 0x1

    :goto_1b5
    invoke-virtual {p0, v1, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->enable(Landroid/widget/TextView;Z)V

    .line 850
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 851
    return-object v3

    .line 832
    :cond_1bc
    const-string v0, "\u0418\u0437\u0431\u0435\u0440\u0438 \u0437\u0430 \u043a\u043e\u0433\u043e \u0435 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430\u0442\u0430."

    goto :goto_197

    .line 833
    :cond_1bf
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-nez v0, :cond_1cb

    .line 834
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    const-string v1, "\u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u0446\u0435\u043b \u2014 \u0444\u0438\u0433\u0443\u0440\u0430\u0442\u0430 \u043f\u043e\u043a\u0430\u0437\u0432\u0430 \u043a\u0430\u043a \u0440\u0430\u0431\u043e\u0442\u0438. \u24d8 \u043d\u0430 \u043a\u0430\u0440\u0442\u0430\u0442\u0430: \u0444\u0438\u0437\u0438\u043e\u043b\u043e\u0433\u0438\u044f\u0442\u0430."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_19a

    .line 836
    :cond_1cb
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v4, v5, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v0

    .line 837
    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-lez v1, :cond_275

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-lt v0, v1, :cond_251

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

    .line 839
    :goto_200
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v1, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->readyAt(J)J

    move-result-wide v4

    .line 840
    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v8, 0x0

    cmp-long v1, v6, v8

    if-lez v1, :cond_294

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    cmp-long v1, v4, v6

    if-lez v1, :cond_294

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->motor()Z

    move-result v1

    if-eqz v1, :cond_294

    .line 841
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

    .line 842
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_19a

    .line 838
    :cond_251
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

    goto :goto_200

    :cond_275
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

    goto/16 :goto_200

    .line 844
    :cond_294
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

    goto/16 :goto_19a

    .line 849
    :cond_2c4
    const/4 v0, 0x0

    goto/16 :goto_1b5
.end method

.method buildHeader()V
    .registers 11

    .prologue
    const/high16 v9, 0x41900000    # 18.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v7, 0x1

    const/high16 v6, 0x42300000    # 44.0f

    const/4 v5, 0x0

    .line 341
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 342
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->letters:I

    invoke-direct {v0, v1, v2, v5, v5}, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;-><init>(Landroid/content/Context;IZZ)V

    .line 343
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->kiosk()Z

    move-result v1

    if-eqz v1, :cond_26

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$LogoHold;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$LogoHold;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 344
    :cond_26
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

    .line 345
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 346
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 347
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 348
    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 349
    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 350
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 351
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    .line 352
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 353
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 355
    const-string v0, ""

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-virtual {p0, v0, v1, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    .line 356
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 357
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->chipLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 358
    const-string v0, ""

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-virtual {p0, v0, v1, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    .line 359
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->chipLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 360
    const-string v0, "i"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->round(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 361
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 362
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 363
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 364
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 365
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->kiosk()Z

    move-result v0

    if-nez v0, :cond_128

    .line 366
    const-string v0, "\u2715"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->round(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 367
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    invoke-direct {v1, p0, v7, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 368
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 369
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 370
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 372
    :cond_128
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateHeader()V

    .line 373
    return-void
.end method

.method buildRun()Landroid/view/View;
    .registers 16

    .prologue
    const/16 v14, 0x11

    const/4 v2, 0x1

    const/high16 v3, 0x41200000    # 10.0f

    const/4 v13, -0x1

    const/4 v1, 0x0

    .line 1243
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 1244
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 1245
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 1246
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-boolean v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual {v0, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 1247
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v4, Lcom/isaigu/gymapp/bodytech/DwScreen$Live;

    invoke-direct {v4, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Live;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V

    .line 1248
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v4, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;

    invoke-direct {v4, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setOnZone(Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;)V

    .line 1249
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1252
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1253
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1254
    new-instance v5, Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v5, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1255
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v8, v9}, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    .line 1256
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v8, v8, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iput-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->minutes:[I

    .line 1257
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwRun;->n:I

    new-array v8, v8, [I

    iput-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->colors:[I

    move v0, v1

    .line 1258
    :goto_73
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwRun;->n:I

    if-ge v0, v8, :cond_8e

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->colors:[I

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v9, v9, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v9, v9, v0

    invoke-virtual {v9}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v9

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    aput v9, v8, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_73

    .line 1259
    :cond_8e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1260
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1261
    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1262
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v9, ""

    const/high16 v10, 0x42600000    # 56.0f

    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v11, v11, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v8, v9, v10, v11, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    .line 1263
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    const-string v9, "sans-serif-light"

    invoke-static {v9, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1264
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1265
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1266
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v9, ""

    const/high16 v10, 0x41500000    # 13.0f

    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v11, v11, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v8, v9, v10, v11, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    .line 1267
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1268
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1269
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v9, ""

    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v8, v9, v10, v13, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    .line 1270
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1271
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    const/high16 v9, 0x41800000    # 16.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    const/high16 v11, 0x41800000    # 16.0f

    invoke-virtual {p0, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v11

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v12

    invoke-virtual {v8, v9, v10, v11, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1272
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    const/16 v9, 0x8

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1273
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1274
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1275
    iput v2, v8, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1276
    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    invoke-virtual {v0, v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1277
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v13, v13, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v5, v0, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1278
    const/high16 v0, 0x43a50000    # 330.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-virtual {v8}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v8, v8

    const v9, 0x3eeb851f    # 0.46f

    mul-float/2addr v8, v9

    float-to-int v8, v8

    invoke-static {v0, v8}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1279
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1280
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v8, 0x41c00000    # 24.0f

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v0, v5, v8, v9, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    .line 1281
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1282
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v0, v1, v5, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1283
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1284
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v8, 0x41500000    # 13.0f

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v0, v5, v8, v9, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    .line 1285
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1286
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v0, v1, v5, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1287
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1288
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v8, 0x41600000    # 14.0f

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v0, v5, v8, v9, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    .line 1289
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v8, 0x2

    invoke-static {v5, v8}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1290
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1291
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    const/4 v5, 0x3

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1292
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    const/high16 v9, 0x41000000    # 8.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-virtual {v0, v5, v8, v9, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1293
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    const v5, 0x3f59999a    # 0.85f

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1294
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1295
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v5, 0x3f733333    # 0.95f

    invoke-direct {v0, v1, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1298
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    move v4, v1

    move v0, v1

    .line 1301
    :goto_1f9
    const/4 v5, 0x5

    if-ge v4, v5, :cond_209

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v5, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v5, v5, v4

    if-eqz v5, :cond_206

    add-int/lit8 v0, v0, 0x1

    :cond_206
    add-int/lit8 v4, v4, 0x1

    goto :goto_1f9

    .line 1303
    :cond_209
    const/4 v4, 0x5

    if-ge v0, v4, :cond_21f

    const/4 v4, 0x4

    if-lt v0, v4, :cond_238

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenHeightDp:I

    const/16 v4, 0x2bc

    if-ge v0, v4, :cond_238

    :cond_21f
    move v0, v2

    :goto_220
    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    move v5, v1

    move v4, v1

    .line 1304
    :goto_224
    const/4 v0, 0x5

    if-ge v5, v0, :cond_256

    .line 1305
    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneControl(I)Landroid/view/View;

    move-result-object v9

    .line 1306
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, v5

    if-nez v0, :cond_23a

    move v0, v4

    .line 1304
    :goto_234
    add-int/lit8 v5, v5, 0x1

    move v4, v0

    goto :goto_224

    :cond_238
    move v0, v1

    .line 1303
    goto :goto_220

    .line 1307
    :cond_23a
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {v10, v13, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1308
    if-lez v4, :cond_24e

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v0, :cond_254

    const/high16 v0, 0x41000000    # 8.0f

    :goto_248
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iput v0, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1309
    :cond_24e
    add-int/lit8 v0, v4, 0x1

    .line 1310
    invoke-virtual {v8, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_234

    :cond_254
    move v0, v3

    .line 1308
    goto :goto_248

    .line 1313
    :cond_256
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1314
    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    const/high16 v10, 0x41800000    # 16.0f

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v11

    invoke-virtual {v0, v5, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1315
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    const/high16 v9, 0x41900000    # 18.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    int-to-float v9, v9

    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v10, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual {p0, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v11

    invoke-static {v5, v9, v10, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1316
    new-instance v5, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v5, v9, v10}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->rhythm:Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

    .line 1317
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->rhythm:Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v9, v13, v1, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1318
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v13, v1, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1319
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1320
    invoke-virtual {v8, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1322
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    .line 1323
    const/4 v0, 0x2

    if-gt v4, v0, :cond_2d1

    .line 1324
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v0, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1325
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1326
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelCard()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v8, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1328
    :cond_2d1
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 1329
    const/16 v0, 0x10

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1330
    const/high16 v0, 0x41800000    # 16.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-virtual {v5, v0, v1, v9, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1331
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    const/high16 v9, 0x41900000    # 18.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    int-to-float v9, v9

    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v10, v10, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual {p0, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v11

    invoke-static {v0, v9, v10, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1332
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v9, "\u0412\u0441\u0438\u0447\u043a\u0438 \u0437\u043e\u043d\u0438"

    const/high16 v10, 0x41700000    # 15.0f

    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v11, v11, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v0, v9, v10, v11, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1333
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v9, v1, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1334
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v0, :cond_41c

    const/16 v0, 0x2c

    .line 1335
    :goto_324
    const-string v9, "\u2212"

    invoke-virtual {p0, v9, v13, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->stepBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42800000    # 64.0f

    invoke-virtual {p0, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v11

    int-to-float v12, v0

    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v12

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1336
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42800000    # 64.0f

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-direct {v9, v10, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1337
    const/high16 v0, 0x41000000    # 8.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1338
    const-string v0, "+"

    invoke-virtual {p0, v0, v13, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->stepBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v5, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1339
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v0, :cond_420

    const/high16 v0, 0x42600000    # 56.0f

    :goto_366
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-direct {v9, v13, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1340
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v0, :cond_373

    const/high16 v3, 0x41000000    # 8.0f

    :cond_373
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1341
    if-le v4, v2, :cond_37e

    invoke-virtual {v8, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1342
    :cond_37e
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x43aa0000    # 340.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v0, v2, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1343
    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1344
    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1345
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v13, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1347
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    .line 1348
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->fillStrip(Lcom/isaigu/gymapp/bodytech/DwArt$Strip;Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V

    .line 1349
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iput-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 1350
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42180000    # 38.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v0, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1351
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1352
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v6, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1354
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    .line 1355
    const-string v0, "\u23ed  \u0421\u043b\u0435\u0434\u0432\u0430\u0449\u0430 \u0444\u0430\u0437\u0430"

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1356
    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v3, 0xe

    invoke-direct {v2, p0, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1357
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1358
    const-string v0, "\u275a\u275a  \u041f\u0430\u0443\u0437\u0430"

    const/4 v2, 0x4

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    .line 1359
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v3, 0xc

    invoke-direct {v2, p0, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1360
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1361
    const-string v0, "\u25a0  \u041a\u0440\u0430\u0439"

    const/4 v2, 0x3

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    .line 1362
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v3, 0xf

    invoke-direct {v2, p0, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1363
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1364
    return-object v6

    .line 1334
    :cond_41c
    const/16 v0, 0x30

    goto/16 :goto_324

    .line 1339
    :cond_420
    const/high16 v0, 0x42800000    # 64.0f

    goto/16 :goto_366
.end method

.method buildZones()Landroid/view/View;
    .registers 13

    .prologue
    .line 945
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 946
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 947
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 948
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V

    .line 949
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setOnZone(Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;)V

    .line 950
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x1

    const v4, 0x3f666666    # 0.9f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 952
    new-instance v8, Landroid/widget/ScrollView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v8, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 953
    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 954
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 955
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 956
    const/16 v0, 0x10

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 957
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {v9, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 958
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 959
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

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 960
    const/4 v0, 0x0

    .line 961
    const/4 v1, 0x0

    :goto_8b
    const/4 v2, 0x5

    if-ge v1, v2, :cond_9b

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_98

    add-int/lit8 v0, v0, 0x1

    :cond_98
    add-int/lit8 v1, v1, 0x1

    goto :goto_8b

    .line 962
    :cond_9b
    const/4 v1, 0x1

    if-ne v0, v1, :cond_f7

    .line 963
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0421\u0430\u043c\u043e "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    .line 962
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->firstAllowed()I

    move-result v3

    aget-object v2, v2, v3

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2014 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438\u0442\u0435 \u0441\u0430 \u0442\u0430\u043c. \u0421\u0438\u043b\u0430\u0442\u0430 \u0441\u0435 \u0432\u0434\u0438\u0433\u0430 \u043f\u043e \u0443\u0441\u0435\u0449\u0430\u043d\u0435\u0442\u043e."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_c7
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 965
    const/4 v2, 0x0

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 966
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 968
    const/4 v1, 0x3

    if-le v0, v1, :cond_fa

    add-int/lit8 v1, v0, 0x1

    div-int/lit8 v1, v1, 0x2

    .line 969
    :goto_e6
    const/4 v3, 0x0

    .line 970
    const/4 v2, 0x0

    .line 971
    const/4 v4, 0x0

    :goto_e9
    const/4 v5, 0x5

    if-ge v4, v5, :cond_155

    .line 972
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v5, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v5, v5, v4

    if-nez v5, :cond_fc

    .line 971
    :goto_f4
    add-int/lit8 v4, v4, 0x1

    goto :goto_e9

    .line 964
    :cond_f7
    const-string v1, "\u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u0437\u043e\u043d\u0430 \u043d\u0430 \u0444\u0438\u0433\u0443\u0440\u0430\u0442\u0430 \u0438\u043b\u0438 \u0442\u0443\u043a. \u0421\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0441\u0435 \u0432\u0434\u0438\u0433\u0430 \u043e\u0442\u0434\u0435\u043b\u043d\u043e, \u043f\u043e \u0443\u0441\u0435\u0449\u0430\u043d\u0435\u0442\u043e."

    goto :goto_c7

    :cond_fa
    move v1, v0

    .line 968
    goto :goto_e6

    .line 973
    :cond_fc
    if-eqz v3, :cond_100

    if-ne v2, v1, :cond_257

    .line 974
    :cond_100
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 975
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v10, -0x2

    invoke-direct {v5, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 976
    if-lez v2, :cond_117

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 977
    :cond_117
    invoke-virtual {v9, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 978
    const/4 v2, 0x0

    move v6, v2

    .line 981
    :goto_11c
    const/4 v2, 0x1

    if-ne v0, v2, :cond_145

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x435c0000    # 220.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/high16 v10, 0x42c00000    # 96.0f

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    invoke-direct {v2, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v5, v2

    .line 983
    :goto_131
    if-lez v6, :cond_13b

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 984
    :cond_13b
    add-int/lit8 v2, v6, 0x1

    .line 985
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneToggle(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v3, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_f4

    .line 982
    :cond_145
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/high16 v10, 0x42c00000    # 96.0f

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object v5, v2

    goto :goto_131

    .line 988
    :cond_155
    if-eqz v3, :cond_17f

    const/4 v4, 0x3

    if-le v0, v4, :cond_17f

    :goto_15a
    if-ge v2, v1, :cond_17f

    .line 989
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/high16 v5, 0x42c00000    # 96.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v0, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 990
    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 991
    new-instance v4, Landroid/view/View;

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 988
    add-int/lit8 v2, v2, 0x1

    goto :goto_15a

    .line 993
    :cond_17f
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->postpartum:Z

    if-eqz v0, :cond_194

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->postpartumCard()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/16 v2, 0xe

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 994
    :cond_194
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->planCard()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/16 v2, 0xe

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 995
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraLine()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/16 v2, 0xc

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 996
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x1

    const v3, 0x3f933333    # 1.15f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 997
    const/high16 v1, 0x41e00000    # 28.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 998
    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1000
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    .line 1001
    const-string v0, "\u2039  \u041a\u043b\u0438\u0435\u043d\u0442 \u0438 \u0446\u0435\u043b"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1002
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x3

    const/4 v3, 0x1

    invoke-direct {v1, p0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1003
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1004
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-nez v0, :cond_1f7

    .line 1005
    const-string v0, "\u041a\u044a\u043c \u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430  \u203a"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1006
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v2, 0x15

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1007
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1009
    :cond_1f7
    const-string v0, "\u25b6  \u0421\u0442\u0430\u0440\u0442"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 1010
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v1, 0xb

    const/4 v3, 0x0

    invoke-direct {v0, p0, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1011
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1012
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->blocker()Ljava/lang/String;

    move-result-object v1

    .line 1013
    if-nez v1, :cond_22a

    const/4 v0, 0x1

    :goto_213
    invoke-virtual {p0, v2, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->enable(Landroid/widget/TextView;Z)V

    .line 1014
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    if-eqz v1, :cond_22c

    move-object v0, v1

    :goto_21b
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1015
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    if-eqz v1, :cond_252

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    :goto_226
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1016
    return-object v7

    .line 1013
    :cond_22a
    const/4 v0, 0x0

    goto :goto_213

    .line 1014
    :cond_22c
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

    goto :goto_21b

    .line 1015
    :cond_252
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    goto :goto_226

    :cond_257
    move v6, v2

    goto/16 :goto_11c
.end method

.method button(Ljava/lang/String;I)Landroid/widget/TextView;
    .registers 9

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    const/high16 v3, 0x41c00000    # 24.0f

    .line 1871
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41800000    # 16.0f

    const/4 v2, -0x1

    invoke-static {v0, p1, v1, v2, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1872
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1873
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v4, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1874
    const/high16 v1, 0x430c0000    # 140.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1875
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1876
    invoke-virtual {p0, v0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->style(Landroid/widget/TextView;I)V

    .line 1877
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 1878
    return-object v0
.end method

.method card()Landroid/widget/LinearLayout;
    .registers 7

    .prologue
    const/high16 v4, 0x41600000    # 14.0f

    const/high16 v5, 0x41900000    # 18.0f

    .line 1169
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1170
    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1171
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

    .line 1172
    return-object v0
.end method

.method chip(Ljava/lang/String;IZ)Landroid/widget/TextView;
    .registers 9

    .prologue
    const/4 v3, 0x0

    const/high16 v2, 0x41800000    # 16.0f

    .line 382
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v0, p1, v1, p2, p3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 383
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 384
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 385
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 386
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

    .line 387
    return-object v0
.end method

.method chipLp()Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .prologue
    .line 376
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x42200000    # 40.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 377
    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 378
    return-object v0
.end method

.method clientRow()Landroid/view/View;
    .registers 16

    .prologue
    const/4 v14, 0x2

    const-wide/16 v12, 0x0

    const/4 v10, 0x5

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 510
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/DwScreen;->allUsers()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    .line 511
    new-instance v5, Landroid/widget/HorizontalScrollView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v5, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 512
    invoke-virtual {v5, v3}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 513
    invoke-virtual {v5, v14}, Landroid/widget/HorizontalScrollView;->setOverScrollMode(I)V

    .line 514
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 515
    const/16 v0, 0x10

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 516
    invoke-virtual {v5, v6}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 517
    const/4 v1, 0x0

    const-string v4, "\u0413\u043e\u0441\u0442 \u00b7 \u0436\u0435\u043d\u0430"

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_90

    iget-wide v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v8, v12

    if-nez v0, :cond_90

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->guestFemale:Z

    if-eqz v0, :cond_90

    move v0, v2

    :goto_39
    new-instance v7, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    invoke-direct {v7, p0, v10, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {p0, v1, v4, v0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->personChip(Lcom/isaigu/gymapp/bean/TrainUser;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 518
    const/4 v1, 0x0

    const-string v4, "\u0413\u043e\u0441\u0442 \u00b7 \u043c\u044a\u0436"

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_92

    iget-wide v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v8, v12

    if-nez v0, :cond_92

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->guestFemale:Z

    if-nez v0, :cond_92

    move v0, v2

    :goto_57
    new-instance v7, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    invoke-direct {v7, p0, v10, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {p0, v1, v4, v0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->personChip(Lcom/isaigu/gymapp/bean/TrainUser;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 519
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move v1, v3

    .line 520
    :goto_69
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_94

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v8, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-virtual {v4, v8, v9}, Lcom/isaigu/gymapp/bodytech/DwStore;->lastUse(J)J

    move-result-wide v8

    cmp-long v0, v8, v12

    if-lez v0, :cond_8c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8c
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_69

    :cond_90
    move v0, v3

    .line 517
    goto :goto_39

    :cond_92
    move v0, v3

    .line 518
    goto :goto_57

    .line 521
    :cond_94
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-static {v7, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    move v0, v3

    .line 522
    :goto_9d
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_bf

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    if-ge v1, v10, :cond_bf

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v7, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_bc

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_bc
    add-int/lit8 v0, v0, 0x1

    goto :goto_9d

    .line 523
    :cond_bf
    :goto_bf
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v10, :cond_cf

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {v7, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_bf

    .line 524
    :cond_cf
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_d9

    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v0, v12

    if-nez v0, :cond_117

    :cond_d9
    move v0, v2

    .line 525
    :goto_da
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v1, v0

    :goto_df
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11b

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 526
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    .line 527
    iget-boolean v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v4, :cond_119

    iget-wide v10, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iget-wide v12, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v4, v10, v12

    if-nez v4, :cond_119

    move v4, v2

    .line 528
    :goto_104
    or-int/2addr v1, v4

    .line 529
    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v12, 0x4

    invoke-direct {v11, p0, v12, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {p0, v0, v10, v4, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->personChip(Lcom/isaigu/gymapp/bean/TrainUser;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_df

    :cond_117
    move v0, v3

    .line 524
    goto :goto_da

    :cond_119
    move v4, v3

    .line 527
    goto :goto_104

    .line 531
    :cond_11b
    if-nez v1, :cond_15b

    move v4, v3

    .line 532
    :goto_11e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_15b

    .line 533
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v0, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iget-wide v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v0, v8

    if-nez v0, :cond_157

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v1

    new-instance v8, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v9, 0x4

    invoke-direct {v8, p0, v9, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {p0, v0, v1, v2, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->personChip(Lcom/isaigu/gymapp/bean/TrainUser;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v6, v0, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 532
    :cond_157
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_11e

    .line 537
    :cond_15b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    if-le v0, v1, :cond_18a

    .line 538
    const-string v0, "\u0412\u0441\u0438\u0447\u043a\u0438 \u043a\u043b\u0438\u0435\u043d\u0442\u0438  \u203a"

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->accent:I

    invoke-virtual {p0, v0, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 539
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v2, 0x1a

    invoke-direct {v1, p0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 540
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x42400000    # 48.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 542
    :cond_18a
    return-object v5
.end method

.method clientsSheet()V
    .registers 12

    .prologue
    const/4 v3, -0x2

    const/4 v2, 0x0

    .line 576
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->letter:Ljava/lang/String;

    .line 577
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "\u041a\u043b\u0438\u0435\u043d\u0442\u0438"

    const-string v4, "\u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u043a\u043b\u0438\u0435\u043d\u0442 \u2014 Deep Wave \u043f\u043e\u043c\u043d\u0438 \u043a\u0443\u0440\u0441\u0430 \u0438 \u0441\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430"

    const/16 v5, 0x384

    invoke-static {v0, v1, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v4

    .line 579
    iput-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientSheet:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 580
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->letters()Ljava/util/List;

    move-result-object v0

    .line 581
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v5, 0x1

    if-le v1, v5, :cond_8b

    .line 582
    new-instance v5, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v5, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 583
    invoke-virtual {v5, v2}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 584
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 585
    invoke-virtual {v5, v6}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 586
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 587
    const-string v1, "\u0412\u0441\u0438\u0447\u043a\u0438"

    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 588
    invoke-interface {v7, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    move v1, v2

    .line 589
    :goto_3f
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_80

    .line 590
    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->accent:I

    invoke-virtual {p0, v0, v2, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v8

    .line 591
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v9, 0x6

    invoke-direct {v0, p0, v9, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 592
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    if-nez v1, :cond_79

    move v0, v3

    :goto_61
    const/high16 v10, 0x42300000    # 44.0f

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    invoke-direct {v9, v0, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 593
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 594
    invoke-virtual {v6, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 589
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3f

    .line 592
    :cond_79
    const/high16 v0, 0x42400000    # 48.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    goto :goto_61

    .line 596
    :cond_80
    iget-object v0, v4, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 598
    :cond_8b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    .line 599
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 600
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 601
    iget-object v1, v4, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 602
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->fillClients()V

    .line 603
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 604
    return-void
.end method

.method close()V
    .registers 3

    .prologue
    .line 232
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->closed:Z

    .line 234
    :try_start_3
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->stop()V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_8} :catch_13

    .line 238
    :goto_8
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hide()V

    .line 239
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    if-ne v0, p0, :cond_12

    const/4 v0, 0x0

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 240
    :cond_12
    return-void

    .line 235
    :catch_13
    move-exception v0

    .line 236
    const-string v1, "DwScreen.stop"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8
.end method

.method closeTapped()V
    .registers 5

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 243
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v3, 0x3

    if-ne v0, v3, :cond_29

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v1, :cond_14

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_29

    :cond_14
    move v0, v1

    .line 244
    :goto_15
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->kiosk()Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 246
    if-nez v0, :cond_28

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-eqz v0, :cond_28

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-eq v0, v1, :cond_28

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 254
    :cond_28
    :goto_28
    return-void

    :cond_29
    move v0, v2

    .line 243
    goto :goto_15

    .line 249
    :cond_2b
    if-eqz v0, :cond_31

    .line 250
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hide()V

    goto :goto_28

    .line 253
    :cond_31
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->close()V

    goto :goto_28
.end method

.method contraLine()Landroid/view/View;
    .registers 8

    .prologue
    const/high16 v6, 0x40c00000    # 6.0f

    const/4 v1, 0x0

    .line 1157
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

    .line 1158
    :goto_16
    iget-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    if-eqz v2, :cond_4d

    const-string v2, "\u2298  \u0418\u043c\u0430 \u043f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u0435 \u2014 \u0434\u043d\u0435\u0441 \u0431\u0435\u0437 Deep Wave  \u00b7  \u043f\u0440\u043e\u043c\u0435\u043d\u0438 \u24d8"

    .line 1161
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

    .line 1162
    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1163
    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v3, 0x10

    invoke-direct {v2, p0, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1164
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 1165
    return-object v0

    :cond_4b
    move v0, v1

    .line 1157
    goto :goto_16

    .line 1159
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

    .line 1160
    :cond_75
    const-string v2, "\u041f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u044f  \u24d8   \u00b7   \u201e\u0421\u0442\u0430\u0440\u0442\u201c \u043f\u043e\u0442\u0432\u044a\u0440\u0436\u0434\u0430\u0432\u0430, \u0447\u0435 \u043d\u044f\u043c\u0430"

    goto :goto_1c

    .line 1161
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

    .line 1834
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v2, "\u041f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u044f"

    const-string v3, "\u0410\u043a\u043e \u0438\u043c\u0430 \u043d\u0435\u0449\u043e \u043e\u0442 \u0442\u044f\u0445 \u2014 \u0434\u043d\u0435\u0441 \u0431\u0435\u0437 Deep Wave; \u043f\u0440\u0438 \u0441\u044a\u043c\u043d\u0435\u043d\u0438\u0435 \u2014 \u0431\u0435\u043b\u0435\u0436\u043a\u0430 \u043e\u0442 \u043b\u0435\u043a\u0430\u0440"

    const/16 v4, 0x2f8

    invoke-static {v0, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v2

    .line 1836
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1837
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

    .line 1838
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

    .line 1839
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3, v8}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1840
    iget-object v3, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1841
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v3, "\u0418\u043c\u0430 \u2014 \u043d\u0435 \u043f\u0443\u0441\u043a\u0430\u043c\u0435"

    const/4 v4, 0x4

    invoke-static {v0, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1842
    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;

    const/16 v4, 0x11

    const/4 v5, 0x1

    invoke-direct {v3, p0, v2, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;Lcom/isaigu/gymapp/widget/XemsUi$Shell;II)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1843
    iget-object v3, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-direct {v4, v1, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1844
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v3, "\u2713 \u041d\u044f\u043c\u0430 \u043d\u0438\u0449\u043e \u043e\u0442 \u0442\u044f\u0445"

    invoke-static {v0, v3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1845
    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;

    const/16 v4, 0x17

    invoke-direct {v3, p0, v2, v4, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;Lcom/isaigu/gymapp/widget/XemsUi$Shell;II)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1846
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v1, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1847
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1848
    iget-object v1, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1849
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 1850
    return-void
.end method

.method courseDots(III)Landroid/view/View;
    .registers 12

    .prologue
    const/high16 v1, 0x41900000    # 18.0f

    const/4 v3, 0x0

    .line 1644
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 1645
    const/16 v0, 0x10

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    move v4, v3

    .line 1646
    :goto_f
    if-ge v4, p2, :cond_63

    .line 1647
    new-instance v6, Landroid/view/View;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1648
    if-ge v4, p1, :cond_51

    const/4 v0, 0x1

    move v2, v0

    .line 1649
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

    .line 1650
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

    .line 1651
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iput v0, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1652
    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1646
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_f

    :cond_51
    move v2, v3

    .line 1648
    goto :goto_1c

    .line 1649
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

    .line 1650
    goto :goto_37

    .line 1654
    :cond_63
    return-object v5
.end method

.method dp(F)I
    .registers 3

    .prologue
    .line 166
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method enable(Landroid/widget/TextView;Z)V
    .registers 7

    .prologue
    .line 1910
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1911
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1912
    if-eqz p2, :cond_1e

    .line 1913
    invoke-virtual {p1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 1914
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_1c

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_18
    invoke-virtual {p0, p1, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->style(Landroid/widget/TextView;I)V

    .line 1919
    :goto_1b
    return-void

    .line 1914
    :cond_1c
    const/4 v0, 0x2

    goto :goto_18

    .line 1916
    :cond_1e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1917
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

.method feel(I)V
    .registers 10

    .prologue
    const/4 v7, 0x5

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v3, 0x0

    .line 1437
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v6, :cond_11

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v5, :cond_11

    .line 1451
    :goto_10
    return-void

    :cond_11
    move v2, v3

    move v0, v3

    move v1, v3

    .line 1439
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

    .line 1440
    :cond_2a
    if-nez p1, :cond_37

    move v2, v3

    :goto_2d
    if-ge v2, v5, :cond_4b

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v4, v6}, Lcom/isaigu/gymapp/bodytech/DwRun;->adjustAll(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2d

    .line 1441
    :cond_37
    if-ne p1, v5, :cond_46

    move v2, v3

    :goto_3a
    const/4 v4, 0x3

    if-ge v2, v4, :cond_4b

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Lcom/isaigu/gymapp/bodytech/DwRun;->adjustAll(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3a

    .line 1442
    :cond_46
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwRun;->keepAll()V

    :cond_4b
    move v4, v3

    move v2, v3

    .line 1443
    :goto_4d
    if-ge v4, v7, :cond_61

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v5, v5, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v5, v5, v4

    if-eqz v5, :cond_5e

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v5, v5, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v5, v5, v4

    add-int/2addr v2, v5

    :cond_5e
    add-int/lit8 v4, v4, 0x1

    goto :goto_4d

    .line 1444
    :cond_61
    if-lez v0, :cond_89

    sub-int v1, v2, v1

    int-to-float v1, v1

    int-to-float v0, v0

    div-float v0, v1, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 1445
    :goto_6d
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    if-eqz v1, :cond_85

    .line 1446
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    if-ne p1, v6, :cond_8b

    const-string v0, "\u2713 \u0441\u0438\u043b\u0430\u0442\u0430 \u0435 \u0437\u0430\u043f\u043e\u043c\u043d\u0435\u043d\u0430 \u0437\u0430 \u0441\u043b\u0435\u0434\u0432\u0430\u0449\u0438\u044f \u043f\u044a\u0442"

    :goto_77
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1448
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    if-ne p1, v6, :cond_b5

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    :goto_82
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1450
    :cond_85
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto :goto_10

    :cond_89
    move v0, v3

    .line 1444
    goto :goto_6d

    .line 1447
    :cond_8b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p1, :cond_af

    const-string v1, "\u0421\u043b\u0430\u0431\u043e \u2192 "

    :goto_94
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-lez v0, :cond_b2

    const-string v1, "+"

    :goto_9c
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " %"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_77

    :cond_af
    const-string v1, "\u0421\u0438\u043b\u043d\u043e \u2192 "

    goto :goto_94

    :cond_b2
    const-string v1, ""

    goto :goto_9c

    .line 1448
    :cond_b5
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_82
.end method

.method feelCard()Landroid/view/View;
    .registers 12

    .prologue
    const/4 v10, 0x3

    const/4 v8, 0x1

    const/high16 v7, 0x41400000    # 12.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 1410
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1411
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

    .line 1412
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

    .line 1413
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1414
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1415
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

    .line 1416
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v4, "\u043f\u043e \u0434\u0443\u043c\u0438\u0442\u0435 \u043d\u0430 \u043a\u043b\u0438\u0435\u043d\u0442\u0430"

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    invoke-static {v3, v4, v7, v5, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    .line 1417
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1418
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1419
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1420
    new-array v4, v10, [Ljava/lang/String;

    const-string v0, "\u0421\u043b\u0430\u0431\u043e"

    aput-object v0, v4, v1

    const-string v0, "\u041f\u0440\u0438\u044f\u0442\u043d\u043e"

    aput-object v0, v4, v8

    const/4 v0, 0x2

    const-string v5, "\u0421\u0438\u043b\u043d\u043e"

    aput-object v5, v4, v0

    .line 1421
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

    .line 1422
    :goto_9f
    if-ge v0, v10, :cond_d3

    .line 1423
    aget-object v6, v4, v0

    aget v7, v5, v0

    invoke-virtual {p0, v6, v1, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v6

    .line 1424
    const/16 v7, 0x11

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 1425
    new-instance v7, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v8, 0x19

    invoke-direct {v7, p0, v8, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1426
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42300000    # 44.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    invoke-direct {v7, v1, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1427
    if-lez v0, :cond_cd

    const/high16 v8, 0x41000000    # 8.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1428
    :cond_cd
    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1422
    add-int/lit8 v0, v0, 0x1

    goto :goto_9f

    .line 1430
    :cond_d3
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1431
    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1432
    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1433
    return-object v2
.end method

.method fillClients()V
    .registers 11

    .prologue
    const/4 v2, 0x0

    .line 618
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_6

    .line 639
    :cond_5
    :goto_5
    return-void

    .line 619
    :cond_6
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 620
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 621
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move v1, v2

    .line 622
    :goto_16
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_60

    .line 623
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    .line 624
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->letter:Ljava/lang/String;

    if-eqz v5, :cond_42

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->letter:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_42

    .line 622
    :goto_3e
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_16

    .line 625
    :cond_42
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-virtual {v5, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->lastUse(J)J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-lez v0, :cond_58

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    .line 626
    :cond_58
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    .line 628
    :cond_60
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-static {v3, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 629
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_80

    .line 630
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v5, "\u0412 \u043a\u0443\u0440\u0441 Deep Wave"

    invoke-static {v1, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 631
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->tiles(Landroid/widget/LinearLayout;Ljava/util/List;)V

    .line 633
    :cond_80
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    .line 634
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b5

    const-string v0, "\u041a\u043b\u0438\u0435\u043d\u0442\u0438"

    :goto_90
    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 635
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a9

    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v1, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 636
    :cond_a9
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 637
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->tiles(Landroid/widget/LinearLayout;Ljava/util/List;)V

    goto/16 :goto_5

    .line 634
    :cond_b5
    const-string v0, "\u0412\u0441\u0438\u0447\u043a\u0438 \u043a\u043b\u0438\u0435\u043d\u0442\u0438"

    goto :goto_90
.end method

.method fillStrip(Lcom/isaigu/gymapp/bodytech/DwArt$Strip;Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 922
    if-nez p2, :cond_8

    .line 923
    new-array v0, v0, [I

    iput-object v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 934
    :goto_7
    return-void

    .line 926
    :cond_8
    invoke-virtual {p2}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->minutesArray()[I

    move-result-object v1

    iput-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 927
    iget-object v1, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v1, v1

    new-array v1, v1, [I

    iput-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->colors:[I

    .line 928
    iget-object v1, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v1, v1

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->names:[Ljava/lang/String;

    .line 929
    :goto_1c
    iget-object v1, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v1, v1

    if-ge v0, v1, :cond_40

    .line 930
    iget-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->colors:[I

    iget-object v2, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v2

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    aput v2, v1, v0

    .line 931
    iget-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->names:[Ljava/lang/String;

    iget-object v2, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v2, v2, v0

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->kind:I

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->shortName(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    .line 929
    add-int/lit8 v0, v0, 0x1

    goto :goto_1c

    .line 933
    :cond_40
    invoke-virtual {p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->invalidate()V

    goto :goto_7
.end method

.method firstAllowed()I
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 1214
    move v0, v1

    :goto_2
    const/4 v2, 0x5

    if-ge v0, v2, :cond_11

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v2, v2, v0

    if-eqz v2, :cond_e

    .line 1215
    :goto_d
    return v0

    .line 1214
    :cond_e
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_11
    move v0, v1

    .line 1215
    goto :goto_d
.end method

.method glass(IZI)Landroid/graphics/drawable/GradientDrawable;
    .registers 7

    .prologue
    .line 1936
    if-eqz p2, :cond_2d

    .line 1937
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1938
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_2a

    const/16 v0, 0x22

    :goto_f
    invoke-static {p3, v0}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1939
    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-virtual {v1, v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    move-object v0, v1

    .line 1945
    :goto_20
    int-to-float v1, p1

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1946
    return-object v0

    .line 1938
    :cond_2a
    const/16 v0, 0x16

    goto :goto_f

    .line 1941
    :cond_2d
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1942
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1943
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_20
.end method

.method go(I)V
    .registers 6

    .prologue
    const/4 v3, -0x1

    const/4 v2, 0x0

    .line 445
    if-nez p1, :cond_5

    const/4 p1, 0x1

    .line 446
    :cond_5
    iput p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    .line 447
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 448
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 449
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 450
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 451
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    .line 452
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    .line 453
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->rhythm:Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

    .line 454
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    .line 455
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    .line 456
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    .line 457
    const/4 v0, 0x0

    :goto_2f
    const/4 v1, 0x5

    if-ge v0, v1, :cond_41

    .line 458
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aput-object v2, v1, v0

    .line 459
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aput-object v2, v1, v0

    .line 460
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aput-object v2, v1, v0

    .line 457
    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    .line 463
    :cond_41
    packed-switch p1, :pswitch_data_7a

    .line 467
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildDone()Landroid/view/View;

    move-result-object v0

    .line 469
    :goto_48
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->content:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 470
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->enter(Landroid/view/View;)V

    .line 471
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateHeader()V

    .line 472
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownState:I

    .line 473
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownCur:I

    .line 474
    const/4 v0, 0x3

    if-ne p1, v0, :cond_6a

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    .line 475
    :cond_6a
    return-void

    .line 464
    :pswitch_6b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildGoal()Landroid/view/View;

    move-result-object v0

    goto :goto_48

    .line 465
    :pswitch_70
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildZones()Landroid/view/View;

    move-result-object v0

    goto :goto_48

    .line 466
    :pswitch_75
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildRun()Landroid/view/View;

    move-result-object v0

    goto :goto_48

    .line 463
    :pswitch_data_7a
    .packed-switch 0x1
        :pswitch_6b
        :pswitch_70
        :pswitch_75
    .end packed-switch
.end method

.method gradient(FII)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 1923
    invoke-static {p2, p1, v0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    return-object v0
.end method

.method gradientOval(II)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .prologue
    .line 1927
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1928
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1929
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1930
    return-object v0
.end method

.method hide()V
    .registers 3

    .prologue
    .line 218
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hiding:Z

    .line 219
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 222
    :try_start_a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    if-eqz v0, :cond_19

    .line 223
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 224
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_19} :catch_1d

    .line 228
    :cond_19
    :goto_19
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hiding:Z

    .line 229
    return-void

    .line 226
    :catch_1d
    move-exception v0

    goto :goto_19
.end method

.method hintView()Landroid/widget/TextView;
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 488
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, ""

    const/high16 v2, 0x41600000    # 14.0f

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v0, v1, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    .line 489
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 490
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 491
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 492
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 493
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    return-object v0
.end method

.method info()V
    .registers 8

    .prologue
    .line 1788
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "Deep Wave \u2014 \u043a\u0430\u043a \u0434\u0435\u0439\u0441\u0442\u0432\u0430"

    const-string v2, "Aussie \u0442\u043e\u043a \u00b7 \u0431\u0435\u0434\u0440\u043e \u0438 \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435, \u043b\u044f\u0432\u043e \u0438 \u0434\u044f\u0441\u043d\u043e \u00b7 \u043a\u043e\u0440\u0435\u043c \u00b7 \u043f\u0430\u0441\u0438\u0432\u043d\u043e"

    const/16 v3, 0x3ac

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v1

    .line 1789
    const-string v0, "\u0422\u043e\u043a\u044a\u0442"

    const-string v2, "\u0421\u0438\u043d\u0443\u0441\u043e\u0438\u0434\u0430\u043b\u0435\u043d \u0442\u043e\u043a \u0441 \u0447\u0435\u0441\u0442\u043e\u0442\u0430 1 kHz (4 kHz \u0432 \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0435\u0442\u043e), \u043f\u043e\u0434\u0430\u0434\u0435\u043d \u043d\u0430 \u043a\u0440\u0430\u0442\u043a\u0438 \u043f\u0430\u043a\u0435\u0442\u0438 \u2014 \u0430\u0432\u0441\u0442\u0440\u0430\u043b\u0438\u0439\u0441\u043a\u0438\u044f\u0442 (Aussie) \u0442\u043e\u043a \u043d\u0430 Alex Ward, La Trobe University. \u041f\u0440\u0438 kHz \u043a\u043e\u0436\u0430\u0442\u0430 \u043f\u0440\u043e\u043f\u0443\u0441\u043a\u0430 \u0442\u043e\u043a\u0430 \u043f\u043e-\u043b\u0435\u0441\u043d\u043e, \u0430 \u043f\u0430\u043a\u0435\u0442\u0438\u0442\u0435 \u043e\u0442 2\u20134 ms \u0434\u0430\u0432\u0430\u0442 \u043d\u0430\u0439-\u0433\u043e\u043b\u044f\u043c\u0430\u0442\u0430 \u0441\u0438\u043b\u0430 (4 ms) \u0438\u043b\u0438 \u043d\u0430\u0439-\u0433\u043e\u043b\u044f\u043c \u043a\u043e\u043c\u0444\u043e\u0440\u0442 (2 ms) \u043e\u0442 kHz \u0442\u043e\u043a\u043e\u0432\u0435\u0442\u0435. \u0420\u0438\u0442\u044a\u043c\u044a\u0442 \u043d\u0430 \u043f\u0430\u043a\u0435\u0442\u0438\u0442\u0435 (2\u201380 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430) \u0440\u0435\u0448\u0430\u0432\u0430 \u043a\u0430\u043a\u0432\u043e \u043f\u0440\u0430\u0432\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u044a\u0442: \u043f\u043e\u0442\u0440\u0435\u043f\u0432\u0430\u043d\u0435, \u0432\u0438\u0431\u0440\u0430\u0446\u0438\u044f \u0438\u043b\u0438 \u043f\u044a\u043b\u043d\u043e \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435. \u041a\u043e\u0441\u0442\u044e\u043c\u044a\u0442 \u0434\u0430\u0432\u0430 \u0435\u0434\u043d\u0430 \u0444\u043e\u0440\u043c\u0430 \u043d\u0430 \u0442\u043e\u043a\u0430 \u043d\u0430 \u0432\u0441\u0438\u0447\u043a\u0438 \u0437\u043e\u043d\u0438, \u0430 \u0441\u0438\u043b\u0430\u0442\u0430 \u2014 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u043e\u0442\u0434\u0435\u043b\u043d\u043e."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1794
    const-string v0, "\u0415\u0434\u043d\u0430 \u0437\u043e\u043d\u0430 \u043d\u0430\u0432\u0435\u0434\u043d\u044a\u0436"

    const-string v2, "\u0417\u043e\u043d\u0438\u0442\u0435 \u043d\u0438\u043a\u043e\u0433\u0430 \u043d\u0435 \u0440\u0430\u0431\u043e\u0442\u044f\u0442 \u0435\u0434\u043d\u043e\u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e: \u0440\u0435\u0434\u0443\u0432\u0430\u0442 \u0441\u0435 \u043e\u0442\u0434\u043e\u043b\u0443 \u043d\u0430\u0433\u043e\u0440\u0435 \u2014 \u043f\u0440\u0430\u0441\u0446\u0438\u0442\u0435 (\u0430\u043a\u043e \u0441\u0430 \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u0438), \u0434\u0432\u0430\u0442\u0430 \u043a\u0440\u0430\u043a\u0430 \u2014 \u0431\u0435\u0434\u0440\u043e \u0438 \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0441\u0442\u0440\u0430\u043d\u0430, \u043a\u043e\u0440\u0435\u043c \u2014 \u0441 \u043f\u043e\u043b\u043e\u0432\u0438\u043d \u0441\u0435\u043a\u0443\u043d\u0434\u0430 \u043f\u0430\u0443\u0437\u0430 \u043c\u0435\u0436\u0434\u0443 \u0442\u044f\u0445, \u0430 \u043f\u043e\u0447\u0438\u0432\u0430\u0449\u0430\u0442\u0430 \u0437\u043e\u043d\u0430 \u0435 \u0438\u0437\u043a\u043b\u044e\u0447\u0435\u043d\u0430. \u041a\u043e\u0441\u0442\u044e\u043c\u044a\u0442 \u043d\u044f\u043c\u0430 \u0433\u0430\u043b\u0432\u0430\u043d\u0438\u0447\u043d\u043e \u0440\u0430\u0437\u0434\u0435\u043b\u044f\u043d\u0435 \u043c\u0435\u0436\u0434\u0443 \u043a\u0430\u043d\u0430\u043b\u0438\u0442\u0435 \u0438 \u043f\u0440\u0438 Aussie \u0442\u043e\u043a\u0430 \u043f\u0430\u043a\u0435\u0442\u0438\u0442\u0435 \u043d\u0430 \u0437\u043e\u043d\u0438\u0442\u0435, \u043f\u0443\u0441\u043d\u0430\u0442\u0438 \u0437\u0430\u0435\u0434\u043d\u043e, \u0441\u0435 \u0437\u0430\u0441\u0442\u044a\u043f\u0432\u0430\u0442 \u043f\u0440\u0435\u0437 \u0446\u044f\u043b\u043e\u0442\u043e \u0432\u0440\u0435\u043c\u0435 \u2014 \u0442\u043e\u043a\u044a\u0442 \u0431\u0438 \u043c\u0438\u043d\u0430\u0432\u0430\u043b \u0438 \u043c\u0435\u0436\u0434\u0443 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438 \u043d\u0430 \u0440\u0430\u0437\u043b\u0438\u0447\u043d\u0438 \u0437\u043e\u043d\u0438 (\u043f\u0430\u0440\u0435\u043d\u0435 \u0432 \u0435\u0434\u043d\u0430 \u0442\u043e\u0447\u043a\u0430, \u043d\u0435\u0440\u0430\u0432\u043d\u0430 \u0441\u0438\u043b\u0430). \u041d\u0430 \u0441\u043c\u0435\u043d\u0438 \u0432\u0441\u0435\u043a\u0438 \u0442\u043e\u043a \u0441\u0435 \u0437\u0430\u0442\u0432\u0430\u0440\u044f \u0441\u0430\u043c\u043e \u043c\u0435\u0436\u0434\u0443 \u0441\u0432\u043e\u0438\u0442\u0435 \u0434\u0432\u0430 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0430. \u0412\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430 \u043f\u043e\u043b\u0443\u0447\u0430\u0432\u0430 \u043f\u044a\u043b\u043d\u043e\u0442\u043e \u0441\u0438 \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435 \u0438 \u043f\u043e\u0447\u0438\u0432\u043a\u0430\u0442\u0430, \u043a\u043e\u044f\u0442\u043e \u0444\u0438\u0437\u0438\u043e\u043b\u043e\u0433\u0438\u044f\u0442\u0430 \u0438\u0441\u043a\u0430 (\u043b\u0438\u0444\u0442\u0438\u043d\u0433: 6 \u0441 \u0440\u0430\u0431\u043e\u0442\u0430, \u2265 12 \u0441 \u043f\u043e\u0447\u0438\u0432\u043a\u0430)."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1800
    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwModel;->KIND:[Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    array-length v3, v2

    const/4 v0, 0x0

    :goto_1e
    if-ge v0, v3, :cond_55

    aget-object v4, v2, v0

    .line 1801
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

    .line 1800
    add-int/lit8 v0, v0, 0x1

    goto :goto_1e

    .line 1803
    :cond_55
    const-string v0, "\u0421\u0438\u043b\u0430\u0442\u0430"

    const-string v2, "\u0412\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430 \u0438\u043c\u0430 \u0441\u0432\u043e\u044f \u0441\u0438\u043b\u0430, \u0432\u0434\u0438\u0433\u0430\u043d\u0430 \u043f\u043e \u0443\u0441\u0435\u0449\u0430\u043d\u0435\u0442\u043e \u043d\u0430 \u043a\u043b\u0438\u0435\u043d\u0442\u0430: \u0434\u0432\u0438\u0433\u0430\u0442\u0435\u043b\u043d\u0438\u0442\u0435 \u0444\u0430\u0437\u0438 \u2014 \u201e\u043d\u0430\u0439-\u0441\u0438\u043b\u043d\u043e\u0442\u043e \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435, \u043a\u043e\u0435\u0442\u043e \u0441\u0435 \u0442\u044a\u0440\u043f\u0438 \u0441\u043f\u043e\u043a\u043e\u0439\u043d\u043e, \u0431\u0435\u0437 \u0431\u043e\u043b\u043a\u0430 \u0438 \u043f\u0430\u0440\u0435\u043d\u0435\u201c; \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0435\u0442\u043e \u2014 \u0441\u0430\u043c\u043e \u0438\u0437\u0442\u0440\u044a\u043f\u0432\u0430\u043d\u0435. Deep Wave \u043f\u043e\u043c\u043d\u0438 \u0441\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430 \u0437\u0430 \u0432\u0441\u0435\u043a\u0438 \u0432\u0438\u0434 \u0444\u0430\u0437\u0430 \u0438 \u0441\u043b\u0435\u0434\u0432\u0430\u0449\u0438\u044f \u043f\u044a\u0442 \u0437\u0430\u043f\u043e\u0447\u0432\u0430 \u043c\u0430\u043b\u043a\u043e \u043f\u043e-\u043d\u0438\u0441\u043a\u043e \u043e\u0442 \u043d\u0435\u044f. \u0423\u0441\u0438\u043b\u0432\u0430\u043d\u0435\u0442\u043e \u043d\u0430 \u043a\u0430\u043d\u0430\u043b\u0430 \u043e\u0442 \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u041a\u043e\u0441\u0442\u044e\u043c bodytech \u0441\u0435 \u043f\u0440\u0438\u043b\u0430\u0433\u0430 \u043e\u0442\u0433\u043e\u0440\u0435."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1807
    const-string v0, "\u041a\u0443\u0440\u0441 \u0438 \u043f\u043e\u0447\u0438\u0432\u043a\u0430"

    const-string v2, "\u0414\u0432\u0438\u0433\u0430\u0442\u0435\u043b\u043d\u0438\u0442\u0435 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0438 \u2014 \u043f\u0440\u0435\u0437 \u043f\u043e\u043d\u0435 48 \u0447\u0430\u0441\u0430 (\u043c\u0443\u0441\u043a\u0443\u043b\u044a\u0442 \u0443\u043a\u0440\u0435\u043f\u0432\u0430 \u0432 \u043f\u043e\u0447\u0438\u0432\u043a\u0430\u0442\u0430), \u201e\u0410\u043d\u0442\u0438\u0435\u0439\u0434\u0436\u0438\u043d\u0433\u201c \u2014 \u043f\u0440\u0435\u0437 72; \u201e\u0414\u0440\u0435\u043d\u0430\u0436\u201c \u2014 \u0438 \u043f\u0440\u0435\u0437 \u0434\u0435\u043d. \u041f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430\u0442\u0430 \u0441\u0435 \u0431\u0440\u043e\u0438 \u0437\u0430 \u043a\u0443\u0440\u0441\u0430 \u043e\u0442 60 % \u043e\u0442 \u043f\u043b\u0430\u043d\u0430."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1809
    const-string v0, "\u041a\u0430\u043a\u0432\u043e \u0435 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e"

    const-string v2, "\u0415\u043b\u0435\u043a\u0442\u0440\u043e\u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f\u0442\u0430 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e \u0443\u0432\u0435\u043b\u0438\u0447\u0430\u0432\u0430 \u0441\u0438\u043b\u0430\u0442\u0430, \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430\u0442\u0430 \u043c\u0430\u0441\u0430 \u0438 \u0441\u0438\u043d\u0442\u0435\u0437\u0430 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0435\u043d \u043f\u0440\u043e\u0442\u0435\u0438\u043d, \u0443\u0441\u0438\u043b\u0432\u0430 \u0432\u0435\u043d\u043e\u0437\u043d\u0438\u044f \u0438 \u043b\u0438\u043c\u0444\u043d\u0438\u044f \u043e\u0442\u0442\u043e\u043a \u0438 (\u0441 \u0443\u043f\u0440\u0430\u0436\u043d\u0435\u043d\u0438\u044f) \u043f\u0440\u0438\u0431\u0438\u0440\u0430 \u0434\u0438\u0430\u0441\u0442\u0430\u0437\u0430\u0442\u0430 \u0441\u043b\u0435\u0434 \u0440\u0430\u0436\u0434\u0430\u043d\u0435. kHz \u0442\u043e\u043a\u044a\u0442 \u043d\u0435 \u0435 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e \u043f\u043e-\u0441\u0438\u043b\u0435\u043d \u043e\u0442 \u043e\u0431\u0438\u043a\u043d\u043e\u0432\u0435\u043d\u0438\u0442\u0435 \u0438\u043c\u043f\u0443\u043b\u0441\u0438 \u2014 \u0441\u0440\u0430\u0432\u043d\u0438\u043c \u0435, \u0441 \u043f\u043e-\u0433\u043e\u043b\u044f\u043c \u043a\u043e\u043c\u0444\u043e\u0440\u0442 \u043f\u0440\u0438 2.5\u20134 kHz. \u041a\u043e\u043b\u0430\u0433\u0435\u043d\u044a\u0442 \u0438 \u0446\u0435\u043b\u0443\u043b\u0438\u0442\u044a\u0442 \u2014 \u043f\u043e\u0434\u043a\u0440\u0435\u043f\u0435\u043d\u0438 \u043d\u0435\u043f\u0440\u044f\u043a\u043e (\u043a\u0440\u044a\u0432\u043e\u0442\u043e\u043a, \u0434\u0440\u0435\u043d\u0430\u0436, \u043c\u0435\u0445\u0430\u043d\u0438\u0447\u0435\u043d \u0441\u0442\u0438\u043c\u0443\u043b). \u041c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u043d\u0435 \u0441\u0435 \u0442\u043e\u043f\u044f\u0442 \u043b\u043e\u043a\u0430\u043b\u043d\u043e. Deep Wave \u0435 \u043a\u043e\u0437\u043c\u0435\u0442\u0438\u0447\u043d\u0430 \u0438 \u0443\u0435\u043b\u043d\u0435\u0441 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430, \u043d\u0435 \u043b\u0435\u0447\u0435\u043d\u0438\u0435."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1814
    const-string v0, "\u041f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u044f"

    const-string v2, "\u041f\u0435\u0439\u0441\u043c\u0435\u0439\u043a\u044a\u0440, \u0434\u0435\u0444\u0438\u0431\u0440\u0438\u043b\u0430\u0442\u043e\u0440 \u0438\u043b\u0438 \u0434\u0440\u0443\u0433 \u0438\u043c\u043f\u043b\u0430\u043d\u0442\u0438\u0440\u0430\u043d \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u043d\u0435\u043d \u0443\u0440\u0435\u0434\n\u0411\u0440\u0435\u043c\u0435\u043d\u043d\u043e\u0441\u0442\n\u0415\u043f\u0438\u043b\u0435\u043f\u0441\u0438\u044f\n\u0422\u0440\u043e\u043c\u0431\u043e\u0437\u0430 \u0441\u0435\u0433\u0430 \u0438\u043b\u0438 \u0432 \u043c\u0438\u043d\u0430\u043b\u043e\u0442\u043e (\u043a\u0440\u0430\u043a\u0430\u0442\u0430)\n\u0410\u043a\u0442\u0438\u0432\u043d\u043e \u043e\u043d\u043a\u043e\u043b\u043e\u0433\u0438\u0447\u043d\u043e \u0437\u0430\u0431\u043e\u043b\u044f\u0432\u0430\u043d\u0435\n\u0422\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u0430, \u043e\u0441\u0442\u0440\u043e \u0432\u044a\u0437\u043f\u0430\u043b\u0435\u043d\u0438\u0435 \u0438\u043b\u0438 \u0438\u043d\u0444\u0435\u043a\u0446\u0438\u044f\n\u041c\u0435\u0442\u0430\u043b\u0435\u043d \u0438\u043c\u043f\u043b\u0430\u043d\u0442 \u0432 \u0437\u043e\u043d\u0430\u0442\u0430 \u043d\u0430 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438\u0442\u0435\n\u0420\u0430\u043d\u0430, \u0435\u043a\u0437\u0435\u043c\u0430, \u0438\u0437\u0433\u0430\u0440\u044f\u043d\u0435 \u0438\u043b\u0438 \u043f\u0440\u044f\u0441\u043d\u0430 \u043e\u043f\u0435\u0440\u0430\u0446\u0438\u044f \u0432 \u0437\u043e\u043d\u0430\u0442\u0430\n\u041d\u0435\u043a\u043e\u043d\u0442\u0440\u043e\u043b\u0438\u0440\u0430\u043d\u043e \u0432\u0438\u0441\u043e\u043a\u043e \u043a\u0440\u044a\u0432\u043d\u043e \u0438\u043b\u0438 \u0441\u044a\u0440\u0434\u0435\u0447\u043d\u043e \u0437\u0430\u0431\u043e\u043b\u044f\u0432\u0430\u043d\u0435\n\u041d\u0430\u0440\u0443\u0448\u0435\u043d\u0430 \u0447\u0443\u0432\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u043d\u043e\u0441\u0442 \u043d\u0430 \u043a\u043e\u0436\u0430\u0442\u0430 \u0432 \u0437\u043e\u043d\u0430\u0442\u0430"

    const-string v3, "\n"

    const-string v4, " \u00b7 "

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1815
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 1816
    return-void
.end method

.method kiosk()Z
    .registers 2

    .prologue
    .line 90
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->only(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method lastLevel(I)I
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 1110
    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_b

    move v0, v1

    .line 1115
    :goto_a
    return v0

    .line 1111
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->sessions(J)Ljava/util/List;

    move-result-object v3

    .line 1112
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    :goto_1a
    if-ltz v2, :cond_3d

    .line 1113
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

    .line 1112
    :cond_39
    add-int/lit8 v0, v2, -0x1

    move v2, v0

    goto :goto_1a

    :cond_3d
    move v0, v1

    .line 1115
    goto :goto_a
.end method

.method letters()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 607
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 608
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_b
    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    .line 609
    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v0

    .line 610
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_39

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 611
    :goto_2f
    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 610
    :cond_39
    const-string v0, "#"

    goto :goto_2f

    .line 613
    :cond_3c
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 614
    return-object v1
.end method

.method personChip(Lcom/isaigu/gymapp/bean/TrainUser;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;
    .registers 14

    .prologue
    const/4 v2, 0x0

    const/high16 v8, 0x42100000    # 36.0f

    const/high16 v1, 0x41800000    # 16.0f

    const/4 v7, -0x2

    .line 549
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 550
    const/16 v0, 0x10

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 551
    if-eqz p1, :cond_c1

    const/high16 v0, 0x40c00000    # 6.0f

    :goto_15
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {v6, v0, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 552
    const/16 v0, 0x18

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    invoke-virtual {p0, v0, p3, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->glass(IZI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 553
    if-eqz p1, :cond_5d

    .line 554
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/isaigu/gymapp/bean/TrainUser;->iconUrl:Ljava/lang/String;

    iget-wide v4, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-direct/range {v0 .. v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 556
    :cond_5d
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p3, :cond_c4

    const-string v0, "\u2713 "

    :goto_68
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41700000    # 15.0f

    if-eqz p3, :cond_c7

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    :goto_7c
    invoke-static {v1, v2, v3, v0, p3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 557
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 558
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 559
    const/high16 v1, 0x43160000    # 150.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 560
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 561
    if-eqz p1, :cond_a1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 562
    :cond_a1
    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 563
    invoke-virtual {v6, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 564
    invoke-static {v6}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 565
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42400000    # 48.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-direct {v0, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 566
    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 567
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 568
    return-object v6

    :cond_c1
    move v0, v1

    .line 551
    goto/16 :goto_15

    .line 556
    :cond_c4
    const-string v0, ""

    goto :goto_68

    :cond_c7
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    goto :goto_7c
.end method

.method pickClient(Lcom/isaigu/gymapp/bean/TrainUser;)V
    .registers 11

    .prologue
    const/4 v8, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 748
    iput-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientSheet:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 749
    iput-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    .line 750
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_71

    if-eqz p1, :cond_71

    iget-wide v4, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v4, v6

    if-nez v0, :cond_71

    move v3, v1

    .line 751
    :goto_16
    if-nez p1, :cond_76

    .line 752
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    .line 753
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->guestFemale:Z

    if-eqz v0, :cond_73

    const-string v0, "\u0413\u043e\u0441\u0442"

    :goto_22
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    .line 754
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->guestFemale:Z

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    .line 755
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->age:I

    .line 762
    :goto_2b
    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    .line 763
    if-nez v3, :cond_3d

    .line 764
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->ongoing(J)Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    move-result-object v0

    .line 765
    if-eqz v0, :cond_3b

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 766
    :cond_3b
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    .line 768
    :cond_3d
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_4d

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-boolean v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->fits(Lcom/isaigu/gymapp/bodytech/DwModel$Program;Z)Z

    move-result v0

    if-nez v0, :cond_4d

    iput-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 769
    :cond_4d
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->age:I

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->forAge(Lcom/isaigu/gymapp/bodytech/DwModel$Program;I)Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 770
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    if-nez v0, :cond_92

    .line 772
    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/DwModel;->forSex(Z)Ljava/util/List;

    move-result-object v0

    .line 773
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_92

    .line 774
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 775
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    .line 780
    :goto_70
    return-void

    :cond_71
    move v3, v2

    .line 750
    goto :goto_16

    .line 753
    :cond_73
    const-string v0, "\u0413\u043e\u0441\u0442 \u00b7 \u043c\u044a\u0436"

    goto :goto_22

    .line 757
    :cond_76
    iget-wide v4, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iput-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    .line 758
    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    .line 759
    iget-object v0, p1, Lcom/isaigu/gymapp/bean/TrainUser;->gender:Lcom/isaigu/gymapp/bean/Gender;

    sget-object v4, Lcom/isaigu/gymapp/bean/Gender;->Male:Lcom/isaigu/gymapp/bean/Gender;

    if-eq v0, v4, :cond_90

    move v0, v1

    :goto_87
    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    .line 760
    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->ageOf(Lcom/isaigu/gymapp/bean/TrainUser;)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->age:I

    goto :goto_2b

    :cond_90
    move v0, v2

    .line 759
    goto :goto_87

    .line 779
    :cond_92
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_70
.end method

.method pill(Ljava/lang/String;ZI)Landroid/widget/TextView;
    .registers 10

    .prologue
    const/high16 v4, 0x41800000    # 16.0f

    const/high16 v5, 0x41b00000    # 22.0f

    const/4 v3, 0x0

    .line 1176
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v2, 0x41600000    # 14.0f

    if-eqz p2, :cond_43

    const/4 v0, -0x1

    :goto_c
    invoke-static {v1, p1, v2, v0, p2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1177
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1178
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v1, v0, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1179
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1180
    if-eqz p2, :cond_48

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p3, v0, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 1181
    :goto_2f
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    int-to-float v3, v3

    .line 1180
    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1182
    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 1183
    return-object v1

    .line 1176
    :cond_43
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_c

    .line 1181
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

    .line 1021
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->card()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1022
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1023
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1024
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

    .line 1026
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

    .line 1027
    const v3, 0x3df5c28f    # 0.12f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1028
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1029
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1030
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    .line 1031
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->fillStrip(Lcom/isaigu/gymapp/bodytech/DwArt$Strip;Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V

    .line 1032
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v4, 0x42180000    # 38.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1033
    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1034
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1035
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v4, v4, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v2

    .line 1036
    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-lez v0, :cond_15b

    if-lez v2, :cond_15b

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-lt v2, v0, :cond_138

    const-string v0, "\u041a\u0443\u0440\u0441\u044a\u0442 \u0435 \u043c\u0438\u043d\u0430\u0442 \u00b7 \u043f\u043e\u0434\u0434\u0440\u044a\u0436\u043a\u0430"

    .line 1038
    :goto_ac
    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-lez v3, :cond_106

    if-lez v2, :cond_106

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-ge v2, v3, :cond_106

    .line 1039
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1040
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1041
    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v3, v8, v4, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1042
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCol()I

    move-result v5

    invoke-virtual {p0, v2, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->courseDots(III)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1043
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

    .line 1044
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1046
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

    .line 1047
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v0, v8, v2, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1048
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1049
    return-object v1

    .line 1036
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

    .line 1037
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

    .line 1119
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->card()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1120
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppWeeks(J)I

    move-result v5

    .line 1121
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppCsection(J)Z

    move-result v6

    .line 1122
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

    .line 1123
    :goto_3d
    const/high16 v7, 0x41800000    # 16.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    .line 1122
    invoke-static {v2, v0, v7, v8, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1124
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v2, "\u041e\u0442 6-\u0430\u0442\u0430 \u0441\u0435\u0434\u043c\u0438\u0446\u0430 \u0438 \u0441 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 \u043e\u0442 \u043b\u0435\u043a\u0430\u0440; \u0441\u043b\u0435\u0434 \u0441\u0435\u043a\u0446\u0438\u043e \u043a\u043e\u0440\u0435\u043c\u044a\u0442 \u2014 \u043e\u0442 12-\u0430\u0442\u0430."

    const/high16 v7, 0x41400000    # 12.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v0, v2, v7, v8, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1126
    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/high16 v7, 0x41200000    # 10.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-virtual {v0, v1, v2, v1, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1127
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1128
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 1129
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

    .line 1130
    new-array v9, v9, [I

    fill-array-data v9, :array_10e

    move v0, v1

    .line 1131
    :goto_8a
    array-length v2, v8

    if-ge v0, v2, :cond_cd

    .line 1132
    if-ltz v5, :cond_cb

    invoke-static {v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->bucket(I)I

    move-result v2

    if-ne v2, v0, :cond_cb

    move v2, v3

    .line 1133
    :goto_96
    aget-object v10, v8, v0

    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v11, v11, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    invoke-virtual {p0, v10, v2, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v2

    .line 1134
    new-instance v10, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v11, 0x12

    aget v12, v9, v0

    invoke-direct {v10, p0, v11, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1135
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v11

    invoke-direct {v10, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1136
    const/high16 v11, 0x41000000    # 8.0f

    invoke-virtual {p0, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1137
    invoke-virtual {v7, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1131
    add-int/lit8 v0, v0, 0x1

    goto :goto_8a

    .line 1122
    :cond_c3
    const-string v0, ""

    goto/16 :goto_35

    .line 1123
    :cond_c7
    const-string v0, "\u041a\u043e\u0433\u0430 \u0431\u0435\u0448\u0435 \u0440\u0430\u0436\u0434\u0430\u043d\u0435\u0442\u043e?"

    goto/16 :goto_3d

    :cond_cb
    move v2, v1

    .line 1132
    goto :goto_96

    .line 1139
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

    .line 1140
    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v5, 0x13

    if-eqz v6, :cond_10b

    :goto_f2
    invoke-direct {v2, p0, v5, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1141
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v1, v14, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1142
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1143
    return-object v4

    .line 1139
    :cond_108
    const-string v0, ""

    goto :goto_d6

    :cond_10b
    move v1, v3

    .line 1140
    goto :goto_f2

    .line 1130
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
    .line 855
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-ne v0, p1, :cond_12e

    const/4 v0, 0x1

    .line 856
    :goto_5
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v3, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 857
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 858
    const/16 v1, 0x10

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 859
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

    .line 860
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

    .line 861
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x7

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->indexOf(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)I

    move-result v5

    invoke-direct {v1, p0, v2, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 862
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 863
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget v5, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->glyph:I

    iget v6, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    invoke-direct {v1, v2, v5, v6}, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;-><init>(Landroid/content/Context;II)V

    .line 864
    iput-boolean v0, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->solid:Z

    .line 865
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42580000    # 54.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/high16 v6, 0x42580000    # 54.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 866
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 867
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 868
    const/16 v1, 0x50

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 869
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v6, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->name:Ljava/lang/String;

    const/high16 v7, 0x41880000    # 17.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v9, 0x1

    invoke-static {v1, v6, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 870
    const/4 v6, 0x1

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 871
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 872
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 873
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

    .line 875
    const v1, 0x3df5c28f    # 0.12f

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 876
    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x40000000    # 2.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-virtual {v6, v1, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 877
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 878
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 879
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->result:Ljava/lang/String;

    const/high16 v7, 0x41500000    # 13.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    const/4 v9, 0x0

    invoke-static {v1, v2, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 880
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 881
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 882
    const/4 v2, 0x0

    const/high16 v7, 0x40800000    # 4.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    const/4 v8, 0x0

    const/high16 v9, 0x40800000    # 4.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-virtual {v1, v2, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 883
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 884
    const-string v1, ""

    .line 885
    const/4 v2, 0x0

    :goto_122
    const/4 v7, 0x5

    if-ge v2, v7, :cond_158

    .line 886
    iget-object v7, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->zones:[Z

    aget-boolean v7, v7, v2

    if-nez v7, :cond_133

    .line 885
    :goto_12b
    add-int/lit8 v2, v2, 0x1

    goto :goto_122

    .line 855
    :cond_12e
    const/4 v0, 0x0

    goto/16 :goto_5

    .line 873
    :cond_131
    const/4 v1, 0x0

    goto :goto_cd

    .line 887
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

    .line 889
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

    .line 890
    iget-wide v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v10, 0x0

    cmp-long v2, v8, v10

    if-lez v2, :cond_1a8

    .line 891
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v7, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v2, v8, v9, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v2

    .line 892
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

    .line 894
    :cond_1a8
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v7, 0x41400000    # 12.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    const/4 v9, 0x0

    invoke-static {v2, v1, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 895
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 896
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 897
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 898
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 899
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 900
    invoke-virtual {v4, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 901
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v5, -0x1

    invoke-direct {v1, v2, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 902
    if-eqz v0, :cond_258

    .line 903
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "i"

    const/high16 v2, 0x41600000    # 14.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v5, 0x1

    invoke-static {v0, v1, v2, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 904
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 905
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

    .line 906
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v2, 0x8

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->indexOf(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)I

    move-result v4

    invoke-direct {v0, p0, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 907
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/16 v5, 0x35

    invoke-direct {v0, v2, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 908
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 909
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 910
    invoke-virtual {v3, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 911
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

    .line 913
    :cond_258
    return-object v3

    .line 892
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

    .line 905
    :cond_274
    const v0, 0x1a0b2348

    goto :goto_1fe
.end method

.method programInfo(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V
    .registers 11

    .prologue
    .line 1819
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

    .line 1820
    const-string v0, "\u0417\u0430 \u043a\u043e\u0433\u043e"

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->forWhom:Ljava/lang/String;

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1821
    const-string v0, "\u041a\u0430\u043a \u0434\u0435\u0439\u0441\u0442\u0432\u0430"

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->how:Ljava/lang/String;

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1822
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1823
    iget-object v3, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v4, v3

    const/4 v0, 0x0

    :goto_3c
    if-ge v0, v4, :cond_8e

    aget-object v5, v3, v0

    .line 1824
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

    .line 1825
    invoke-virtual {v5}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v5

    iget-object v7, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->zones:[Z

    invoke-static {v7}, Lcom/isaigu/gymapp/bodytech/DwModel;->turns([Z)I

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

    .line 1823
    add-int/lit8 v0, v0, 0x1

    goto :goto_3c

    .line 1827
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

    .line 1828
    const-string v0, "\u041a\u0430\u043a\u0432\u043e \u0435 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e"

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->evidence:Ljava/lang/String;

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1829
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

    .line 1830
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 1831
    return-void
.end method

.method reshow(Landroid/app/Activity;)V
    .registers 4

    .prologue
    .line 208
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 214
    :goto_c
    return-void

    .line 209
    :cond_d
    if-eqz p1, :cond_11

    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    .line 210
    :cond_11
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->show()V
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_14} :catch_15

    goto :goto_c

    .line 211
    :catch_15
    move-exception v0

    .line 212
    const-string v1, "DwScreen.reshow"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c
.end method

.method round(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 8

    .prologue
    const/high16 v5, 0x41b00000    # 22.0f

    .line 391
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41880000    # 17.0f

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v3, 0x1

    invoke-static {v0, p1, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 392
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 393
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

    .line 394
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 395
    return-object v0
.end method

.method service()V
    .registers 4

    .prologue
    const/4 v2, 0x1

    .line 258
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_14

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v2, :cond_13

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_14

    .line 267
    :cond_13
    :goto_13
    return-void

    .line 259
    :cond_14
    sput-boolean v2, Lcom/isaigu/gymapp/widget/XemsDwMode;->service:Z

    .line 261
    :try_start_16
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "\u0421\u0435\u0440\u0432\u0438\u0437\u0435\u043d \u0440\u0435\u0436\u0438\u043c \u2014 \u0446\u044f\u043b\u043e\u0442\u043e \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0434\u043e \u0440\u0435\u0441\u0442\u0430\u0440\u0442"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_22} :catch_2f

    .line 264
    :goto_22
    sget-object v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->onChange:Ljava/lang/Runnable;

    .line 265
    if-eqz v0, :cond_2b

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 266
    :cond_2b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->close()V

    goto :goto_13

    .line 262
    :catch_2f
    move-exception v0

    goto :goto_22
.end method

.method sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 1853
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v2, 0x41700000    # 15.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v4, 0x1

    invoke-static {v0, p2, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 1854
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

    .line 1855
    iget-object v0, p1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1856
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v2, 0x41600000    # 14.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, p3, v2, v3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1857
    const/high16 v1, 0x40400000    # 3.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1858
    iget-object v1, p1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1859
    return-void

    .line 1854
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

    .line 172
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const v2, 0x103000a

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    .line 173
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 174
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 175
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 177
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 178
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    .line 179
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 180
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42700000    # 60.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->content:Landroid/widget/FrameLayout;

    .line 182
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v6, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 183
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 184
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 185
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    .line 187
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 188
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42800000    # 64.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 191
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 192
    if-eqz v0, :cond_ce

    .line 193
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->bgTop:I

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 194
    invoke-virtual {v0, v6, v6}, Landroid/view/Window;->setLayout(II)V

    .line 196
    :cond_ce
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0, v8}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 197
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 198
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 199
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildHeader()V

    .line 200
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 201
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsFullscreen;->showDialog(Landroid/app/Dialog;)V

    .line 202
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 203
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 204
    return-void
.end method

.method showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V
    .registers 4

    .prologue
    .line 1862
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const v1, 0x3f666666    # 0.9f

    invoke-static {v0, p1, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->fitHeight(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;F)V

    .line 1863
    iget-object v0, p1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsFullscreen;->showDialog(Landroid/app/Dialog;)V

    .line 1864
    return-void
.end method

.method startRun()V
    .registers 5

    .prologue
    .line 1227
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 1228
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->blocker()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 1229
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 1238
    :goto_d
    return-void

    .line 1232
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

    .line 1233
    :cond_27
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    .line 1234
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    const/4 v1, 0x1

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->wave:I

    .line 1235
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->smooth()Z

    move-result v1

    iput-boolean v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    .line 1236
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->start()V

    .line 1237
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_d
.end method

.method status(J)Ljava/lang/String;
    .registers 10

    .prologue
    .line 691
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwStore;->last(J)Lcom/isaigu/gymapp/bodytech/DwStore$Entry;

    move-result-object v0

    .line 692
    if-nez v0, :cond_b

    const-string v0, "\u041d\u043e\u0432 \u0432 Deep Wave"

    .line 699
    :cond_a
    :goto_a
    return-object v0

    .line 693
    :cond_b
    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->prog:Ljava/lang/String;

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwModel;->byId(Ljava/lang/String;)Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    move-result-object v0

    .line 694
    if-nez v0, :cond_16

    const-string v0, "Deep Wave"

    goto :goto_a

    .line 695
    :cond_16
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v1, p1, p2, v2}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v1

    .line 696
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

    .line 697
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v1, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwStore;->readyAt(J)J

    move-result-wide v2

    .line 698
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

    .line 696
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

    .line 1454
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v2, 0x41c00000    # 24.0f

    if-lez p3, :cond_3b

    const/4 v0, -0x1

    :goto_c
    const/4 v3, 0x1

    invoke-static {v1, p1, v2, v0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1455
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1456
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 1457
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

    .line 1459
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Step;

    invoke-direct {v0, p0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Step;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;I)V

    invoke-static {v1, v0, p3}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 1460
    return-object v1

    .line 1454
    :cond_3b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_c

    .line 1458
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

    .line 1882
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 1884
    const/4 v0, -0x1

    .line 1885
    packed-switch p2, :pswitch_data_7a

    .line 1900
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

    .line 1901
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    .line 1904
    :goto_28
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1905
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1906
    return-void

    .line 1887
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

    .line 1890
    :pswitch_4c
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    goto :goto_28

    .line 1893
    :pswitch_5a
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->danger:I

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    goto :goto_28

    .line 1896
    :pswitch_68
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 1897
    const v0, -0xe4ed00

    .line 1898
    goto :goto_28

    .line 1885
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
    .line 482
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41600000    # 14.0f

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    const/4 v3, 0x0

    invoke-static {v0, p1, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 483
    const/4 v1, 0x0

    const v2, 0x3f933333    # 1.15f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 484
    return-object v0
.end method

.method tile(Lcom/isaigu/gymapp/bean/TrainUser;I)Landroid/view/View;
    .registers 13

    .prologue
    const/4 v5, 0x4

    const/high16 v9, 0x42500000    # 52.0f

    const/high16 v4, 0x41600000    # 14.0f

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 663
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_d0

    iget-wide v0, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_d0

    move v0, v6

    .line 664
    :goto_14
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 665
    const/16 v1, 0x10

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 666
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v8, v1, v7, v2, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 667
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

    .line 668
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientSheet:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    if-eqz v0, :cond_d3

    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientSheet:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    invoke-direct {v0, p0, v1, v5, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;Lcom/isaigu/gymapp/widget/XemsUi$Shell;II)V

    :goto_50
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 670
    invoke-static {v8}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 671
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/isaigu/gymapp/bean/TrainUser;->iconUrl:Ljava/lang/String;

    iget-wide v4, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-direct/range {v0 .. v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    .line 672
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 673
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 674
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41800000    # 16.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v1, v2, v3, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 675
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 676
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 677
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 678
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-wide v2, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-virtual {p0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->status(J)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41500000    # 13.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v1, v2, v3, v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 679
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 680
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 681
    const/high16 v2, 0x40a00000    # 5.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v1, v7, v2, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 682
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 683
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v7, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 684
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 685
    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 686
    return-object v8

    :cond_d0
    move v0, v7

    .line 663
    goto/16 :goto_14

    .line 669
    :cond_d3
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    invoke-direct {v0, p0, v5, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    goto/16 :goto_50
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

    .line 642
    const/4 v0, 0x0

    move v4, v2

    .line 643
    :goto_9
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_64

    .line 644
    rem-int/lit8 v1, v4, 0x3

    if-nez v1, :cond_8e

    .line 645
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 646
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    if-nez v4, :cond_61

    move v0, v2

    :goto_1e
    invoke-static {v3, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v3, v1

    .line 648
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

    .line 649
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-direct {v5, v2, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 650
    rem-int/lit8 v1, v4, 0x3

    if-lez v1, :cond_4b

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 651
    :cond_4b
    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->tile(Lcom/isaigu/gymapp/bean/TrainUser;I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v3, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 643
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    move-object v0, v3

    goto :goto_9

    .line 646
    :cond_61
    const/16 v0, 0xa

    goto :goto_1e

    .line 653
    :cond_64
    if-eqz v0, :cond_8d

    .line 654
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    rem-int/lit8 v1, v1, 0x3

    :goto_6c
    if-lez v1, :cond_8d

    const/4 v3, 0x3

    if-ge v1, v3, :cond_8d

    .line 655
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 656
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 657
    new-instance v4, Landroid/view/View;

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 654
    add-int/lit8 v1, v1, 0x1

    goto :goto_6c

    .line 660
    :cond_8d
    return-void

    :cond_8e
    move-object v3, v0

    goto :goto_26
.end method

.method title(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 6

    .prologue
    .line 478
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

    .line 1220
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwRun;->load(Lcom/isaigu/gymapp/bodytech/DwModel$Program;J)V

    .line 1221
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->whoName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->who:Ljava/lang/String;

    move v0, v1

    .line 1222
    :goto_13
    const/4 v2, 0x5

    if-ge v0, v2, :cond_25

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_22

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aput-boolean v1, v2, v0

    :cond_22
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    .line 1223
    :cond_25
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 1224
    return-void
.end method

.method toggleZone(I)V
    .registers 7

    .prologue
    const/4 v4, 0x2

    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 1201
    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-ne v2, v4, :cond_22

    .line 1202
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_e

    .line 1211
    :cond_d
    :goto_d
    return-void

    .line 1203
    :cond_e
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v3, v3, p1

    if-nez v3, :cond_20

    :goto_1a
    aput-boolean v0, v2, p1

    .line 1204
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_d

    :cond_20
    move v0, v1

    .line 1203
    goto :goto_1a

    .line 1205
    :cond_22
    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_d

    .line 1206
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

    .line 1207
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v2, v2, p1

    if-eqz v2, :cond_4b

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneCount()I

    move-result v2

    if-eq v2, v0, :cond_d

    .line 1208
    :cond_4b
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v3, v3, p1

    if-nez v3, :cond_5d

    :goto_57
    aput-boolean v0, v2, p1

    .line 1209
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto :goto_d

    :cond_5d
    move v0, v1

    .line 1208
    goto :goto_57
.end method

.method updateHeader()V
    .registers 16

    .prologue
    const/high16 v14, 0x41800000    # 16.0f

    const/4 v13, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 399
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 400
    new-array v9, v1, [Ljava/lang/String;

    const-string v0, "\u041a\u043b\u0438\u0435\u043d\u0442 \u0438 \u0446\u0435\u043b"

    aput-object v0, v9, v3

    const-string v0, "\u0417\u043e\u043d\u0438 \u0438 \u0441\u0442\u0430\u0440\u0442"

    aput-object v0, v9, v2

    .line 401
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-le v0, v1, :cond_b3

    move v0, v1

    :goto_1a
    move v8, v3

    .line 402
    :goto_1b
    if-ge v8, v1, :cond_ef

    .line 403
    if-ne v8, v0, :cond_bd

    move v7, v2

    :goto_20
    if-ge v8, v0, :cond_c0

    move v4, v2

    .line 404
    :goto_23
    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v4, :cond_c3

    const-string v5, "\u2713  "

    :goto_2e
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v6, v9, v8

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/high16 v12, 0x41600000    # 14.0f

    .line 405
    if-eqz v7, :cond_da

    const/4 v5, -0x1

    move v6, v5

    :goto_42
    if-nez v7, :cond_46

    if-eqz v4, :cond_ea

    :cond_46
    move v5, v2

    .line 404
    :goto_47
    invoke-static {v10, v11, v12, v6, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 406
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 407
    invoke-virtual {p0, v14}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-virtual {p0, v14}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    invoke-virtual {v5, v6, v3, v10, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 408
    if-eqz v7, :cond_7f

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

    .line 409
    :cond_7f
    if-eqz v4, :cond_93

    iget v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-ge v4, v13, :cond_93

    .line 410
    new-instance v6, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    if-nez v8, :cond_ed

    move v4, v2

    :goto_8a
    invoke-direct {v6, p0, v13, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 411
    invoke-static {v5}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 413
    :cond_93
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x42100000    # 36.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 414
    if-lez v8, :cond_a9

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 415
    :cond_a9
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 402
    add-int/lit8 v4, v8, 0x1

    move v8, v4

    goto/16 :goto_1b

    .line 401
    :cond_b3
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-lt v0, v1, :cond_ba

    move v0, v2

    goto/16 :goto_1a

    :cond_ba
    move v0, v3

    goto/16 :goto_1a

    :cond_bd
    move v7, v3

    .line 403
    goto/16 :goto_20

    :cond_c0
    move v4, v3

    goto/16 :goto_23

    .line 404
    :cond_c3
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

    goto/16 :goto_2e

    .line 405
    :cond_da
    if-eqz v4, :cond_e3

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    move v6, v5

    goto/16 :goto_42

    :cond_e3
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    move v6, v5

    goto/16 :goto_42

    :cond_ea
    move v5, v3

    goto/16 :goto_47

    :cond_ed
    move v4, v1

    .line 410
    goto :goto_8a

    .line 417
    :cond_ef
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-lt v0, v13, :cond_12f

    const/16 v0, 0x8

    :goto_f7
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 418
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_131

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u25cf  "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_115
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 419
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_134

    move v0, v3

    :goto_11f
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 420
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-ge v1, v13, :cond_137

    :goto_128
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 421
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 422
    return-void

    :cond_12f
    move v0, v3

    .line 417
    goto :goto_f7

    .line 418
    :cond_131
    const-string v0, ""

    goto :goto_115

    .line 419
    :cond_134
    const/16 v0, 0x8

    goto :goto_11f

    :cond_137
    move v2, v3

    .line 420
    goto :goto_128
.end method

.method updateRun()V
    .registers 12

    .prologue
    .line 1472
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_9

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    if-nez v0, :cond_a

    .line 1572
    :cond_9
    :goto_9
    return-void

    .line 1473
    :cond_a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_16

    .line 1474
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_9

    .line 1477
    :cond_16
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-nez v0, :cond_21

    .line 1478
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_9

    .line 1481
    :cond_21
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->kind()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v10

    .line 1482
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v2

    .line 1483
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-wide v4, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iput-wide v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->elapsed:D

    .line 1484
    const/4 v1, 0x0

    .line 1485
    const/4 v0, 0x0

    :goto_37
    const/4 v4, 0x5

    if-ge v0, v4, :cond_47

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v4, v4, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v4, v4, v0

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_37

    .line 1486
    :cond_47
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->live:F

    .line 1487
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget v1, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->liveColor:I

    .line 1488
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->minutes:[I

    .line 1489
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->invalidate()V

    .line 1490
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-wide v4, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    sub-double v4, v2, v4

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->clock(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1491
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_1bb

    const-string v0, "\u041f\u0410\u0423\u0417\u0410"

    :goto_78
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1492
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1d4

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    :goto_88
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1493
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_1da

    const-string v0, "\u0421\u0442\u0430\u0440\u0442\u2026"

    :goto_95
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1494
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    iget v2, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_1de

    const/high16 v0, 0x3e800000    # 0.25f

    :goto_a8
    invoke-static {v2, v3, v0}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1495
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

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/DwModel;->turns([Z)I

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

    .line 1496
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    iget-object v1, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->feel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1497
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->rhythm:Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

    if-eqz v0, :cond_135

    .line 1498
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

    if-ne v8, v9, :cond_1e3

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-ltz v8, :cond_1e3

    const/4 v8, 0x1

    :goto_130
    iget-boolean v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual/range {v0 .. v9}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;->set(I[ZZDDZZ)V

    .line 1501
    :cond_135
    iget-boolean v0, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->cue:Z

    if-eqz v0, :cond_1fd

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1fd

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-ltz v0, :cond_1fd

    .line 1502
    iget v0, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/DwRun;->inPhase()D

    move-result-wide v2

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    invoke-static {v0, v2, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwModel;->squeeze(IDZ)Z

    move-result v1

    .line 1503
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v1, :cond_1e6

    const-string v0, "\u0421\u0422\u0415\u0413\u041d\u0418  "

    :goto_161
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

    .line 1504
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    if-eqz v1, :cond_1ea

    iget v0, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    :goto_186
    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v0, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1505
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    if-eqz v1, :cond_1f8

    const/4 v0, -0x1

    :goto_19b
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1506
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1510
    :goto_1a4
    const/4 v0, 0x0

    move v4, v0

    :goto_1a6
    const/4 v0, 0x5

    if-ge v4, v0, :cond_427

    .line 1511
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v0, v0, v4

    if-eqz v0, :cond_1b7

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, v4

    if-nez v0, :cond_205

    .line 1510
    :cond_1b7
    :goto_1b7
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_1a6

    .line 1491
    :cond_1bb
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

    .line 1492
    :cond_1d4
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    goto/16 :goto_88

    .line 1493
    :cond_1da
    iget-object v0, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->name:Ljava/lang/String;

    goto/16 :goto_95

    .line 1494
    :cond_1de
    const v0, 0x3eb33333    # 0.35f

    goto/16 :goto_a8

    .line 1498
    :cond_1e3
    const/4 v8, 0x0

    goto/16 :goto_130

    .line 1503
    :cond_1e6
    const-string v0, "\u041e\u0422\u041f\u0423\u0421\u041d\u0418  "

    goto/16 :goto_161

    .line 1504
    :cond_1ea
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_1f4

    const v0, 0x33ffffff

    goto :goto_186

    :cond_1f4
    const v0, 0x330b2348

    goto :goto_186

    .line 1505
    :cond_1f8
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_19b

    .line 1508
    :cond_1fd
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1a4

    .line 1512
    :cond_205
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v5, v0, v4

    .line 1513
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v0, v0, v4

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCol()I

    move-result v1

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->color:I

    .line 1514
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v0, v0, v4

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v1, v1, v4

    int-to-float v1, v1

    const/high16 v2, 0x42700000    # 60.0f

    div-float/2addr v1, v2

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->level:F

    .line 1515
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v1, v0, v4

    if-eqz v5, :cond_38f

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v0, v0, v4

    :goto_231
    iput v0, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->live:F

    .line 1516
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v0, v0, v4

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->invalidate()V

    .line 1517
    invoke-static {v4}, Lcom/isaigu/gymapp/bodytech/DwRun;->hasChannel(I)Z

    move-result v0

    if-eqz v0, :cond_392

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, v4

    if-eqz v0, :cond_392

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_392

    const/4 v0, 0x1

    move v1, v0

    .line 1518
    :goto_250
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownOn:[I

    aget v2, v0, v4

    if-eqz v5, :cond_396

    const/4 v0, 0x1

    :goto_257
    if-eq v2, v0, :cond_2a3

    .line 1520
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownOn:[I

    if-eqz v5, :cond_399

    const/4 v0, 0x1

    :goto_25e
    aput v0, v2, v4

    .line 1521
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneBtns:[Landroid/view/View;

    aget-object v2, v0, v4

    if-eqz v5, :cond_39c

    const/4 v0, 0x0

    :goto_267
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1522
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v2, v0, v4

    if-eqz v5, :cond_3a0

    const/4 v0, 0x0

    :goto_271
    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->setVisibility(I)V

    .line 1523
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v0, v0, v4

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 1524
    const/4 v2, -0x2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 1525
    const/4 v2, 0x0

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1526
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v2, v2, v4

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1527
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    aget-object v2, v0, v4

    if-eqz v5, :cond_3a4

    const/4 v0, 0x0

    invoke-static {v4, v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->channels(IZ)Ljava/lang/String;

    move-result-object v0

    :goto_296
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1529
    if-eqz v5, :cond_3ba

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v0, v0, v4

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1532
    :cond_2a3
    :goto_2a3
    if-eqz v5, :cond_306

    .line 1534
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v0, v0, v4

    const v2, 0x3ca3d70a    # 0.02f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_3cc

    const/4 v0, 0x1

    :goto_2b3
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->twitch:[F

    aget v2, v2, v4

    const v3, 0x3ca3d70a    # 0.02f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_3cf

    const/4 v2, 0x1

    .line 1535
    :goto_2c1
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    aget-object v6, v3, v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_3d2

    const-string v3, "\u25cf  \u0440\u0430\u0431\u043e\u0442\u0438 \u0441\u0435\u0433\u0430"

    :goto_2ce
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "  \u00b7  "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v7, 0x0

    .line 1536
    invoke-static {v4, v7}, Lcom/isaigu/gymapp/bodytech/DwRun;->channels(IZ)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1535
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1537
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    aget-object v3, v3, v4

    if-nez v0, :cond_2f0

    if-eqz v2, :cond_3e1

    :cond_2f0
    iget v2, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_3dc

    const v0, 0x3e4ccccd    # 0.2f

    :goto_2ff
    invoke-static {v2, v6, v0}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v0

    :goto_303
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1539
    :cond_306
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v2, v0, v4

    if-eqz v5, :cond_3e7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "%"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_325
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1540
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v2, v0, v4

    if-eqz v5, :cond_3f1

    const/high16 v0, 0x41f00000    # 30.0f

    :goto_330
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1541
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v2, v0, v4

    if-eqz v5, :cond_3f5

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    :goto_33d
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1542
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v2, v0, v4

    if-eqz v5, :cond_401

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_348
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1543
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v1, v0, v4

    if-eqz v5, :cond_40c

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v0, v0, v4

    const v2, 0x3d4ccccd    # 0.05f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_40c

    .line 1544
    iget v0, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    const/high16 v2, 0x41a00000    # 20.0f

    const/high16 v3, 0x42400000    # 48.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v5, v5, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v5, v5, v4

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    float-to-int v2, v2

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v0

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget v3, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    const/16 v5, 0x99

    .line 1545
    invoke-static {v3, v5}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v3

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    .line 1544
    invoke-static {v0, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 1543
    :goto_38a
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_1b7

    .line 1515
    :cond_38f
    const/4 v0, 0x0

    goto/16 :goto_231

    .line 1517
    :cond_392
    const/4 v0, 0x0

    move v1, v0

    goto/16 :goto_250

    .line 1518
    :cond_396
    const/4 v0, 0x0

    goto/16 :goto_257

    .line 1520
    :cond_399
    const/4 v0, 0x0

    goto/16 :goto_25e

    .line 1521
    :cond_39c
    const/16 v0, 0x8

    goto/16 :goto_267

    .line 1522
    :cond_3a0
    const/16 v0, 0x8

    goto/16 :goto_271

    .line 1527
    :cond_3a4
    if-eqz v1, :cond_3aa

    const-string v0, "\u0438\u0437\u043a\u043b\u044e\u0447\u0435\u043d\u0430 \u00b7 \u0434\u043e\u043a\u043e\u0441\u043d\u0438, \u0437\u0430 \u0434\u0430 \u044f \u0432\u043a\u043b\u044e\u0447\u0438\u0448"

    goto/16 :goto_296

    .line 1528
    :cond_3aa
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, v4

    if-eqz v0, :cond_3b6

    const-string v0, "\u043d\u044f\u043c\u0430 \u043a\u0430\u043d\u0430\u043b"

    goto/16 :goto_296

    :cond_3b6
    const-string v0, "\u043d\u0435 \u0435 \u0432 \u0442\u0430\u0437\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430"

    goto/16 :goto_296

    .line 1530
    :cond_3ba
    if-eqz v1, :cond_2a3

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v0, v0, v4

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v3, 0xa

    invoke-direct {v2, p0, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto/16 :goto_2a3

    .line 1534
    :cond_3cc
    const/4 v0, 0x0

    goto/16 :goto_2b3

    :cond_3cf
    const/4 v2, 0x0

    goto/16 :goto_2c1

    .line 1535
    :cond_3d2
    if-eqz v2, :cond_3d8

    const-string v3, "\u25cf  \u043c\u0430\u0441\u0430\u0436 \u0432 \u043f\u0430\u0443\u0437\u0430\u0442\u0430"

    goto/16 :goto_2ce

    :cond_3d8
    const-string v3, "\u043f\u043e\u0447\u0438\u0432\u0430"

    goto/16 :goto_2ce

    .line 1537
    :cond_3dc
    const v0, 0x3ecccccd    # 0.4f

    goto/16 :goto_2ff

    :cond_3e1
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    goto/16 :goto_303

    .line 1539
    :cond_3e7
    if-eqz v1, :cond_3ed

    const-string v0, "+"

    goto/16 :goto_325

    :cond_3ed
    const-string v0, ""

    goto/16 :goto_325

    .line 1540
    :cond_3f1
    const/high16 v0, 0x41b00000    # 22.0f

    goto/16 :goto_330

    .line 1541
    :cond_3f5
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/16 v3, 0x99

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v0

    goto/16 :goto_33d

    .line 1542
    :cond_401
    if-eqz v1, :cond_407

    const/high16 v0, 0x3f400000    # 0.75f

    goto/16 :goto_348

    :cond_407
    const v0, 0x3ecccccd    # 0.4f

    goto/16 :goto_348

    .line 1546
    :cond_40c
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-static {v0, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto/16 :goto_38a

    .line 1548
    :cond_427
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-wide v2, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iput-wide v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->elapsed:D

    .line 1549
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 1550
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->invalidate()V

    .line 1551
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_4aa

    const/4 v0, 0x1

    .line 1552
    :goto_444
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_468

    .line 1553
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_4ac

    const-string v1, "\u25b6  \u041f\u0440\u043e\u0434\u044a\u043b\u0436\u0438"

    :goto_44e
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1554
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_4af

    const/4 v1, 0x1

    :goto_456
    invoke-virtual {p0, v2, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->style(Landroid/widget/TextView;I)V

    .line 1555
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    if-eqz v0, :cond_4b1

    const/16 v0, 0xd

    :goto_461
    const/4 v3, 0x0

    invoke-direct {v2, p0, v0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1557
    :cond_468
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_48c

    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_48c

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-lez v0, :cond_48c

    .line 1558
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    .line 1559
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    const-string v1, "\u25a0  \u041a\u0440\u0430\u0439"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1561
    :cond_48c
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    .line 1562
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    if-eqz v0, :cond_4b4

    .line 1563
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1564
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_9

    .line 1551
    :cond_4aa
    const/4 v0, 0x0

    goto :goto_444

    .line 1553
    :cond_4ac
    const-string v1, "\u275a\u275a  \u041f\u0430\u0443\u0437\u0430"

    goto :goto_44e

    .line 1554
    :cond_4af
    const/4 v1, 0x4

    goto :goto_456

    .line 1555
    :cond_4b1
    const/16 v0, 0xc

    goto :goto_461

    .line 1566
    :cond_4b4
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v0

    .line 1567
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

    if-lez v3, :cond_54f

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

    :goto_4fe
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1568
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-ltz v0, :cond_552

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    add-int/lit8 v0, v0, 0x1

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwRun;->n:I

    if-ge v0, v3, :cond_552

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

    :goto_539
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1567
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1569
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_9

    .line 1567
    :cond_54f
    const-string v0, ""

    goto :goto_4fe

    .line 1568
    :cond_552
    const-string v0, ""

    goto :goto_539
.end method

.method updateSuit()V
    .registers 5

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 425
    new-array v2, v0, [I

    .line 426
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/bodytech/BtBridge;->connectedMac(Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    .line 427
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-eqz v3, :cond_1b

    aget v2, v2, v1

    if-ne v2, v0, :cond_1b

    :goto_14
    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->training:Z

    .line 428
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    if-nez v0, :cond_1d

    .line 440
    :goto_1a
    return-void

    :cond_1b
    move v0, v1

    .line 427
    goto :goto_14

    .line 429
    :cond_1d
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-nez v0, :cond_32

    .line 430
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    const-string v1, "\u25cb  \u041d\u044f\u043c\u0430 \u043a\u043e\u0441\u0442\u044e\u043c"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 431
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1a

    .line 432
    :cond_32
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->training:Z

    if-eqz v0, :cond_47

    .line 433
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    const-string v1, "\u25cf  \u041d\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 434
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1a

    .line 436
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

    .line 437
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

    .line 438
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1a

    .line 436
    :cond_80
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    goto :goto_5e
.end method

.method watchSuit()V
    .registers 5

    .prologue
    .line 271
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitWatch:Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 272
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitWatch:Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;

    const/16 v1, 0x384

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;->left:I

    .line 273
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitWatch:Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 274
    return-void
.end method

.method whoName()Ljava/lang/String;
    .registers 7

    .prologue
    .line 704
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    if-nez v0, :cond_f

    :cond_c
    const-string v0, ""

    .line 706
    :goto_e
    return-object v0

    .line 705
    :cond_f
    const/4 v0, 0x0

    move v1, v0

    :goto_11
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_3a

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v2, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_36

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    :cond_36
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_11

    .line 706
    :cond_3a
    const-string v0, ""

    goto :goto_e
.end method

.method zoneCol()I
    .registers 3

    .prologue
    .line 1071
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->zoneColor(ZF)I

    move-result v0

    return v0
.end method

.method zoneControl(I)Landroid/view/View;
    .registers 15

    .prologue
    const/high16 v2, 0x40c00000    # 6.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v11, 0x1

    const/4 v10, -0x1

    const/4 v9, 0x0

    .line 1371
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1372
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v0, :cond_14f

    const/4 v0, 0x6

    :goto_12
    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v1, :cond_153

    const/16 v1, 0x2c

    .line 1373
    :goto_18
    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    int-to-float v5, v0

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-virtual {v3, v4, v5, v6, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1374
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {p0, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-static {v0, v4, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1375
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aput-object v3, v0, p1

    .line 1376
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1377
    const/16 v0, 0x10

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1378
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1379
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    sget-object v6, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v6, v6, p1

    const/high16 v7, 0x41880000    # 17.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v5, v6, v7, v8, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 1380
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1381
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {p1, v9}, Lcom/isaigu/gymapp/bodytech/DwRun;->channels(IZ)Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41300000    # 11.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    invoke-static {v5, v6, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 1382
    const/high16 v6, 0x40000000    # 2.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-virtual {v5, v9, v6, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1383
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1384
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    aput-object v5, v6, p1

    .line 1385
    new-instance v5, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v6, 0xa

    invoke-direct {v5, p0, v6, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1386
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownOn:[I

    aput v10, v5, p1

    .line 1387
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v9, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1389
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 1390
    const/16 v0, 0x10

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1391
    const-string v0, "\u2212"

    invoke-virtual {p0, v0, p1, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->stepBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v7, v1

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    int-to-float v8, v1

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1392
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v8, ""

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v0, :cond_157

    const/high16 v0, 0x41c00000    # 24.0f

    :goto_d9
    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v7, v8, v0, v9, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    aput-object v0, v6, p1

    .line 1393
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v0, v0, p1

    const/16 v6, 0x11

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 1394
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v0, v0, p1

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42a80000    # 84.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1395
    const-string v0, "+"

    invoke-virtual {p0, v0, p1, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->stepBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v7, v1

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    int-to-float v1, v1

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-direct {v6, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1396
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1397
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneBtns:[Landroid/view/View;

    aput-object v5, v0, p1

    .line 1398
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1399
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v1, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    aput-object v1, v0, p1

    .line 1400
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v0, :cond_15a

    const/high16 v0, 0x40a00000    # 5.0f

    :goto_136
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-direct {v1, v10, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1401
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v0, :cond_15c

    :goto_141
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1402
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v0, v0, p1

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1403
    return-object v3

    .line 1372
    :cond_14f
    const/16 v0, 0xa

    goto/16 :goto_12

    :cond_153
    const/16 v1, 0x34

    goto/16 :goto_18

    .line 1392
    :cond_157
    const/high16 v0, 0x41e00000    # 28.0f

    goto :goto_d9

    :cond_15a
    move v0, v2

    .line 1400
    goto :goto_136

    .line 1401
    :cond_15c
    const/high16 v2, 0x41000000    # 8.0f

    goto :goto_141
.end method

.method zoneLock(I)Ljava/lang/String;
    .registers 6

    .prologue
    .line 1060
    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwRun;->hasChannel(I)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "\u043d\u044f\u043c\u0430 \u043a\u0430\u043d\u0430\u043b \u2014 \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u041a\u043e\u0441\u0442\u044e\u043c bodytech"

    .line 1066
    :goto_8
    return-object v0

    .line 1061
    :cond_9
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_14

    const-string v0, "\u043d\u0435 \u0435 \u0437\u0430 \u0442\u0430\u0437\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430"

    goto :goto_8

    .line 1062
    :cond_14
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->postpartum:Z

    if-eqz v0, :cond_37

    if-nez p1, :cond_37

    .line 1063
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppWeeks(J)I

    move-result v0

    .line 1064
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

    .line 1066
    :cond_37
    const/4 v0, 0x0

    goto :goto_8
.end method

.method zoneToggle(I)Landroid/view/View;
    .registers 15

    .prologue
    const/4 v12, 0x2

    const/high16 v11, 0x41880000    # 17.0f

    const/high16 v10, 0x41400000    # 12.0f

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1075
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v4

    .line 1076
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_bf

    if-nez v4, :cond_bf

    move v0, v1

    .line 1077
    :goto_16
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 1078
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    invoke-static {v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->count([Z)I

    move-result v3

    const/4 v6, 0x4

    if-lt v3, v6, :cond_c2

    const/16 v3, 0xc

    .line 1079
    :goto_29
    int-to-float v6, v3

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    int-to-float v3, v3

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    invoke-virtual {v5, v6, v7, v3, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1080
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

    .line 1081
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 1082
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v8, v3, p1

    if-eqz v4, :cond_c6

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    :goto_6e
    invoke-static {v7, v8, v11, v3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 1083
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v2, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1084
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    if-eqz v4, :cond_cb

    const-string v3, "\u2298"

    :goto_83
    if-eqz v0, :cond_d3

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCol()I

    move-result v0

    :goto_89
    invoke-static {v7, v3, v11, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1085
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1086
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1088
    if-eqz v4, :cond_d8

    move-object v0, v4

    .line 1095
    :goto_96
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v1, v0, v10, v3, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1096
    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1097
    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1098
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1099
    if-nez v4, :cond_11d

    .line 1100
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v1, 0xa

    invoke-direct {v0, p0, v1, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1101
    invoke-static {v5}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 1105
    :goto_be
    return-object v5

    :cond_bf
    move v0, v2

    .line 1076
    goto/16 :goto_16

    .line 1078
    :cond_c2
    const/16 v3, 0x10

    goto/16 :goto_29

    .line 1082
    :cond_c6
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_6e

    .line 1084
    :cond_cb
    if-eqz v0, :cond_d0

    const-string v3, "\u2713"

    goto :goto_83

    :cond_d0
    const-string v3, "+"

    goto :goto_83

    :cond_d3
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    goto :goto_89

    .line 1091
    :cond_d8
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->lastLevel(I)I

    move-result v3

    .line 1092
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-eq p1, v1, :cond_e5

    if-ne p1, v12, :cond_117

    :cond_e5
    const-string v0, "\u0431\u0435\u0434\u0440\u043e \u0438 \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435 \u00b7 "

    :goto_e7
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1093
    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwRun;->channels(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-lez v3, :cond_11a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\n\u043c\u0438\u043d\u0430\u043b\u0438\u044f \u043f\u044a\u0442 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " %"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_10e
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_96

    .line 1092
    :cond_117
    const-string v0, ""

    goto :goto_e7

    .line 1093
    :cond_11a
    const-string v0, ""

    goto :goto_10e

    .line 1103
    :cond_11d
    const v0, 0x3f19999a    # 0.6f

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    goto :goto_be
.end method

.method zonesLine()Ljava/lang/String;
    .registers 4

    .prologue
    .line 1053
    const-string v0, ""

    .line 1054
    const/4 v1, 0x0

    :goto_3
    const/4 v2, 0x5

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

    .line 1055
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
