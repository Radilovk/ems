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

.field static final A_CLIENT_PAGE:I = 0x1d

.field static final A_CLOSE:I = 0x1

.field static final A_CONTRA_HIT:I = 0x11

.field static final A_CONTRA_LIST:I = 0x10

.field static final A_CONTRA_OK:I = 0x17

.field static final A_CS:I = 0x13

.field static final A_DEVICES:I = 0x1b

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

.field static final A_SCALE:I = 0x1c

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
    .registers 6

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x5

    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    .line 109
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    .line 113
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    .line 117
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    .line 118
    iput-boolean v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    .line 120
    iput-boolean v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->guestFemale:Z

    .line 123
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    .line 148
    new-array v0, v2, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    .line 149
    new-array v0, v2, [Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    .line 150
    new-array v0, v2, [Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    .line 151
    new-array v0, v2, [Landroid/view/View;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneBtns:[Landroid/view/View;

    .line 152
    new-array v0, v2, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    .line 153
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownOn:[I

    .line 156
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownState:I

    .line 157
    const/4 v0, -0x2

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownCur:I

    .line 281
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitWatch:Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;

    .line 161
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    .line 162
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->init(Landroid/content/Context;)V

    .line 163
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;-><init>(Z)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    .line 164
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-direct {v0, p1}, Lcom/isaigu/gymapp/bodytech/DwStore;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    .line 165
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Refresh;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Refresh;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwRun;-><init>(Lcom/isaigu/gymapp/bodytech/DwStore;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    .line 166
    return-void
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
    .line 723
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 725
    :try_start_5
    invoke-static {}, Lcom/isaigu/gymapp/mgr/DataMgr;->getInstance()Lcom/isaigu/gymapp/mgr/DataMgr;

    move-result-object v0

    .line 726
    if-eqz v0, :cond_14

    iget-object v1, v0, Lcom/isaigu/gymapp/mgr/DataMgr;->trainUsers:Ljava/util/List;

    if-eqz v1, :cond_14

    iget-object v0, v0, Lcom/isaigu/gymapp/mgr/DataMgr;->trainUsers:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 728
    :cond_14
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBridge;->app()Landroid/content/Context;

    move-result-object v0

    .line 729
    if-eqz v0, :cond_45

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->focused(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_45

    .line 730
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_27
    if-ltz v1, :cond_45

    .line 731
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

    .line 730
    :cond_40
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_27

    .line 734
    :catch_44
    move-exception v0

    .line 736
    :cond_45
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$ByName;

    invoke-direct {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen$ByName;-><init>()V

    invoke-static {v2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 737
    return-object v2
.end method

.method static bucket(I)I
    .registers 2

    .prologue
    .line 1168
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
    .line 1595
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v1, v0

    .line 1596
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
    .line 1995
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

    .line 932
    move v0, v1

    :goto_2
    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    array-length v2, v2

    if-ge v0, v2, :cond_11

    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    aget-object v2, v2, v0

    if-ne v2, p0, :cond_e

    .line 933
    :goto_d
    return v0

    .line 932
    :cond_e
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_11
    move v0, v1

    .line 933
    goto :goto_d
.end method

.method static motion(Lcom/isaigu/gymapp/bodytech/DwModel$Kind;)I
    .registers 4

    .prologue
    const/4 v0, 0x3

    .line 2176
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_8

    const/4 v0, 0x2

    .line 2179
    :cond_7
    :goto_7
    return v0

    .line 2177
    :cond_8
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    const/16 v2, 0x8

    if-eq v1, v2, :cond_7

    .line 2178
    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    if-eq v1, v0, :cond_17

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_19

    :cond_17
    const/4 v0, 0x0

    goto :goto_7

    .line 2179
    :cond_19
    const/4 v0, 0x1

    goto :goto_7
.end method

.method static name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 716
    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->name:Ljava/lang/String;

    .line 717
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_10

    :cond_e
    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->nickName:Ljava/lang/String;

    .line 718
    :cond_10
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1e

    :cond_1c
    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->username:Ljava/lang/String;

    .line 719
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
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->focused(Landroid/content/Context;)Z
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

    .line 100
    sget-object v1, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 101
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
    .line 952
    const/4 v0, 0x6

    if-ne p0, v0, :cond_6

    const-string v0, "\u0417\u0430\u0434\u044a\u0440\u0436\u0430\u043d\u0435"

    .line 954
    :goto_5
    return-object v0

    .line 953
    :cond_6
    const/4 v0, 0x7

    if-ne p0, v0, :cond_c

    const-string v0, "\u0411\u044a\u0440\u0437\u0438"

    goto :goto_5

    .line 954
    :cond_c
    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/DwModel;->kind(I)Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v0

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->name:Ljava/lang/String;

    goto :goto_5
.end method

.method static weeks(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 1172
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

    .line 1173
    :goto_1a
    return-object v0

    .line 1172
    :cond_1b
    const-string v0, " \u0441\u0435\u0434\u043c\u0438\u0446\u0438"

    goto :goto_12

    .line 1173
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

    .line 1981
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_e

    const-string v0, "\u0441\u0435\u0433\u0430"

    .line 1991
    :goto_d
    return-object v0

    .line 1982
    :cond_e
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1983
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 1984
    invoke-virtual {v1, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1985
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 1986
    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v4

    sub-int/2addr v3, v4

    .line 1987
    invoke-virtual {v1, v5}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v0

    sub-int v0, v4, v0

    mul-int/lit16 v0, v0, 0x16d

    add-int/2addr v0, v3

    .line 1988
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

    .line 1989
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

    .line 1990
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

    .line 1991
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

    .line 1686
    invoke-static {p3}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 1687
    packed-switch p1, :pswitch_data_1a6

    .line 1814
    :cond_c
    :goto_c
    :pswitch_c
    return-void

    .line 1689
    :pswitch_d
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->closeTapped()V

    goto :goto_c

    .line 1692
    :pswitch_11
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->info()V

    goto :goto_c

    .line 1695
    :pswitch_15
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_c

    .line 1696
    if-ne p2, v4, :cond_24

    .line 1697
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    goto :goto_c

    .line 1700
    :cond_24
    invoke-virtual {p0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_c

    .line 1703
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

    .line 1706
    :pswitch_3e
    if-nez p2, :cond_46

    :goto_40
    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->guestFemale:Z

    .line 1707
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pickClient(Lcom/isaigu/gymapp/bean/TrainUser;)V

    goto :goto_c

    :cond_46
    move v0, v1

    .line 1706
    goto :goto_40

    .line 1710
    :pswitch_48
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->letters()Ljava/util/List;

    move-result-object v0

    .line 1711
    if-eqz p2, :cond_56

    add-int/lit8 v1, p2, -0x1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v1, v3, :cond_5d

    :cond_56
    move-object v0, v2

    :goto_57
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->letter:Ljava/lang/String;

    .line 1712
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->fillClients()V

    goto :goto_c

    .line 1711
    :cond_5d
    add-int/lit8 v1, p2, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_57

    .line 1716
    :pswitch_66
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientsSheet()V

    goto :goto_c

    .line 1719
    :pswitch_6a
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_c

    invoke-static {p0}, Lcom/isaigu/gymapp/bodytech/DwDevices;->open(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    goto :goto_c

    .line 1722
    :pswitch_73
    invoke-virtual {p0, p3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->scale(Landroid/view/View;)V

    goto :goto_c

    .line 1725
    :pswitch_77
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->close()V

    .line 1726
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->goClients()V

    goto :goto_c

    .line 1729
    :pswitch_7e
    sget-object v1, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    aget-object v1, v1, p2

    iput-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 1730
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_c

    .line 1733
    :pswitch_88
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwModel;->PROGRAMS:[Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    aget-object v0, v0, p2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->programInfo(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V

    goto/16 :goto_c

    .line 1736
    :pswitch_91
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    goto/16 :goto_c

    .line 1739
    :pswitch_9e
    invoke-virtual {p0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toggleZone(I)V

    goto/16 :goto_c

    .line 1742
    :pswitch_a3
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->startRun()V

    goto/16 :goto_c

    .line 1745
    :pswitch_a8
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->pause()V

    .line 1746
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto/16 :goto_c

    .line 1749
    :pswitch_b2
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 1750
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    .line 1751
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->start()V

    .line 1752
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto/16 :goto_c

    .line 1755
    :pswitch_c5
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->skip()V

    .line 1756
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto/16 :goto_c

    .line 1759
    :pswitch_cf
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    cmp-long v0, v0, v6

    if-nez v0, :cond_f8

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-wide v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v2

    const-wide v4, 0x3fe3333340000000L    # 0.6000000238418579

    mul-double/2addr v2, v4

    cmpg-double v0, v0, v2

    if-gez v0, :cond_f8

    .line 1760
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    .line 1761
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    const-string v1, "\u25a0  \u0421\u0438\u0433\u0443\u0440\u043d\u043e? \u0421\u043f\u0440\u0438"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_c

    .line 1764
    :cond_f8
    iput-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    .line 1765
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->stop()V

    .line 1766
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1769
    :pswitch_105
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraSheet()V

    goto/16 :goto_c

    .line 1772
    :pswitch_10a
    if-ne p2, v0, :cond_113

    :goto_10c
    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    .line 1773
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    :cond_113
    move v0, v1

    .line 1772
    goto :goto_10c

    .line 1776
    :pswitch_115
    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    .line 1777
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v0, v6

    if-lez v0, :cond_124

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->setContraOk(J)V

    .line 1778
    :cond_124
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1781
    :pswitch_129
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v1, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppCsection(J)Z

    move-result v1

    invoke-virtual {v0, v2, v3, p2, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->setBirth(JIZ)V

    .line 1782
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    goto/16 :goto_c

    .line 1785
    :pswitch_13d
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    if-ne p2, v0, :cond_161

    move v2, v0

    :goto_144
    invoke-virtual {v3, v4, v5, v2}, Lcom/isaigu/gymapp/bodytech/DwStore;->setCsection(JZ)V

    .line 1786
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v2, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppWeeks(J)I

    move-result v2

    if-gez v2, :cond_15c

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const/16 v3, 0x9

    if-ne p2, v0, :cond_163

    :goto_159
    invoke-virtual {v2, v4, v5, v3, v0}, Lcom/isaigu/gymapp/bodytech/DwStore;->setBirth(JIZ)V

    .line 1787
    :cond_15c
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    goto/16 :goto_c

    :cond_161
    move v2, v1

    .line 1785
    goto :goto_144

    :cond_163
    move v0, v1

    .line 1786
    goto :goto_159

    .line 1790
    :pswitch_165
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hide()V

    .line 1792
    :try_start_168
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->goTraining()V
    :try_end_16b
    .catch Ljava/lang/Throwable; {:try_start_168 .. :try_end_16b} :catch_176

    .line 1796
    :goto_16b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->focused()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->watchSuit()V

    goto/16 :goto_c

    .line 1793
    :catch_176
    move-exception v0

    .line 1794
    const-string v1, "DwScreen.training"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_16b

    .line 1799
    :pswitch_17d
    invoke-virtual {p0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->feel(I)V

    goto/16 :goto_c

    .line 1802
    :pswitch_182
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v3, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwRun;->load(Lcom/isaigu/gymapp/bodytech/DwModel$Program;J)V

    .line 1803
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->whoName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->who:Ljava/lang/String;

    .line 1804
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    .line 1805
    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    .line 1806
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 1807
    iput-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    .line 1808
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    .line 1809
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto/16 :goto_c

    .line 1687
    :pswitch_data_1a6
    .packed-switch 0x1
        :pswitch_d
        :pswitch_11
        :pswitch_15
        :pswitch_28
        :pswitch_3e
        :pswitch_48
        :pswitch_7e
        :pswitch_88
        :pswitch_91
        :pswitch_9e
        :pswitch_a3
        :pswitch_a8
        :pswitch_b2
        :pswitch_c5
        :pswitch_cf
        :pswitch_105
        :pswitch_10a
        :pswitch_129
        :pswitch_13d
        :pswitch_c
        :pswitch_165
        :pswitch_182
        :pswitch_115
        :pswitch_c
        :pswitch_17d
        :pswitch_66
        :pswitch_6a
        :pswitch_73
        :pswitch_77
    .end packed-switch
.end method

.method addButton(Landroid/widget/TextView;)V
    .registers 5

    .prologue
    .line 503
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x42600000    # 56.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 504
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 505
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 506
    return-void
.end method

.method adjust(II)V
    .registers 5

    .prologue
    .line 1485
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_f

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_f

    .line 1489
    :goto_e
    return-void

    .line 1486
    :cond_f
    if-gez p1, :cond_1a

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0, p2}, Lcom/isaigu/gymapp/bodytech/DwRun;->adjustAll(I)V

    .line 1488
    :goto_16
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto :goto_e

    .line 1487
    :cond_1a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwRun;->adjust(II)V

    goto :goto_16
.end method

.method blocker()Ljava/lang/String;
    .registers 5

    .prologue
    .line 1209
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-nez v0, :cond_7

    const-string v0, "\u0418\u0437\u0431\u0435\u0440\u0438 \u0446\u0435\u043b"

    .line 1218
    :cond_6
    :goto_6
    return-object v0

    .line 1210
    :cond_7
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    if-eqz v0, :cond_e

    const-string v0, "\u0418\u043c\u0430 \u043f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u0435 \u2014 \u0434\u043d\u0435\u0441 \u043d\u0435 \u043f\u0443\u0441\u043a\u0430\u043c\u0435 Deep Wave"

    goto :goto_6

    .line 1211
    :cond_e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->postpartum:Z

    if-eqz v0, :cond_2a

    .line 1212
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

    .line 1213
    if-nez v0, :cond_6

    .line 1215
    :cond_2a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneCount()I

    move-result v0

    if-nez v0, :cond_35

    const-string v0, "\u0418\u0437\u0431\u0435\u0440\u0438 \u043f\u043e\u043d\u0435 \u0435\u0434\u043d\u0430 \u0437\u043e\u043d\u0430"

    goto :goto_6

    .line 1216
    :cond_35
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-nez v0, :cond_3c

    const-string v0, "\u0423\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e \u043d\u0435 \u0435 \u0441\u0432\u044a\u0440\u0437\u0430\u043d\u043e \u2014 \u201e\u0421\u0432\u044a\u0440\u0436\u0438 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u201c \u0433\u043e\u0440\u0435"

    goto :goto_6

    .line 1217
    :cond_3c
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->training:Z

    if-eqz v0, :cond_43

    const-string v0, "\u041d\u0430 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e \u0432\u044a\u0440\u0432\u0438 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430 \u2014 \u0441\u043f\u0440\u0438 \u044f, \u0437\u0430 \u0434\u0430 \u043f\u0443\u0441\u043d\u0435\u0448 Deep Wave"

    goto :goto_6

    .line 1218
    :cond_43
    const/4 v0, 0x0

    goto :goto_6
.end method

.method buildDone()Landroid/view/View;
    .registers 11

    .prologue
    .line 1602
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1603
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 1604
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 1605
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Done;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Done;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V

    .line 1606
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x1

    const v5, 0x3f666666    # 0.9f

    invoke-direct {v1, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1607
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1608
    const/16 v0, 0x10

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1609
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-boolean v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->recorded:Z

    .line 1610
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    if-eqz v1, :cond_17f

    const-string v0, "\u2713"

    :goto_46
    const/high16 v5, 0x42300000    # 44.0f

    const/4 v6, -0x1

    const/4 v7, 0x1

    invoke-static {v4, v0, v5, v6, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 1611
    const/16 v0, 0x11

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1612
    if-eqz v1, :cond_183

    const v0, -0xff5111

    const v5, -0x29e074

    invoke-virtual {p0, v0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->gradientOval(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    :goto_5f
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1613
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42b80000    # 92.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/high16 v6, 0x42b80000    # 92.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-direct {v0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1614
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

    .line 1615
    const/4 v4, 0x0

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1616
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1617
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v6, v6, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v4, v5, v6}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v4

    .line 1618
    if-eqz v1, :cond_1c7

    .line 1620
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 1619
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

    .line 1622
    :goto_c9
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v6, 0x41880000    # 17.0f

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v7, v7, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    const/4 v8, 0x0

    invoke-static {v5, v0, v6, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1623
    const/4 v5, 0x0

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    const/4 v7, 0x0

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    invoke-virtual {v0, v5, v6, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1624
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1625
    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-lez v0, :cond_137

    if-eqz v1, :cond_137

    .line 1626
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

    .line 1627
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->readyAt(J)J

    move-result-wide v0

    .line 1628
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-lt v4, v6, :cond_1e9

    .line 1629
    const-string v0, "\u041a\u0443\u0440\u0441\u044a\u0442 \u0435 \u0437\u0430\u0432\u044a\u0440\u0448\u0435\u043d \ud83c\udf89  \u041f\u043e\u0434\u0434\u0440\u044a\u0436\u043a\u0430: \u0435\u0434\u043d\u0430 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430 \u043d\u0430 1\u20132 \u0441\u0435\u0434\u043c\u0438\u0446\u0438 \u043f\u0430\u0437\u0438 \u043f\u043e\u0441\u0442\u0438\u0433\u043d\u0430\u0442\u043e\u0442\u043e."

    .line 1630
    :goto_11d
    const/high16 v1, 0x41700000    # 15.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v6, 0x0

    .line 1628
    invoke-static {v5, v0, v1, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1631
    const/4 v1, 0x0

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1632
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1634
    :cond_137
    const-string v0, ""

    .line 1635
    const/4 v1, 0x0

    :goto_13a
    const/4 v4, 0x5

    if-ge v1, v4, :cond_214

    .line 1636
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

    .line 1635
    :cond_17c
    add-int/lit8 v1, v1, 0x1

    goto :goto_13a

    .line 1610
    :cond_17f
    const-string v0, "\u25a0"

    goto/16 :goto_46

    .line 1612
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

    .line 1614
    :cond_196
    const-string v0, "\u0421\u043f\u0440\u044f\u043d\u043e"

    goto/16 :goto_7c

    .line 1619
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

    .line 1621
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

    .line 1630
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

    .line 1636
    :cond_210
    const-string v0, ""

    goto/16 :goto_156

    .line 1638
    :cond_214
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_249

    .line 1639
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

    .line 1640
    const/4 v1, 0x0

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1641
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1643
    :cond_249
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "\u0427\u0430\u0448\u0430 \u0432\u043e\u0434\u0430 \u0438 10\u201320 \u043c\u0438\u043d\u0443\u0442\u0438 \u043b\u0435\u043a\u043e \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u0435 \u0441\u043b\u0435\u0434 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430\u0442\u0430 \u0437\u0430\u0441\u0438\u043b\u0432\u0430\u0442 \u0434\u0440\u0435\u043d\u0430\u0436\u0430 \u0438 \u0435\u0444\u0435\u043a\u0442\u0430. \u041b\u0435\u043a\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430 \u0443\u043c\u043e\u0440\u0430 \u0443\u0442\u0440\u0435 \u0435 \u043d\u043e\u0440\u043c\u0430\u043b\u043d\u0430."

    const/high16 v4, 0x41500000    # 13.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    const/4 v6, 0x0

    invoke-static {v0, v1, v4, v5, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1645
    const/4 v1, 0x0

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1646
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1647
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v4, -0x1

    const v5, 0x3f8ccccd    # 1.1f

    invoke-direct {v0, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1648
    const/high16 v1, 0x42100000    # 36.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1649
    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1651
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1652
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->kiosk()Z

    move-result v0

    if-nez v0, :cond_29f

    .line 1653
    const-string v0, "\u0417\u0430\u0442\u0432\u043e\u0440\u0438"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1654
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct {v1, p0, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1655
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1657
    :cond_29f
    const-string v0, "\u0421\u043b\u0435\u0434\u0432\u0430\u0449 \u043a\u043b\u0438\u0435\u043d\u0442  \u203a"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1658
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v3, 0x16

    const/4 v4, 0x0

    invoke-direct {v1, p0, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1659
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1660
    return-object v2
.end method

.method buildGoal()Landroid/view/View;
    .registers 14

    .prologue
    .line 789
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 790
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 791
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v1, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 792
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual {v1, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 793
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v1, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V

    .line 794
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v2, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 795
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v1, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    .line 796
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {p0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->fillStrip(Lcom/isaigu/gymapp/bodytech/DwArt$Strip;Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V

    .line 797
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/high16 v4, 0x42200000    # 40.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 798
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 799
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 800
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v4, -0x1

    const v5, 0x3f51eb85    # 0.82f

    invoke-direct {v1, v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 802
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 803
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "\u0417\u0430 \u043a\u043e\u0433\u043e"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 804
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x42400000    # 48.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 805
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 806
    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 807
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientRow()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v4, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 808
    const-string v0, "\u041a\u0430\u043a\u0432\u0430 \u0435 \u0446\u0435\u043b\u0442\u0430?"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 809
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_123

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->result:Ljava/lang/String;

    :goto_b3
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 810
    const/4 v1, 0x0

    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/4 v5, 0x0

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-virtual {v0, v1, v2, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 811
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 812
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 813
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwModel;->forSex(Z)Ljava/util/List;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 814
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 815
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    div-int/lit8 v7, v0, 0x2

    .line 816
    const/4 v0, 0x0

    move v2, v0

    :goto_e9
    if-ge v2, v7, :cond_148

    .line 817
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 818
    const/4 v0, 0x0

    move v1, v0

    :goto_f3
    const/4 v0, 0x2

    if-ge v1, v0, :cond_12e

    .line 819
    mul-int/lit8 v0, v2, 0x2

    add-int/2addr v0, v1

    .line 820
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, 0x0

    const/4 v11, -0x1

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 821
    if-lez v1, :cond_10c

    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 822
    :cond_10c
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-ge v0, v10, :cond_126

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->programCard(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)Landroid/view/View;

    move-result-object v0

    :goto_11c
    invoke-virtual {v8, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 818
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_f3

    .line 809
    :cond_123
    const-string v0, "\u041e\u0441\u0435\u043c \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0438, \u043f\u043e 20\u201325 \u043c\u0438\u043d\u0443\u0442\u0438, \u043a\u043b\u0438\u0435\u043d\u0442\u044a\u0442 \u043b\u0435\u0436\u0438 \u0438 \u0441\u0438 \u043f\u043e\u0447\u0438\u0432\u0430."

    goto :goto_b3

    .line 822
    :cond_126
    new-instance v0, Landroid/view/View;

    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v0, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    goto :goto_11c

    .line 824
    :cond_12e
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 825
    if-lez v2, :cond_141

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 826
    :cond_141
    invoke-virtual {v6, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 816
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_e9

    .line 828
    :cond_148
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 829
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/high16 v5, 0x3fa00000    # 1.25f

    invoke-direct {v0, v1, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 830
    const/high16 v1, 0x41e00000    # 28.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 831
    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 833
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    .line 834
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-nez v0, :cond_1e3

    .line 835
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-nez v0, :cond_1e0

    const-string v0, "\u0418\u0437\u0431\u0435\u0440\u0438 \u0437\u0430 \u043a\u043e\u0433\u043e \u0438 \u0446\u0435\u043b\u0442\u0430 \u2014 \u0444\u0438\u0433\u0443\u0440\u0430\u0442\u0430 \u043f\u043e\u043a\u0430\u0437\u0432\u0430 \u043a\u0430\u043a \u0440\u0430\u0431\u043e\u0442\u0438."

    :goto_177
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 852
    :goto_17a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->studio(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1a0

    .line 853
    const-string v0, "\u041a\u043b\u0438\u0435\u043d\u0442\u0438"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 854
    const/high16 v1, 0x42dc0000    # 110.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 855
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v2, 0x1d

    const/4 v4, 0x0

    invoke-direct {v1, p0, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 856
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 858
    :cond_1a0
    const-string v0, "\u2696  \u0418\u0437\u043c\u0435\u0440\u0432\u0430\u043d\u0435"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 859
    const/high16 v1, 0x43020000    # 130.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 860
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v2, 0x1c

    const/4 v4, 0x0

    invoke-direct {v1, p0, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 861
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 862
    const-string v0, "\u0417\u043e\u043d\u0438 \u0438 \u0441\u0442\u0430\u0440\u0442  \u203a"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 863
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v2, 0x9

    const/4 v4, 0x0

    invoke-direct {v0, p0, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 864
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_2e8

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_2e8

    const/4 v0, 0x1

    :goto_1d9
    invoke-virtual {p0, v1, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->enable(Landroid/widget/TextView;Z)V

    .line 865
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 866
    return-object v3

    .line 836
    :cond_1e0
    const-string v0, "\u0418\u0437\u0431\u0435\u0440\u0438 \u0437\u0430 \u043a\u043e\u0433\u043e \u0435 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430\u0442\u0430."

    goto :goto_177

    .line 837
    :cond_1e3
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-nez v0, :cond_1ef

    .line 838
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    const-string v1, "\u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u0446\u0435\u043b \u2014 \u0444\u0438\u0433\u0443\u0440\u0430\u0442\u0430 \u043f\u043e\u043a\u0430\u0437\u0432\u0430 \u043a\u0430\u043a \u0440\u0430\u0431\u043e\u0442\u0438. \u24d8 \u043d\u0430 \u043a\u0430\u0440\u0442\u0430\u0442\u0430: \u0444\u0438\u0437\u0438\u043e\u043b\u043e\u0433\u0438\u044f\u0442\u0430."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_17a

    .line 840
    :cond_1ef
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v4, v5, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v0

    .line 841
    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-lez v1, :cond_299

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-lt v0, v1, :cond_275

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

    .line 843
    :goto_224
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v1, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->readyAt(J)J

    move-result-wide v4

    .line 844
    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v8, 0x0

    cmp-long v1, v6, v8

    if-lez v1, :cond_2b8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    cmp-long v1, v4, v6

    if-lez v1, :cond_2b8

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->motor()Z

    move-result v1

    if-eqz v1, :cond_2b8

    .line 845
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

    .line 846
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_17a

    .line 842
    :cond_275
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

    goto :goto_224

    :cond_299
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

    goto/16 :goto_224

    .line 848
    :cond_2b8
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

    goto/16 :goto_17a

    .line 864
    :cond_2e8
    const/4 v0, 0x0

    goto/16 :goto_1d9
.end method

.method buildHeader()V
    .registers 11

    .prologue
    const/high16 v9, 0x41900000    # 18.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v7, 0x1

    const/high16 v6, 0x42300000    # 44.0f

    const/4 v5, 0x0

    .line 346
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 347
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->letters:I

    invoke-direct {v0, v1, v2, v5, v5}, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;-><init>(Landroid/content/Context;IZZ)V

    .line 348
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->kiosk()Z

    move-result v1

    if-eqz v1, :cond_26

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$LogoHold;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$LogoHold;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Logo;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 349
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

    .line 350
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 351
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 352
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 353
    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 354
    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 355
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 356
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    .line 357
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 358
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 359
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 360
    const-string v0, ""

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-virtual {p0, v0, v1, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    .line 361
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 362
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->chipLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 363
    const-string v0, ""

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-virtual {p0, v0, v1, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    .line 364
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v2, 0x1b

    invoke-direct {v1, p0, v2, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 365
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->chipLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 366
    const-string v0, "i"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->round(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 367
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 368
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 369
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 370
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 371
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->kiosk()Z

    move-result v0

    if-nez v0, :cond_134

    .line 372
    const-string v0, "\u2715"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->round(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 373
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    invoke-direct {v1, p0, v7, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 374
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 375
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 376
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 378
    :cond_134
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateHeader()V

    .line 379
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

    .line 1264
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 1265
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 1266
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 1267
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-boolean v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual {v0, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 1268
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v4, Lcom/isaigu/gymapp/bodytech/DwScreen$Live;

    invoke-direct {v4, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Live;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V

    .line 1269
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v4, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;

    invoke-direct {v4, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v4}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setOnZone(Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;)V

    .line 1270
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1273
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1274
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1275
    new-instance v5, Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v5, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1276
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v8, v9}, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    .line 1277
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v8, v8, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iput-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->minutes:[I

    .line 1278
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwRun;->n:I

    new-array v8, v8, [I

    iput-object v8, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->colors:[I

    move v0, v1

    .line 1279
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

    .line 1280
    :cond_8e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1281
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1282
    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1283
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v9, ""

    const/high16 v10, 0x42600000    # 56.0f

    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v11, v11, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v8, v9, v10, v11, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    .line 1284
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    const-string v9, "sans-serif-light"

    invoke-static {v9, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1285
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1286
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1287
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v9, ""

    const/high16 v10, 0x41500000    # 13.0f

    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v11, v11, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v8, v9, v10, v11, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    .line 1288
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1289
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1290
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v9, ""

    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v8, v9, v10, v13, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    .line 1291
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1292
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

    .line 1293
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    const/16 v9, 0x8

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1294
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1295
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1296
    iput v2, v8, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1297
    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    invoke-virtual {v0, v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1298
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v13, v13, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v5, v0, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1299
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

    .line 1300
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1301
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v8, 0x41c00000    # 24.0f

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v0, v5, v8, v9, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    .line 1302
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1303
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v0, v1, v5, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1304
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1305
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v8, 0x41500000    # 13.0f

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v0, v5, v8, v9, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    .line 1306
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1307
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v0, v1, v5, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1308
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1309
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v5, ""

    const/high16 v8, 0x41600000    # 14.0f

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v9, v9, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v0, v5, v8, v9, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    .line 1310
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v8, 0x2

    invoke-static {v5, v8}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1311
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1312
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    const/4 v5, 0x3

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1313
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

    .line 1314
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    const v5, 0x3f59999a    # 0.85f

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1315
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1316
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v5, 0x3f733333    # 0.95f

    invoke-direct {v0, v1, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1319
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    move v4, v1

    move v0, v1

    .line 1322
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

    .line 1324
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

    .line 1325
    :goto_224
    const/4 v0, 0x5

    if-ge v5, v0, :cond_256

    .line 1326
    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneControl(I)Landroid/view/View;

    move-result-object v9

    .line 1327
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, v5

    if-nez v0, :cond_23a

    move v0, v4

    .line 1325
    :goto_234
    add-int/lit8 v5, v5, 0x1

    move v4, v0

    goto :goto_224

    :cond_238
    move v0, v1

    .line 1324
    goto :goto_220

    .line 1328
    :cond_23a
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {v10, v13, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1329
    if-lez v4, :cond_24e

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v0, :cond_254

    const/high16 v0, 0x41000000    # 8.0f

    :goto_248
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iput v0, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1330
    :cond_24e
    add-int/lit8 v0, v4, 0x1

    .line 1331
    invoke-virtual {v8, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_234

    :cond_254
    move v0, v3

    .line 1329
    goto :goto_248

    .line 1334
    :cond_256
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1335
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

    .line 1336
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

    .line 1337
    new-instance v5, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

    iget-object v9, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v5, v9, v10}, Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->rhythm:Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

    .line 1338
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->rhythm:Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v9, v13, v1, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1339
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v13, v1, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1340
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1341
    invoke-virtual {v8, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1343
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    .line 1344
    const/4 v0, 0x2

    if-gt v4, v0, :cond_2d1

    .line 1345
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v0, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1346
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1347
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelCard()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v8, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1349
    :cond_2d1
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 1350
    const/16 v0, 0x10

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1351
    const/high16 v0, 0x41800000    # 16.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-virtual {v5, v0, v1, v9, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1352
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

    .line 1353
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v9, "\u0412\u0441\u0438\u0447\u043a\u0438 \u0437\u043e\u043d\u0438"

    const/high16 v10, 0x41700000    # 15.0f

    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v11, v11, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v0, v9, v10, v11, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1354
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v9, v1, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1355
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v0, :cond_41c

    const/16 v0, 0x2c

    .line 1356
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

    .line 1357
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42800000    # 64.0f

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-direct {v9, v10, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1358
    const/high16 v0, 0x41000000    # 8.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1359
    const-string v0, "+"

    invoke-virtual {p0, v0, v13, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->stepBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v5, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1360
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v0, :cond_420

    const/high16 v0, 0x42600000    # 56.0f

    :goto_366
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-direct {v9, v13, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1361
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v0, :cond_373

    const/high16 v3, 0x41000000    # 8.0f

    :cond_373
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1362
    if-le v4, v2, :cond_37e

    invoke-virtual {v8, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1363
    :cond_37e
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x43aa0000    # 340.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v0, v2, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1364
    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1365
    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1366
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v13, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1368
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    .line 1369
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->fillStrip(Lcom/isaigu/gymapp/bodytech/DwArt$Strip;Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V

    .line 1370
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iput-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 1371
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42180000    # 38.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v0, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1372
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1373
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v6, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1375
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    .line 1376
    const-string v0, "\u23ed  \u0421\u043b\u0435\u0434\u0432\u0430\u0449\u0430 \u0444\u0430\u0437\u0430"

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1377
    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v3, 0xe

    invoke-direct {v2, p0, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1378
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1379
    const-string v0, "\u275a\u275a  \u041f\u0430\u0443\u0437\u0430"

    const/4 v2, 0x4

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    .line 1380
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v3, 0xc

    invoke-direct {v2, p0, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1381
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1382
    const-string v0, "\u25a0  \u041a\u0440\u0430\u0439"

    const/4 v2, 0x3

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    .line 1383
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v3, 0xf

    invoke-direct {v2, p0, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1384
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1385
    return-object v6

    .line 1355
    :cond_41c
    const/16 v0, 0x30

    goto/16 :goto_324

    .line 1360
    :cond_420
    const/high16 v0, 0x42800000    # 64.0f

    goto/16 :goto_366
.end method

.method buildZones()Landroid/view/View;
    .registers 13

    .prologue
    .line 960
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 961
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 962
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSex(Z)V

    .line 963
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Preview;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setSource(Lcom/isaigu/gymapp/bodytech/DwArt$Source;)V

    .line 964
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->setOnZone(Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;)V

    .line 965
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x1

    const v4, 0x3f666666    # 0.9f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 967
    new-instance v8, Landroid/widget/ScrollView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v8, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 968
    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 969
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 970
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 971
    const/16 v0, 0x10

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 972
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {v9, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 973
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 974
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

    .line 975
    const/4 v0, 0x0

    .line 976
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

    .line 977
    :cond_9b
    const/4 v1, 0x1

    if-ne v0, v1, :cond_f7

    .line 978
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0421\u0430\u043c\u043e "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    .line 977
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

    .line 980
    const/4 v2, 0x0

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 981
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 983
    const/4 v1, 0x3

    if-le v0, v1, :cond_fa

    add-int/lit8 v1, v0, 0x1

    div-int/lit8 v1, v1, 0x2

    .line 984
    :goto_e6
    const/4 v3, 0x0

    .line 985
    const/4 v2, 0x0

    .line 986
    const/4 v4, 0x0

    :goto_e9
    const/4 v5, 0x5

    if-ge v4, v5, :cond_155

    .line 987
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v5, v5, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v5, v5, v4

    if-nez v5, :cond_fc

    .line 986
    :goto_f4
    add-int/lit8 v4, v4, 0x1

    goto :goto_e9

    .line 979
    :cond_f7
    const-string v1, "\u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u0437\u043e\u043d\u0430 \u043d\u0430 \u0444\u0438\u0433\u0443\u0440\u0430\u0442\u0430 \u0438\u043b\u0438 \u0442\u0443\u043a. \u0421\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0441\u0435 \u0432\u0434\u0438\u0433\u0430 \u043e\u0442\u0434\u0435\u043b\u043d\u043e, \u043f\u043e \u0443\u0441\u0435\u0449\u0430\u043d\u0435\u0442\u043e."

    goto :goto_c7

    :cond_fa
    move v1, v0

    .line 983
    goto :goto_e6

    .line 988
    :cond_fc
    if-eqz v3, :cond_100

    if-ne v2, v1, :cond_272

    .line 989
    :cond_100
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 990
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v10, -0x2

    invoke-direct {v5, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 991
    if-lez v2, :cond_117

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 992
    :cond_117
    invoke-virtual {v9, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 993
    const/4 v2, 0x0

    move v6, v2

    .line 996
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

    .line 998
    :goto_131
    if-lez v6, :cond_13b

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 999
    :cond_13b
    add-int/lit8 v2, v6, 0x1

    .line 1000
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneToggle(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v3, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_f4

    .line 997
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

    .line 1003
    :cond_155
    if-eqz v3, :cond_17f

    const/4 v4, 0x3

    if-le v0, v4, :cond_17f

    :goto_15a
    if-ge v2, v1, :cond_17f

    .line 1004
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/high16 v5, 0x42c00000    # 96.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v0, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1005
    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1006
    new-instance v4, Landroid/view/View;

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1003
    add-int/lit8 v2, v2, 0x1

    goto :goto_15a

    .line 1008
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

    .line 1009
    :cond_194
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->planCard()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/16 v2, 0xe

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1010
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraLine()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/16 v2, 0xc

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1011
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x1

    const v3, 0x3f933333    # 1.15f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1012
    const/high16 v1, 0x41e00000    # 28.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1013
    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1015
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hintView()Landroid/widget/TextView;

    .line 1016
    const-string v0, "\u2039  \u041a\u043b\u0438\u0435\u043d\u0442 \u0438 \u0446\u0435\u043b"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1017
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x3

    const/4 v3, 0x1

    invoke-direct {v1, p0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1018
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1019
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-nez v0, :cond_212

    .line 1021
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->focused()Z

    move-result v0

    if-nez v0, :cond_1fd

    .line 1022
    const-string v0, "\u041a\u044a\u043c \u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430  \u203a"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1023
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v2, 0x15

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1024
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1026
    :cond_1fd
    const-string v0, "\u0421\u0432\u044a\u0440\u0436\u0438 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e  \u203a"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1027
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v2, 0x1b

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1028
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1030
    :cond_212
    const-string v0, "\u25b6  \u0421\u0442\u0430\u0440\u0442"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->button(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 1031
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v1, 0xb

    const/4 v3, 0x0

    invoke-direct {v0, p0, v1, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1032
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->addButton(Landroid/widget/TextView;)V

    .line 1033
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->blocker()Ljava/lang/String;

    move-result-object v1

    .line 1034
    if-nez v1, :cond_245

    const/4 v0, 0x1

    :goto_22e
    invoke-virtual {p0, v2, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->enable(Landroid/widget/TextView;Z)V

    .line 1035
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    if-eqz v1, :cond_247

    move-object v0, v1

    :goto_236
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1036
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    if-eqz v1, :cond_26d

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    :goto_241
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1037
    return-object v7

    .line 1034
    :cond_245
    const/4 v0, 0x0

    goto :goto_22e

    .line 1035
    :cond_247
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

    goto :goto_236

    .line 1036
    :cond_26d
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    goto :goto_241

    :cond_272
    move v6, v2

    goto/16 :goto_11c
.end method

.method button(Ljava/lang/String;I)Landroid/widget/TextView;
    .registers 9

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    const/high16 v3, 0x41c00000    # 24.0f

    .line 1902
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41800000    # 16.0f

    const/4 v2, -0x1

    invoke-static {v0, p1, v1, v2, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1903
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1904
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v4, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1905
    const/high16 v1, 0x430c0000    # 140.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1906
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1907
    invoke-virtual {p0, v0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->style(Landroid/widget/TextView;I)V

    .line 1908
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 1909
    return-object v0
.end method

.method card()Landroid/widget/LinearLayout;
    .registers 7

    .prologue
    const/high16 v4, 0x41600000    # 14.0f

    const/high16 v5, 0x41900000    # 18.0f

    .line 1190
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1191
    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1192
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

    .line 1193
    return-object v0
.end method

.method chip(Ljava/lang/String;IZ)Landroid/widget/TextView;
    .registers 9

    .prologue
    const/4 v3, 0x0

    const/high16 v2, 0x41800000    # 16.0f

    .line 388
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v0, p1, v1, p2, p3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 389
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 390
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 391
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 392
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

    .line 393
    return-object v0
.end method

.method chipLp()Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .prologue
    .line 382
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x42200000    # 40.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 383
    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 384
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

    .line 516
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/DwScreen;->allUsers()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    .line 517
    new-instance v5, Landroid/widget/HorizontalScrollView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v5, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 518
    invoke-virtual {v5, v3}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 519
    invoke-virtual {v5, v14}, Landroid/widget/HorizontalScrollView;->setOverScrollMode(I)V

    .line 520
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 521
    const/16 v0, 0x10

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 522
    invoke-virtual {v5, v6}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 523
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

    .line 524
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

    .line 525
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move v1, v3

    .line 526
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

    .line 523
    goto :goto_39

    :cond_92
    move v0, v3

    .line 524
    goto :goto_57

    .line 527
    :cond_94
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-static {v7, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    move v0, v3

    .line 528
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

    .line 529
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

    .line 530
    :cond_cf
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_d9

    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v0, v12

    if-nez v0, :cond_117

    :cond_d9
    move v0, v2

    .line 531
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

    .line 532
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    .line 533
    iget-boolean v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v4, :cond_119

    iget-wide v10, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iget-wide v12, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v4, v10, v12

    if-nez v4, :cond_119

    move v4, v2

    .line 534
    :goto_104
    or-int/2addr v1, v4

    .line 535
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

    .line 530
    goto :goto_da

    :cond_119
    move v4, v3

    .line 533
    goto :goto_104

    .line 537
    :cond_11b
    if-nez v1, :cond_15b

    move v4, v3

    .line 538
    :goto_11e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_15b

    .line 539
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

    .line 538
    :cond_157
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_11e

    .line 543
    :cond_15b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    if-le v0, v1, :cond_18a

    .line 544
    const-string v0, "\u0412\u0441\u0438\u0447\u043a\u0438 \u043a\u043b\u0438\u0435\u043d\u0442\u0438  \u203a"

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->accent:I

    invoke-virtual {p0, v0, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 545
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v2, 0x1a

    invoke-direct {v1, p0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 546
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x42400000    # 48.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 548
    :cond_18a
    return-object v5
.end method

.method clientsSheet()V
    .registers 12

    .prologue
    const/4 v3, -0x2

    const/4 v2, 0x0

    .line 582
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->letter:Ljava/lang/String;

    .line 583
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "\u041a\u043b\u0438\u0435\u043d\u0442\u0438"

    const-string v4, "\u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u043a\u043b\u0438\u0435\u043d\u0442 \u2014 Deep Wave \u043f\u043e\u043c\u043d\u0438 \u043a\u0443\u0440\u0441\u0430 \u0438 \u0441\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430"

    const/16 v5, 0x384

    invoke-static {v0, v1, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v4

    .line 585
    iput-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientSheet:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 586
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->letters()Ljava/util/List;

    move-result-object v0

    .line 587
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v5, 0x1

    if-le v1, v5, :cond_8b

    .line 588
    new-instance v5, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v5, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 589
    invoke-virtual {v5, v2}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 590
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 591
    invoke-virtual {v5, v6}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 592
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 593
    const-string v1, "\u0412\u0441\u0438\u0447\u043a\u0438"

    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 594
    invoke-interface {v7, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    move v1, v2

    .line 595
    :goto_3f
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_80

    .line 596
    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->accent:I

    invoke-virtual {p0, v0, v2, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v8

    .line 597
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v9, 0x6

    invoke-direct {v0, p0, v9, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 598
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    if-nez v1, :cond_79

    move v0, v3

    :goto_61
    const/high16 v10, 0x42300000    # 44.0f

    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    invoke-direct {v9, v0, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 599
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 600
    invoke-virtual {v6, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 595
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3f

    .line 598
    :cond_79
    const/high16 v0, 0x42400000    # 48.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    goto :goto_61

    .line 602
    :cond_80
    iget-object v0, v4, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 604
    :cond_8b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    .line 605
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 606
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 607
    iget-object v1, v4, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 608
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->fillClients()V

    .line 609
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 610
    return-void
.end method

.method close()V
    .registers 3

    .prologue
    .line 235
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->closed:Z

    .line 237
    :try_start_3
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->stop()V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_8} :catch_13

    .line 241
    :goto_8
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hide()V

    .line 242
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    if-ne v0, p0, :cond_12

    const/4 v0, 0x0

    sput-object v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->current:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 243
    :cond_12
    return-void

    .line 238
    :catch_13
    move-exception v0

    .line 239
    const-string v1, "DwScreen.stop"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8
.end method

.method closeTapped()V
    .registers 5

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 246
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

    .line 247
    :goto_15
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->kiosk()Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 249
    if-nez v0, :cond_28

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-eqz v0, :cond_28

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-eq v0, v1, :cond_28

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 259
    :cond_28
    :goto_28
    return-void

    :cond_29
    move v0, v2

    .line 246
    goto :goto_15

    .line 252
    :cond_2b
    if-eqz v0, :cond_31

    .line 253
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->hide()V

    goto :goto_28

    .line 256
    :cond_31
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->close()V

    .line 258
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->studio(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsNav;->goClients()V

    goto :goto_28
.end method

.method contraLine()Landroid/view/View;
    .registers 8

    .prologue
    const/high16 v6, 0x40c00000    # 6.0f

    const/4 v1, 0x0

    .line 1178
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

    .line 1179
    :goto_16
    iget-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    if-eqz v2, :cond_4d

    const-string v2, "\u2298  \u0418\u043c\u0430 \u043f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u0435 \u2014 \u0434\u043d\u0435\u0441 \u0431\u0435\u0437 Deep Wave  \u00b7  \u043f\u0440\u043e\u043c\u0435\u043d\u0438 \u24d8"

    .line 1182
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

    .line 1183
    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1184
    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v3, 0x10

    invoke-direct {v2, p0, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1185
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 1186
    return-object v0

    :cond_4b
    move v0, v1

    .line 1178
    goto :goto_16

    .line 1180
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

    .line 1181
    :cond_75
    const-string v2, "\u041f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u044f  \u24d8   \u00b7   \u201e\u0421\u0442\u0430\u0440\u0442\u201c \u043f\u043e\u0442\u0432\u044a\u0440\u0436\u0434\u0430\u0432\u0430, \u0447\u0435 \u043d\u044f\u043c\u0430"

    goto :goto_1c

    .line 1182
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

    .line 1865
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v2, "\u041f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u044f"

    const-string v3, "\u0410\u043a\u043e \u0438\u043c\u0430 \u043d\u0435\u0449\u043e \u043e\u0442 \u0442\u044f\u0445 \u2014 \u0434\u043d\u0435\u0441 \u0431\u0435\u0437 Deep Wave; \u043f\u0440\u0438 \u0441\u044a\u043c\u043d\u0435\u043d\u0438\u0435 \u2014 \u0431\u0435\u043b\u0435\u0436\u043a\u0430 \u043e\u0442 \u043b\u0435\u043a\u0430\u0440"

    const/16 v4, 0x2f8

    invoke-static {v0, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v2

    .line 1867
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1868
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

    .line 1869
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

    .line 1870
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3, v8}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1871
    iget-object v3, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1872
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v3, "\u0418\u043c\u0430 \u2014 \u043d\u0435 \u043f\u0443\u0441\u043a\u0430\u043c\u0435"

    const/4 v4, 0x4

    invoke-static {v0, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1873
    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;

    const/16 v4, 0x11

    const/4 v5, 0x1

    invoke-direct {v3, p0, v2, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;Lcom/isaigu/gymapp/widget/XemsUi$Shell;II)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1874
    iget-object v3, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-direct {v4, v1, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1875
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v3, "\u2713 \u041d\u044f\u043c\u0430 \u043d\u0438\u0449\u043e \u043e\u0442 \u0442\u044f\u0445"

    invoke-static {v0, v3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 1876
    new-instance v3, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;

    const/16 v4, 0x17

    invoke-direct {v3, p0, v2, v4, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;Lcom/isaigu/gymapp/widget/XemsUi$Shell;II)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1877
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v1, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1878
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1879
    iget-object v1, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1880
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 1881
    return-void
.end method

.method courseDots(III)Landroid/view/View;
    .registers 12

    .prologue
    const/high16 v1, 0x41900000    # 18.0f

    const/4 v3, 0x0

    .line 1664
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 1665
    const/16 v0, 0x10

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    move v4, v3

    .line 1666
    :goto_f
    if-ge v4, p2, :cond_63

    .line 1667
    new-instance v6, Landroid/view/View;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1668
    if-ge v4, p1, :cond_51

    const/4 v0, 0x1

    move v2, v0

    .line 1669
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

    .line 1670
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

    .line 1671
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iput v0, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1672
    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1666
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_f

    :cond_51
    move v2, v3

    .line 1668
    goto :goto_1c

    .line 1669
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

    .line 1670
    goto :goto_37

    .line 1674
    :cond_63
    return-object v5
.end method

.method dp(F)I
    .registers 3

    .prologue
    .line 169
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method enable(Landroid/widget/TextView;Z)V
    .registers 7

    .prologue
    .line 1941
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1942
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1943
    if-eqz p2, :cond_1e

    .line 1944
    invoke-virtual {p1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 1945
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_1c

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_18
    invoke-virtual {p0, p1, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->style(Landroid/widget/TextView;I)V

    .line 1950
    :goto_1b
    return-void

    .line 1945
    :cond_1c
    const/4 v0, 0x2

    goto :goto_18

    .line 1947
    :cond_1e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1948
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

    .line 1458
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v6, :cond_11

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-eq v0, v5, :cond_11

    .line 1472
    :goto_10
    return-void

    :cond_11
    move v2, v3

    move v0, v3

    move v1, v3

    .line 1460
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

    .line 1461
    :cond_2a
    if-nez p1, :cond_37

    move v2, v3

    :goto_2d
    if-ge v2, v5, :cond_4b

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v4, v6}, Lcom/isaigu/gymapp/bodytech/DwRun;->adjustAll(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2d

    .line 1462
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

    .line 1463
    :cond_46
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwRun;->keepAll()V

    :cond_4b
    move v4, v3

    move v2, v3

    .line 1464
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

    .line 1465
    :cond_61
    if-lez v0, :cond_89

    sub-int v1, v2, v1

    int-to-float v1, v1

    int-to-float v0, v0

    div-float v0, v1, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 1466
    :goto_6d
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    if-eqz v1, :cond_85

    .line 1467
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    if-ne p1, v6, :cond_8b

    const-string v0, "\u2713 \u0441\u0438\u043b\u0430\u0442\u0430 \u0435 \u0437\u0430\u043f\u043e\u043c\u043d\u0435\u043d\u0430 \u0437\u0430 \u0441\u043b\u0435\u0434\u0432\u0430\u0449\u0438\u044f \u043f\u044a\u0442"

    :goto_77
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1469
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    if-ne p1, v6, :cond_b5

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    :goto_82
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1471
    :cond_85
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto :goto_10

    :cond_89
    move v0, v3

    .line 1465
    goto :goto_6d

    .line 1468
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

    .line 1469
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

    .line 1431
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1432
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

    .line 1433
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

    .line 1434
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1435
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1436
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

    .line 1437
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v4, "\u043f\u043e \u0434\u0443\u043c\u0438\u0442\u0435 \u043d\u0430 \u043a\u043b\u0438\u0435\u043d\u0442\u0430"

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    invoke-static {v3, v4, v7, v5, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    .line 1438
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->feelLine:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1439
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1440
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1441
    new-array v4, v10, [Ljava/lang/String;

    const-string v0, "\u0421\u043b\u0430\u0431\u043e"

    aput-object v0, v4, v1

    const-string v0, "\u041f\u0440\u0438\u044f\u0442\u043d\u043e"

    aput-object v0, v4, v8

    const/4 v0, 0x2

    const-string v5, "\u0421\u0438\u043b\u043d\u043e"

    aput-object v5, v4, v0

    .line 1442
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

    .line 1443
    :goto_9f
    if-ge v0, v10, :cond_d3

    .line 1444
    aget-object v6, v4, v0

    aget v7, v5, v0

    invoke-virtual {p0, v6, v1, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v6

    .line 1445
    const/16 v7, 0x11

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 1446
    new-instance v7, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v8, 0x19

    invoke-direct {v7, p0, v8, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1447
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42300000    # 44.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    invoke-direct {v7, v1, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1448
    if-lez v0, :cond_cd

    const/high16 v8, 0x41000000    # 8.0f

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1449
    :cond_cd
    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1443
    add-int/lit8 v0, v0, 0x1

    goto :goto_9f

    .line 1451
    :cond_d3
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1452
    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1453
    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1454
    return-object v2
.end method

.method fillClients()V
    .registers 11

    .prologue
    const/4 v2, 0x0

    .line 624
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_6

    .line 645
    :cond_5
    :goto_5
    return-void

    .line 625
    :cond_6
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 626
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 627
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move v1, v2

    .line 628
    :goto_16
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_60

    .line 629
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    .line 630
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

    .line 628
    :goto_3e
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_16

    .line 631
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

    .line 632
    :cond_58
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    .line 634
    :cond_60
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-static {v3, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 635
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_80

    .line 636
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v5, "\u0412 \u043a\u0443\u0440\u0441 Deep Wave"

    invoke-static {v1, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 637
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->tiles(Landroid/widget/LinearLayout;Ljava/util/List;)V

    .line 639
    :cond_80
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    .line 640
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b5

    const-string v0, "\u041a\u043b\u0438\u0435\u043d\u0442\u0438"

    :goto_90
    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 641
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

    .line 642
    :cond_a9
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 643
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->tiles(Landroid/widget/LinearLayout;Ljava/util/List;)V

    goto/16 :goto_5

    .line 640
    :cond_b5
    const-string v0, "\u0412\u0441\u0438\u0447\u043a\u0438 \u043a\u043b\u0438\u0435\u043d\u0442\u0438"

    goto :goto_90
.end method

.method fillStrip(Lcom/isaigu/gymapp/bodytech/DwArt$Strip;Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 937
    if-nez p2, :cond_8

    .line 938
    new-array v0, v0, [I

    iput-object v0, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 949
    :goto_7
    return-void

    .line 941
    :cond_8
    invoke-virtual {p2}, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->minutesArray()[I

    move-result-object v1

    iput-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 942
    iget-object v1, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v1, v1

    new-array v1, v1, [I

    iput-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->colors:[I

    .line 943
    iget-object v1, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v1, v1

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->names:[Ljava/lang/String;

    .line 944
    :goto_1c
    iget-object v1, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v1, v1

    if-ge v0, v1, :cond_40

    .line 945
    iget-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->colors:[I

    iget-object v2, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v2

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    aput v2, v1, v0

    .line 946
    iget-object v1, p1, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->names:[Ljava/lang/String;

    iget-object v2, p2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v2, v2, v0

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->kind:I

    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->shortName(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    .line 944
    add-int/lit8 v0, v0, 0x1

    goto :goto_1c

    .line 948
    :cond_40
    invoke-virtual {p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->invalidate()V

    goto :goto_7
.end method

.method firstAllowed()I
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 1235
    move v0, v1

    :goto_2
    const/4 v2, 0x5

    if-ge v0, v2, :cond_11

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v2, v2, v0

    if-eqz v2, :cond_e

    .line 1236
    :goto_d
    return v0

    .line 1235
    :cond_e
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_11
    move v0, v1

    .line 1236
    goto :goto_d
.end method

.method focused()Z
    .registers 2

    .prologue
    .line 95
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsDwMode;->focused(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method glass(IZI)Landroid/graphics/drawable/GradientDrawable;
    .registers 7

    .prologue
    .line 1967
    if-eqz p2, :cond_2d

    .line 1968
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1969
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_2a

    const/16 v0, 0x22

    :goto_f
    invoke-static {p3, v0}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1970
    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-virtual {v1, v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    move-object v0, v1

    .line 1976
    :goto_20
    int-to-float v1, p1

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1977
    return-object v0

    .line 1969
    :cond_2a
    const/16 v0, 0x16

    goto :goto_f

    .line 1972
    :cond_2d
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1973
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1974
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

    .line 451
    if-nez p1, :cond_5

    const/4 p1, 0x1

    .line 452
    :cond_5
    iput p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    .line 453
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 454
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 455
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 456
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->body:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 457
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    .line 458
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    .line 459
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->rhythm:Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

    .line 460
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvSpec:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    .line 461
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    .line 462
    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    .line 463
    const/4 v0, 0x0

    :goto_2f
    const/4 v1, 0x5

    if-ge v0, v1, :cond_41

    .line 464
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aput-object v2, v1, v0

    .line 465
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aput-object v2, v1, v0

    .line 466
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aput-object v2, v1, v0

    .line 463
    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    .line 469
    :cond_41
    packed-switch p1, :pswitch_data_7a

    .line 473
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildDone()Landroid/view/View;

    move-result-object v0

    .line 475
    :goto_48
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->content:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 476
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->enter(Landroid/view/View;)V

    .line 477
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateHeader()V

    .line 478
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownState:I

    .line 479
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownCur:I

    .line 480
    const/4 v0, 0x3

    if-ne p1, v0, :cond_6a

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    .line 481
    :cond_6a
    return-void

    .line 470
    :pswitch_6b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildGoal()Landroid/view/View;

    move-result-object v0

    goto :goto_48

    .line 471
    :pswitch_70
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildZones()Landroid/view/View;

    move-result-object v0

    goto :goto_48

    .line 472
    :pswitch_75
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildRun()Landroid/view/View;

    move-result-object v0

    goto :goto_48

    .line 469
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

    .line 1954
    invoke-static {p2, p1, v0, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    return-object v0
.end method

.method gradientOval(II)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .prologue
    .line 1958
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1959
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1960
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1961
    return-object v0
.end method

.method hide()V
    .registers 3

    .prologue
    .line 221
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hiding:Z

    .line 222
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 225
    :try_start_a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    if-eqz v0, :cond_19

    .line 226
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 227
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_19} :catch_1d

    .line 231
    :cond_19
    :goto_19
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hiding:Z

    .line 232
    return-void

    .line 229
    :catch_1d
    move-exception v0

    goto :goto_19
.end method

.method hintView()Landroid/widget/TextView;
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 494
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, ""

    const/high16 v2, 0x41600000    # 14.0f

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v0, v1, v2, v3, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    .line 495
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 496
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 497
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 498
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 499
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    return-object v0
.end method

.method info()V
    .registers 8

    .prologue
    .line 1819
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "Deep Wave \u2014 \u043a\u0430\u043a \u0434\u0435\u0439\u0441\u0442\u0432\u0430"

    const-string v2, "Aussie \u0442\u043e\u043a \u00b7 \u0431\u0435\u0434\u0440\u043e \u0438 \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435, \u043b\u044f\u0432\u043e \u0438 \u0434\u044f\u0441\u043d\u043e \u00b7 \u043a\u043e\u0440\u0435\u043c \u00b7 \u043f\u0430\u0441\u0438\u0432\u043d\u043e"

    const/16 v3, 0x3ac

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v1

    .line 1820
    const-string v0, "\u0422\u043e\u043a\u044a\u0442"

    const-string v2, "\u0421\u0438\u043d\u0443\u0441\u043e\u0438\u0434\u0430\u043b\u0435\u043d \u0442\u043e\u043a \u0441 \u0447\u0435\u0441\u0442\u043e\u0442\u0430 1 kHz (4 kHz \u0432 \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0435\u0442\u043e), \u043f\u043e\u0434\u0430\u0434\u0435\u043d \u043d\u0430 \u043a\u0440\u0430\u0442\u043a\u0438 \u043f\u0430\u043a\u0435\u0442\u0438 \u2014 \u0430\u0432\u0441\u0442\u0440\u0430\u043b\u0438\u0439\u0441\u043a\u0438\u044f\u0442 (Aussie) \u0442\u043e\u043a \u043d\u0430 Alex Ward, La Trobe University. \u041f\u0440\u0438 kHz \u043a\u043e\u0436\u0430\u0442\u0430 \u043f\u0440\u043e\u043f\u0443\u0441\u043a\u0430 \u0442\u043e\u043a\u0430 \u043f\u043e-\u043b\u0435\u0441\u043d\u043e, \u0430 \u043f\u0430\u043a\u0435\u0442\u0438\u0442\u0435 \u043e\u0442 2\u20134 ms \u0434\u0430\u0432\u0430\u0442 \u043d\u0430\u0439-\u0433\u043e\u043b\u044f\u043c\u0430\u0442\u0430 \u0441\u0438\u043b\u0430 (4 ms) \u0438\u043b\u0438 \u043d\u0430\u0439-\u0433\u043e\u043b\u044f\u043c \u043a\u043e\u043c\u0444\u043e\u0440\u0442 (2 ms) \u043e\u0442 kHz \u0442\u043e\u043a\u043e\u0432\u0435\u0442\u0435. \u0420\u0438\u0442\u044a\u043c\u044a\u0442 \u043d\u0430 \u043f\u0430\u043a\u0435\u0442\u0438\u0442\u0435 (2\u201380 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0430) \u0440\u0435\u0448\u0430\u0432\u0430 \u043a\u0430\u043a\u0432\u043e \u043f\u0440\u0430\u0432\u0438 \u043c\u0443\u0441\u043a\u0443\u043b\u044a\u0442: \u043f\u043e\u0442\u0440\u0435\u043f\u0432\u0430\u043d\u0435, \u0432\u0438\u0431\u0440\u0430\u0446\u0438\u044f \u0438\u043b\u0438 \u043f\u044a\u043b\u043d\u043e \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435. \u0423\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e \u0434\u0430\u0432\u0430 \u0435\u0434\u043d\u0430 \u0444\u043e\u0440\u043c\u0430 \u043d\u0430 \u0442\u043e\u043a\u0430 \u043d\u0430 \u0432\u0441\u0438\u0447\u043a\u0438 \u0437\u043e\u043d\u0438, \u0430 \u0441\u0438\u043b\u0430\u0442\u0430 \u2014 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u043e\u0442\u0434\u0435\u043b\u043d\u043e."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1825
    const-string v0, "\u0415\u0434\u043d\u0430 \u0437\u043e\u043d\u0430 \u043d\u0430\u0432\u0435\u0434\u043d\u044a\u0436"

    const-string v2, "\u0417\u043e\u043d\u0438\u0442\u0435 \u043d\u0438\u043a\u043e\u0433\u0430 \u043d\u0435 \u0440\u0430\u0431\u043e\u0442\u044f\u0442 \u0435\u0434\u043d\u043e\u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e: \u0440\u0435\u0434\u0443\u0432\u0430\u0442 \u0441\u0435 \u043e\u0442\u0434\u043e\u043b\u0443 \u043d\u0430\u0433\u043e\u0440\u0435 \u2014 \u043f\u0440\u0430\u0441\u0446\u0438\u0442\u0435 (\u0430\u043a\u043e \u0441\u0430 \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u0438), \u0434\u0432\u0430\u0442\u0430 \u043a\u0440\u0430\u043a\u0430 \u2014 \u0431\u0435\u0434\u0440\u043e \u0438 \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0441\u0442\u0440\u0430\u043d\u0430, \u043a\u043e\u0440\u0435\u043c \u2014 \u0441 \u043f\u043e\u043b\u043e\u0432\u0438\u043d \u0441\u0435\u043a\u0443\u043d\u0434\u0430 \u043f\u0430\u0443\u0437\u0430 \u043c\u0435\u0436\u0434\u0443 \u0442\u044f\u0445, \u0430 \u043f\u043e\u0447\u0438\u0432\u0430\u0449\u0430\u0442\u0430 \u0437\u043e\u043d\u0430 \u0435 \u0438\u0437\u043a\u043b\u044e\u0447\u0435\u043d\u0430. \u0423\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e \u043d\u044f\u043c\u0430 \u0433\u0430\u043b\u0432\u0430\u043d\u0438\u0447\u043d\u043e \u0440\u0430\u0437\u0434\u0435\u043b\u044f\u043d\u0435 \u043c\u0435\u0436\u0434\u0443 \u043a\u0430\u043d\u0430\u043b\u0438\u0442\u0435 \u0438 \u043f\u0440\u0438 Aussie \u0442\u043e\u043a\u0430 \u043f\u0430\u043a\u0435\u0442\u0438\u0442\u0435 \u043d\u0430 \u0437\u043e\u043d\u0438\u0442\u0435, \u043f\u0443\u0441\u043d\u0430\u0442\u0438 \u0437\u0430\u0435\u0434\u043d\u043e, \u0441\u0435 \u0437\u0430\u0441\u0442\u044a\u043f\u0432\u0430\u0442 \u043f\u0440\u0435\u0437 \u0446\u044f\u043b\u043e\u0442\u043e \u0432\u0440\u0435\u043c\u0435 \u2014 \u0442\u043e\u043a\u044a\u0442 \u0431\u0438 \u043c\u0438\u043d\u0430\u0432\u0430\u043b \u0438 \u043c\u0435\u0436\u0434\u0443 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438 \u043d\u0430 \u0440\u0430\u0437\u043b\u0438\u0447\u043d\u0438 \u0437\u043e\u043d\u0438 (\u043f\u0430\u0440\u0435\u043d\u0435 \u0432 \u0435\u0434\u043d\u0430 \u0442\u043e\u0447\u043a\u0430, \u043d\u0435\u0440\u0430\u0432\u043d\u0430 \u0441\u0438\u043b\u0430). \u041d\u0430 \u0441\u043c\u0435\u043d\u0438 \u0432\u0441\u0435\u043a\u0438 \u0442\u043e\u043a \u0441\u0435 \u0437\u0430\u0442\u0432\u0430\u0440\u044f \u0441\u0430\u043c\u043e \u043c\u0435\u0436\u0434\u0443 \u0441\u0432\u043e\u0438\u0442\u0435 \u0434\u0432\u0430 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0430. \u0412\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430 \u043f\u043e\u043b\u0443\u0447\u0430\u0432\u0430 \u043f\u044a\u043b\u043d\u043e\u0442\u043e \u0441\u0438 \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435 \u0438 \u043f\u043e\u0447\u0438\u0432\u043a\u0430\u0442\u0430, \u043a\u043e\u044f\u0442\u043e \u0444\u0438\u0437\u0438\u043e\u043b\u043e\u0433\u0438\u044f\u0442\u0430 \u0438\u0441\u043a\u0430 (\u043b\u0438\u0444\u0442\u0438\u043d\u0433: 6 \u0441 \u0440\u0430\u0431\u043e\u0442\u0430, \u2265 12 \u0441 \u043f\u043e\u0447\u0438\u0432\u043a\u0430)."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1831
    sget-object v2, Lcom/isaigu/gymapp/bodytech/DwModel;->KIND:[Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    array-length v3, v2

    const/4 v0, 0x0

    :goto_1e
    if-ge v0, v3, :cond_55

    aget-object v4, v2, v0

    .line 1832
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

    .line 1831
    add-int/lit8 v0, v0, 0x1

    goto :goto_1e

    .line 1834
    :cond_55
    const-string v0, "\u0421\u0438\u043b\u0430\u0442\u0430"

    const-string v2, "\u0412\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430 \u0438\u043c\u0430 \u0441\u0432\u043e\u044f \u0441\u0438\u043b\u0430, \u0432\u0434\u0438\u0433\u0430\u043d\u0430 \u043f\u043e \u0443\u0441\u0435\u0449\u0430\u043d\u0435\u0442\u043e \u043d\u0430 \u043a\u043b\u0438\u0435\u043d\u0442\u0430: \u0434\u0432\u0438\u0433\u0430\u0442\u0435\u043b\u043d\u0438\u0442\u0435 \u0444\u0430\u0437\u0438 \u2014 \u201e\u043d\u0430\u0439-\u0441\u0438\u043b\u043d\u043e\u0442\u043e \u0441\u044a\u043a\u0440\u0430\u0449\u0435\u043d\u0438\u0435, \u043a\u043e\u0435\u0442\u043e \u0441\u0435 \u0442\u044a\u0440\u043f\u0438 \u0441\u043f\u043e\u043a\u043e\u0439\u043d\u043e, \u0431\u0435\u0437 \u0431\u043e\u043b\u043a\u0430 \u0438 \u043f\u0430\u0440\u0435\u043d\u0435\u201c; \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0435\u0442\u043e \u2014 \u0441\u0430\u043c\u043e \u0438\u0437\u0442\u0440\u044a\u043f\u0432\u0430\u043d\u0435. Deep Wave \u043f\u043e\u043c\u043d\u0438 \u0441\u0438\u043b\u0430\u0442\u0430 \u043d\u0430 \u0432\u0441\u044f\u043a\u0430 \u0437\u043e\u043d\u0430 \u0437\u0430 \u0432\u0441\u0435\u043a\u0438 \u0432\u0438\u0434 \u0444\u0430\u0437\u0430 \u0438 \u0441\u043b\u0435\u0434\u0432\u0430\u0449\u0438\u044f \u043f\u044a\u0442 \u0437\u0430\u043f\u043e\u0447\u0432\u0430 \u043c\u0430\u043b\u043a\u043e \u043f\u043e-\u043d\u0438\u0441\u043a\u043e \u043e\u0442 \u043d\u0435\u044f. \u0423\u0441\u0438\u043b\u0432\u0430\u043d\u0435\u0442\u043e \u043d\u0430 \u043a\u0430\u043d\u0430\u043b\u0430 \u043e\u0442 \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u0423\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e bodytech \u0441\u0435 \u043f\u0440\u0438\u043b\u0430\u0433\u0430 \u043e\u0442\u0433\u043e\u0440\u0435."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1838
    const-string v0, "\u041a\u0443\u0440\u0441 \u0438 \u043f\u043e\u0447\u0438\u0432\u043a\u0430"

    const-string v2, "\u0414\u0432\u0438\u0433\u0430\u0442\u0435\u043b\u043d\u0438\u0442\u0435 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0438 \u2014 \u043f\u0440\u0435\u0437 \u043f\u043e\u043d\u0435 48 \u0447\u0430\u0441\u0430 (\u043c\u0443\u0441\u043a\u0443\u043b\u044a\u0442 \u0443\u043a\u0440\u0435\u043f\u0432\u0430 \u0432 \u043f\u043e\u0447\u0438\u0432\u043a\u0430\u0442\u0430), \u201e\u0410\u043d\u0442\u0438\u0435\u0439\u0434\u0436\u0438\u043d\u0433\u201c \u2014 \u043f\u0440\u0435\u0437 72; \u201e\u0414\u0440\u0435\u043d\u0430\u0436\u201c \u2014 \u0438 \u043f\u0440\u0435\u0437 \u0434\u0435\u043d. \u041f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430\u0442\u0430 \u0441\u0435 \u0431\u0440\u043e\u0438 \u0437\u0430 \u043a\u0443\u0440\u0441\u0430 \u043e\u0442 60 % \u043e\u0442 \u043f\u043b\u0430\u043d\u0430."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1840
    const-string v0, "\u041a\u0430\u043a\u0432\u043e \u0435 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e"

    const-string v2, "\u0415\u043b\u0435\u043a\u0442\u0440\u043e\u0441\u0442\u0438\u043c\u0443\u043b\u0430\u0446\u0438\u044f\u0442\u0430 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e \u0443\u0432\u0435\u043b\u0438\u0447\u0430\u0432\u0430 \u0441\u0438\u043b\u0430\u0442\u0430, \u043c\u0443\u0441\u043a\u0443\u043b\u043d\u0430\u0442\u0430 \u043c\u0430\u0441\u0430 \u0438 \u0441\u0438\u043d\u0442\u0435\u0437\u0430 \u043d\u0430 \u043c\u0443\u0441\u043a\u0443\u043b\u0435\u043d \u043f\u0440\u043e\u0442\u0435\u0438\u043d, \u0443\u0441\u0438\u043b\u0432\u0430 \u0432\u0435\u043d\u043e\u0437\u043d\u0438\u044f \u0438 \u043b\u0438\u043c\u0444\u043d\u0438\u044f \u043e\u0442\u0442\u043e\u043a \u0438 (\u0441 \u0443\u043f\u0440\u0430\u0436\u043d\u0435\u043d\u0438\u044f) \u043f\u0440\u0438\u0431\u0438\u0440\u0430 \u0434\u0438\u0430\u0441\u0442\u0430\u0437\u0430\u0442\u0430 \u0441\u043b\u0435\u0434 \u0440\u0430\u0436\u0434\u0430\u043d\u0435. kHz \u0442\u043e\u043a\u044a\u0442 \u043d\u0435 \u0435 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e \u043f\u043e-\u0441\u0438\u043b\u0435\u043d \u043e\u0442 \u043e\u0431\u0438\u043a\u043d\u043e\u0432\u0435\u043d\u0438\u0442\u0435 \u0438\u043c\u043f\u0443\u043b\u0441\u0438 \u2014 \u0441\u0440\u0430\u0432\u043d\u0438\u043c \u0435, \u0441 \u043f\u043e-\u0433\u043e\u043b\u044f\u043c \u043a\u043e\u043c\u0444\u043e\u0440\u0442 \u043f\u0440\u0438 2.5\u20134 kHz. \u041a\u043e\u043b\u0430\u0433\u0435\u043d\u044a\u0442 \u0438 \u0446\u0435\u043b\u0443\u043b\u0438\u0442\u044a\u0442 \u2014 \u043f\u043e\u0434\u043a\u0440\u0435\u043f\u0435\u043d\u0438 \u043d\u0435\u043f\u0440\u044f\u043a\u043e (\u043a\u0440\u044a\u0432\u043e\u0442\u043e\u043a, \u0434\u0440\u0435\u043d\u0430\u0436, \u043c\u0435\u0445\u0430\u043d\u0438\u0447\u0435\u043d \u0441\u0442\u0438\u043c\u0443\u043b). \u041c\u0430\u0437\u043d\u0438\u043d\u0438\u0442\u0435 \u043d\u0435 \u0441\u0435 \u0442\u043e\u043f\u044f\u0442 \u043b\u043e\u043a\u0430\u043b\u043d\u043e. Deep Wave \u0435 \u043a\u043e\u0437\u043c\u0435\u0442\u0438\u0447\u043d\u0430 \u0438 \u0443\u0435\u043b\u043d\u0435\u0441 \u043f\u0440\u043e\u0446\u0435\u0434\u0443\u0440\u0430, \u043d\u0435 \u043b\u0435\u0447\u0435\u043d\u0438\u0435."

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1845
    const-string v0, "\u041f\u0440\u043e\u0442\u0438\u0432\u043e\u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u044f"

    const-string v2, "\u041f\u0435\u0439\u0441\u043c\u0435\u0439\u043a\u044a\u0440, \u0434\u0435\u0444\u0438\u0431\u0440\u0438\u043b\u0430\u0442\u043e\u0440 \u0438\u043b\u0438 \u0434\u0440\u0443\u0433 \u0438\u043c\u043f\u043b\u0430\u043d\u0442\u0438\u0440\u0430\u043d \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u043d\u0435\u043d \u0443\u0440\u0435\u0434\n\u0411\u0440\u0435\u043c\u0435\u043d\u043d\u043e\u0441\u0442\n\u0415\u043f\u0438\u043b\u0435\u043f\u0441\u0438\u044f\n\u0422\u0440\u043e\u043c\u0431\u043e\u0437\u0430 \u0441\u0435\u0433\u0430 \u0438\u043b\u0438 \u0432 \u043c\u0438\u043d\u0430\u043b\u043e\u0442\u043e (\u043a\u0440\u0430\u043a\u0430\u0442\u0430)\n\u0410\u043a\u0442\u0438\u0432\u043d\u043e \u043e\u043d\u043a\u043e\u043b\u043e\u0433\u0438\u0447\u043d\u043e \u0437\u0430\u0431\u043e\u043b\u044f\u0432\u0430\u043d\u0435\n\u0422\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u0430, \u043e\u0441\u0442\u0440\u043e \u0432\u044a\u0437\u043f\u0430\u043b\u0435\u043d\u0438\u0435 \u0438\u043b\u0438 \u0438\u043d\u0444\u0435\u043a\u0446\u0438\u044f\n\u041c\u0435\u0442\u0430\u043b\u0435\u043d \u0438\u043c\u043f\u043b\u0430\u043d\u0442 \u0432 \u0437\u043e\u043d\u0430\u0442\u0430 \u043d\u0430 \u0435\u043b\u0435\u043a\u0442\u0440\u043e\u0434\u0438\u0442\u0435\n\u0420\u0430\u043d\u0430, \u0435\u043a\u0437\u0435\u043c\u0430, \u0438\u0437\u0433\u0430\u0440\u044f\u043d\u0435 \u0438\u043b\u0438 \u043f\u0440\u044f\u0441\u043d\u0430 \u043e\u043f\u0435\u0440\u0430\u0446\u0438\u044f \u0432 \u0437\u043e\u043d\u0430\u0442\u0430\n\u041d\u0435\u043a\u043e\u043d\u0442\u0440\u043e\u043b\u0438\u0440\u0430\u043d\u043e \u0432\u0438\u0441\u043e\u043a\u043e \u043a\u0440\u044a\u0432\u043d\u043e \u0438\u043b\u0438 \u0441\u044a\u0440\u0434\u0435\u0447\u043d\u043e \u0437\u0430\u0431\u043e\u043b\u044f\u0432\u0430\u043d\u0435\n\u041d\u0430\u0440\u0443\u0448\u0435\u043d\u0430 \u0447\u0443\u0432\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u043d\u043e\u0441\u0442 \u043d\u0430 \u043a\u043e\u0436\u0430\u0442\u0430 \u0432 \u0437\u043e\u043d\u0430\u0442\u0430"

    const-string v3, "\n"

    const-string v4, " \u00b7 "

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1846
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 1847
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

    .line 1131
    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_b

    move v0, v1

    .line 1136
    :goto_a
    return v0

    .line 1132
    :cond_b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->sessions(J)Ljava/util/List;

    move-result-object v3

    .line 1133
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    :goto_1a
    if-ltz v2, :cond_3d

    .line 1134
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

    .line 1133
    :cond_39
    add-int/lit8 v0, v2, -0x1

    move v2, v0

    goto :goto_1a

    :cond_3d
    move v0, v1

    .line 1136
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
    .line 613
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 614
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

    .line 615
    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v0

    .line 616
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

    .line 617
    :goto_2f
    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 616
    :cond_39
    const-string v0, "#"

    goto :goto_2f

    .line 619
    :cond_3c
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 620
    return-object v1
.end method

.method personChip(Lcom/isaigu/gymapp/bean/TrainUser;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;
    .registers 14

    .prologue
    const/4 v2, 0x0

    const/high16 v8, 0x42100000    # 36.0f

    const/high16 v1, 0x41800000    # 16.0f

    const/4 v7, -0x2

    .line 555
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 556
    const/16 v0, 0x10

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 557
    if-eqz p1, :cond_c1

    const/high16 v0, 0x40c00000    # 6.0f

    :goto_15
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {v6, v0, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 558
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

    .line 559
    if-eqz p1, :cond_5d

    .line 560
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

    .line 562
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

    .line 563
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 564
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 565
    const/high16 v1, 0x43160000    # 150.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 566
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 567
    if-eqz p1, :cond_a1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 568
    :cond_a1
    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 569
    invoke-virtual {v6, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 570
    invoke-static {v6}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 571
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42400000    # 48.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-direct {v0, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 572
    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 573
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 574
    return-object v6

    :cond_c1
    move v0, v1

    .line 557
    goto/16 :goto_15

    .line 562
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

    .line 755
    iput-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientSheet:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 756
    iput-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientList:Landroid/widget/LinearLayout;

    .line 757
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_64

    if-eqz p1, :cond_64

    iget-wide v4, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v4, v6

    if-nez v0, :cond_64

    move v3, v1

    .line 758
    :goto_16
    if-nez p1, :cond_69

    .line 759
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    .line 760
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->guestFemale:Z

    if-eqz v0, :cond_66

    const-string v0, "\u0413\u043e\u0441\u0442"

    :goto_22
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    .line 761
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->guestFemale:Z

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    .line 767
    :goto_28
    iput-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    .line 768
    if-nez v3, :cond_3a

    .line 769
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->ongoing(J)Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    move-result-object v0

    .line 770
    if-eqz v0, :cond_38

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 771
    :cond_38
    iput-boolean v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->contraHit:Z

    .line 773
    :cond_3a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-eqz v0, :cond_4a

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-boolean v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->fits(Lcom/isaigu/gymapp/bodytech/DwModel$Program;Z)Z

    move-result v0

    if-nez v0, :cond_4a

    iput-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 774
    :cond_4a
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    if-nez v0, :cond_7f

    .line 776
    invoke-static {v2}, Lcom/isaigu/gymapp/bodytech/DwModel;->forSex(Z)Ljava/util/List;

    move-result-object v0

    .line 777
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7f

    .line 778
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    .line 779
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toZones()V

    .line 784
    :goto_63
    return-void

    :cond_64
    move v3, v2

    .line 757
    goto :goto_16

    .line 760
    :cond_66
    const-string v0, "\u0413\u043e\u0441\u0442 \u00b7 \u043c\u044a\u0436"

    goto :goto_22

    .line 763
    :cond_69
    iget-wide v4, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iput-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    .line 764
    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->who:Ljava/lang/String;

    .line 765
    iget-object v0, p1, Lcom/isaigu/gymapp/bean/TrainUser;->gender:Lcom/isaigu/gymapp/bean/Gender;

    sget-object v4, Lcom/isaigu/gymapp/bean/Gender;->Male:Lcom/isaigu/gymapp/bean/Gender;

    if-eq v0, v4, :cond_7d

    move v0, v1

    :goto_7a
    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->female:Z

    goto :goto_28

    :cond_7d
    move v0, v2

    goto :goto_7a

    .line 783
    :cond_7f
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_63
.end method

.method pill(Ljava/lang/String;ZI)Landroid/widget/TextView;
    .registers 10

    .prologue
    const/high16 v4, 0x41800000    # 16.0f

    const/high16 v5, 0x41b00000    # 22.0f

    const/4 v3, 0x0

    .line 1197
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v2, 0x41600000    # 14.0f

    if-eqz p2, :cond_43

    const/4 v0, -0x1

    :goto_c
    invoke-static {v1, p1, v2, v0, p2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1198
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1199
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v1, v0, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1200
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1201
    if-eqz p2, :cond_48

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p3, v0, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 1202
    :goto_2f
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    int-to-float v3, v3

    .line 1201
    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1203
    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 1204
    return-object v1

    .line 1197
    :cond_43
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_c

    .line 1202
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

    .line 1042
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->card()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1043
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1044
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1045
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

    .line 1047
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

    .line 1048
    const v3, 0x3df5c28f    # 0.12f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1049
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1050
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1051
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    .line 1052
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    invoke-virtual {p0, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->fillStrip(Lcom/isaigu/gymapp/bodytech/DwArt$Strip;Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V

    .line 1053
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v4, 0x42180000    # 38.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1054
    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1055
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1056
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v4, v4, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v2

    .line 1057
    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-lez v0, :cond_15b

    if-lez v2, :cond_15b

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-lt v2, v0, :cond_138

    const-string v0, "\u041a\u0443\u0440\u0441\u044a\u0442 \u0435 \u043c\u0438\u043d\u0430\u0442 \u00b7 \u043f\u043e\u0434\u0434\u0440\u044a\u0436\u043a\u0430"

    .line 1059
    :goto_ac
    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-lez v3, :cond_106

    if-lez v2, :cond_106

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    if-ge v2, v3, :cond_106

    .line 1060
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1061
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1062
    invoke-virtual {p0, v10}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {v3, v8, v4, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1063
    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCol()I

    move-result v5

    invoke-virtual {p0, v2, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->courseDots(III)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1064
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

    .line 1065
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1067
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

    .line 1068
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v0, v8, v2, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1069
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1070
    return-object v1

    .line 1057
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

    .line 1058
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

    .line 1140
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->card()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1141
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppWeeks(J)I

    move-result v5

    .line 1142
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v6, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppCsection(J)Z

    move-result v6

    .line 1143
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

    .line 1144
    :goto_3d
    const/high16 v7, 0x41800000    # 16.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    .line 1143
    invoke-static {v2, v0, v7, v8, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1145
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v2, "\u041e\u0442 6-\u0430\u0442\u0430 \u0441\u0435\u0434\u043c\u0438\u0446\u0430 \u0438 \u0441 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 \u043e\u0442 \u043b\u0435\u043a\u0430\u0440; \u0441\u043b\u0435\u0434 \u0441\u0435\u043a\u0446\u0438\u043e \u043a\u043e\u0440\u0435\u043c\u044a\u0442 \u2014 \u043e\u0442 12-\u0430\u0442\u0430."

    const/high16 v7, 0x41400000    # 12.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v0, v2, v7, v8, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1147
    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/high16 v7, 0x41200000    # 10.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-virtual {v0, v1, v2, v1, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1148
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1149
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 1150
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

    .line 1151
    new-array v9, v9, [I

    fill-array-data v9, :array_10e

    move v0, v1

    .line 1152
    :goto_8a
    array-length v2, v8

    if-ge v0, v2, :cond_cd

    .line 1153
    if-ltz v5, :cond_cb

    invoke-static {v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->bucket(I)I

    move-result v2

    if-ne v2, v0, :cond_cb

    move v2, v3

    .line 1154
    :goto_96
    aget-object v10, v8, v0

    iget-object v11, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget v11, v11, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    invoke-virtual {p0, v10, v2, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->pill(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v2

    .line 1155
    new-instance v10, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v11, 0x12

    aget v12, v9, v0

    invoke-direct {v10, p0, v11, v12}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1156
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v11

    invoke-direct {v10, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1157
    const/high16 v11, 0x41000000    # 8.0f

    invoke-virtual {p0, v11}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1158
    invoke-virtual {v7, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1152
    add-int/lit8 v0, v0, 0x1

    goto :goto_8a

    .line 1143
    :cond_c3
    const-string v0, ""

    goto/16 :goto_35

    .line 1144
    :cond_c7
    const-string v0, "\u041a\u043e\u0433\u0430 \u0431\u0435\u0448\u0435 \u0440\u0430\u0436\u0434\u0430\u043d\u0435\u0442\u043e?"

    goto/16 :goto_3d

    :cond_cb
    move v2, v1

    .line 1153
    goto :goto_96

    .line 1160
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

    .line 1161
    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v5, 0x13

    if-eqz v6, :cond_10b

    :goto_f2
    invoke-direct {v2, p0, v5, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1162
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v13}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-direct {v1, v14, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1163
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1164
    return-object v4

    .line 1160
    :cond_108
    const-string v0, ""

    goto :goto_d6

    :cond_10b
    move v1, v3

    .line 1161
    goto :goto_f2

    .line 1151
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
    .line 870
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    if-ne v0, p1, :cond_12e

    const/4 v0, 0x1

    .line 871
    :goto_5
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v3, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 872
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 873
    const/16 v1, 0x10

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 874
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

    .line 875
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

    .line 876
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/4 v2, 0x7

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->indexOf(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)I

    move-result v5

    invoke-direct {v1, p0, v2, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 877
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 878
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget v5, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->glyph:I

    iget v6, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    invoke-direct {v1, v2, v5, v6}, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;-><init>(Landroid/content/Context;II)V

    .line 879
    iput-boolean v0, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->solid:Z

    .line 880
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42580000    # 54.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    const/high16 v6, 0x42580000    # 54.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 881
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 882
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 883
    const/16 v1, 0x50

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 884
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v6, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->name:Ljava/lang/String;

    const/high16 v7, 0x41880000    # 17.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v9, 0x1

    invoke-static {v1, v6, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 885
    const/4 v6, 0x1

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 886
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 887
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 888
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

    .line 890
    const v1, 0x3df5c28f    # 0.12f

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 891
    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x40000000    # 2.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-virtual {v6, v1, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 892
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 893
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 894
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->result:Ljava/lang/String;

    const/high16 v7, 0x41500000    # 13.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    const/4 v9, 0x0

    invoke-static {v1, v2, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 895
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 896
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 897
    const/4 v2, 0x0

    const/high16 v7, 0x40800000    # 4.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    const/4 v8, 0x0

    const/high16 v9, 0x40800000    # 4.0f

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v9

    invoke-virtual {v1, v2, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 898
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 899
    const-string v1, ""

    .line 900
    const/4 v2, 0x0

    :goto_122
    const/4 v7, 0x5

    if-ge v2, v7, :cond_158

    .line 901
    iget-object v7, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->zones:[Z

    aget-boolean v7, v7, v2

    if-nez v7, :cond_133

    .line 900
    :goto_12b
    add-int/lit8 v2, v2, 0x1

    goto :goto_122

    .line 870
    :cond_12e
    const/4 v0, 0x0

    goto/16 :goto_5

    .line 888
    :cond_131
    const/4 v1, 0x0

    goto :goto_cd

    .line 902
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

    .line 904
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

    .line 905
    iget-wide v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v10, 0x0

    cmp-long v2, v8, v10

    if-lez v2, :cond_1a8

    .line 906
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v7, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v2, v8, v9, v7}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v2

    .line 907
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

    .line 909
    :cond_1a8
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v7, 0x41400000    # 12.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    const/4 v9, 0x0

    invoke-static {v2, v1, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 910
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 911
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 912
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 913
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 914
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 915
    invoke-virtual {v4, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 916
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v5, -0x1

    invoke-direct {v1, v2, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 917
    if-eqz v0, :cond_258

    .line 918
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "i"

    const/high16 v2, 0x41600000    # 14.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v5, 0x1

    invoke-static {v0, v1, v2, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 919
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 920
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

    .line 921
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v2, 0x8

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->indexOf(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)I

    move-result v4

    invoke-direct {v0, p0, v2, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 922
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    const/16 v5, 0x35

    invoke-direct {v0, v2, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 923
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 924
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 925
    invoke-virtual {v3, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 926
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

    .line 928
    :cond_258
    return-object v3

    .line 907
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

    .line 920
    :cond_274
    const v0, 0x1a0b2348

    goto :goto_1fe
.end method

.method programInfo(Lcom/isaigu/gymapp/bodytech/DwModel$Program;)V
    .registers 11

    .prologue
    .line 1850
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

    .line 1851
    const-string v0, "\u0417\u0430 \u043a\u043e\u0433\u043e"

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->forWhom:Ljava/lang/String;

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1852
    const-string v0, "\u041a\u0430\u043a \u0434\u0435\u0439\u0441\u0442\u0432\u0430"

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->how:Ljava/lang/String;

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1853
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1854
    iget-object v3, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v4, v3

    const/4 v0, 0x0

    :goto_3c
    if-ge v0, v4, :cond_8e

    aget-object v5, v3, v0

    .line 1855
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

    .line 1856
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

    .line 1854
    add-int/lit8 v0, v0, 0x1

    goto :goto_3c

    .line 1858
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

    .line 1859
    const-string v0, "\u041a\u0430\u043a\u0432\u043e \u0435 \u0434\u043e\u043a\u0430\u0437\u0430\u043d\u043e"

    iget-object v2, p1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->evidence:Ljava/lang/String;

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V

    .line 1860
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

    .line 1861
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    .line 1862
    return-void
.end method

.method reshow(Landroid/app/Activity;)V
    .registers 4

    .prologue
    .line 211
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 217
    :goto_c
    return-void

    .line 212
    :cond_d
    if-eqz p1, :cond_11

    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    .line 213
    :cond_11
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->show()V
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_14} :catch_15

    goto :goto_c

    .line 214
    :catch_15
    move-exception v0

    .line 215
    const-string v1, "DwScreen.reshow"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c
.end method

.method round(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 8

    .prologue
    const/high16 v5, 0x41b00000    # 22.0f

    .line 397
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41880000    # 17.0f

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/4 v3, 0x1

    invoke-static {v0, p1, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 398
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 399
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

    .line 400
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 401
    return-object v0
.end method

.method scale(Landroid/view/View;)V
    .registers 10

    .prologue
    .line 743
    const/4 v1, 0x0

    .line 744
    :try_start_1
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_2d

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_2d

    .line 745
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/DwScreen;->allUsers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_15
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    if-eqz v0, :cond_45

    iget-wide v4, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iget-wide v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v3, v4, v6

    if-nez v3, :cond_45

    :goto_2b
    move-object v1, v0

    goto :goto_15

    .line 747
    :cond_2d
    if-eqz v1, :cond_35

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleScreen;->open(Landroid/app/Activity;Lcom/isaigu/gymapp/bean/TrainUser;)V

    .line 752
    :goto_34
    return-void

    .line 748
    :cond_35
    new-instance v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Open;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Open;-><init>()V

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Open;->onClick(Landroid/view/View;)V
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_3d} :catch_3e

    goto :goto_34

    .line 749
    :catch_3e
    move-exception v0

    .line 750
    const-string v1, "DwScreen.scale"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_34

    :cond_45
    move-object v0, v1

    goto :goto_2b
.end method

.method service()V
    .registers 4

    .prologue
    const/4 v2, 0x1

    .line 263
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

    .line 272
    :cond_13
    :goto_13
    return-void

    .line 264
    :cond_14
    sput-boolean v2, Lcom/isaigu/gymapp/widget/XemsDwMode;->service:Z

    .line 266
    :try_start_16
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const-string v1, "\u0421\u0435\u0440\u0432\u0438\u0437\u0435\u043d \u0440\u0435\u0436\u0438\u043c \u2014 \u0446\u044f\u043b\u043e\u0442\u043e \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0434\u043e \u0440\u0435\u0441\u0442\u0430\u0440\u0442"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_22} :catch_2f

    .line 269
    :goto_22
    sget-object v0, Lcom/isaigu/gymapp/widget/XemsDwMode;->onChange:Ljava/lang/Runnable;

    .line 270
    if-eqz v0, :cond_2b

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 271
    :cond_2b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->close()V

    goto :goto_13

    .line 267
    :catch_2f
    move-exception v0

    goto :goto_22
.end method

.method sheetText(Lcom/isaigu/gymapp/widget/XemsUi$Shell;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 1884
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v2, 0x41700000    # 15.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    const/4 v4, 0x1

    invoke-static {v0, p2, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 1885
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

    .line 1886
    iget-object v0, p1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1887
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v2, 0x41600000    # 14.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, p3, v2, v3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1888
    const/high16 v1, 0x40400000    # 3.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1889
    iget-object v1, p1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1890
    return-void

    .line 1885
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

    .line 175
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const v2, 0x103000a

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    .line 176
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 177
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 178
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt$Backdrop;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 180
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 181
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    .line 182
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 183
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->header:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42700000    # 60.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->content:Landroid/widget/FrameLayout;

    .line 185
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v6, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 186
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 187
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 188
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    .line 190
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 191
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->footer:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42800000    # 64.0f

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 194
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 195
    if-eqz v0, :cond_ce

    .line 196
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->bgTop:I

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 197
    invoke-virtual {v0, v6, v6}, Landroid/view/Window;->setLayout(II)V

    .line 199
    :cond_ce
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-virtual {v0, v8}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 200
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$BackKey;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 201
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 202
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->buildHeader()V

    .line 203
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 204
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->d:Landroid/app/Dialog;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsFullscreen;->showDialog(Landroid/app/Dialog;)V

    .line 205
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 206
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 207
    return-void
.end method

.method showSheet(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V
    .registers 4

    .prologue
    .line 1893
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const v1, 0x3f666666    # 0.9f

    invoke-static {v0, p1, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->fitHeight(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;F)V

    .line 1894
    iget-object v0, p1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsFullscreen;->showDialog(Landroid/app/Dialog;)V

    .line 1895
    return-void
.end method

.method startRun()V
    .registers 5

    .prologue
    .line 1248
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 1249
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->blocker()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 1250
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 1259
    :goto_d
    return-void

    .line 1253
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

    .line 1254
    :cond_27
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->mac:Ljava/lang/String;

    .line 1255
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    const/4 v1, 0x1

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->wave:I

    .line 1256
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->smooth()Z

    move-result v1

    iput-boolean v1, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    .line 1257
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->start()V

    .line 1258
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_d
.end method

.method status(J)Ljava/lang/String;
    .registers 10

    .prologue
    .line 697
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwStore;->last(J)Lcom/isaigu/gymapp/bodytech/DwStore$Entry;

    move-result-object v0

    .line 698
    if-nez v0, :cond_b

    const-string v0, "\u041d\u043e\u0432 \u0432 Deep Wave"

    .line 705
    :cond_a
    :goto_a
    return-object v0

    .line 699
    :cond_b
    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->prog:Ljava/lang/String;

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/DwModel;->byId(Ljava/lang/String;)Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    move-result-object v0

    .line 700
    if-nez v0, :cond_16

    const-string v0, "Deep Wave"

    goto :goto_a

    .line 701
    :cond_16
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v1, p1, p2, v2}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v1

    .line 702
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

    .line 703
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v1, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwStore;->readyAt(J)J

    move-result-wide v2

    .line 704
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

    .line 702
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

    .line 1475
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v2, 0x41c00000    # 24.0f

    if-lez p3, :cond_3b

    const/4 v0, -0x1

    :goto_c
    const/4 v3, 0x1

    invoke-static {v1, p1, v2, v0, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1476
    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1477
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 1478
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

    .line 1480
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Step;

    invoke-direct {v0, p0, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen$Step;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;I)V

    invoke-static {v1, v0, p3}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 1481
    return-object v1

    .line 1475
    :cond_3b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_c

    .line 1479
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

    .line 1913
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 1915
    const/4 v0, -0x1

    .line 1916
    packed-switch p2, :pswitch_data_7a

    .line 1931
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

    .line 1932
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    .line 1935
    :goto_28
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1936
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v0, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->ripple(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1937
    return-void

    .line 1918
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

    .line 1921
    :pswitch_4c
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    goto :goto_28

    .line 1924
    :pswitch_5a
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->danger:I

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    goto :goto_28

    .line 1927
    :pswitch_68
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1, v3, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 1928
    const v0, -0xe4ed00

    .line 1929
    goto :goto_28

    .line 1916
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
    .line 488
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    const/high16 v1, 0x41600000    # 14.0f

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    const/4 v3, 0x0

    invoke-static {v0, p1, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 489
    const/4 v1, 0x0

    const v2, 0x3f933333    # 1.15f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 490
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

    .line 669
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_d0

    iget-wide v0, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_d0

    move v0, v6

    .line 670
    :goto_14
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 671
    const/16 v1, 0x10

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 672
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v8, v1, v7, v2, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 673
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

    .line 674
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientSheet:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    if-eqz v0, :cond_d3

    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientSheet:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    invoke-direct {v0, p0, v1, v5, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen$SheetClick;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;Lcom/isaigu/gymapp/widget/XemsUi$Shell;II)V

    :goto_50
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 676
    invoke-static {v8}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 677
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/isaigu/gymapp/bean/TrainUser;->iconUrl:Ljava/lang/String;

    iget-wide v4, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-direct/range {v0 .. v5}, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    .line 678
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {p0, v9}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 679
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 680
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41800000    # 16.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v1, v2, v3, v4, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 681
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 682
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 683
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 684
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-wide v2, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-virtual {p0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->status(J)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41500000    # 13.0f

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v1, v2, v3, v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 685
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 686
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 687
    const/high16 v2, 0x40a00000    # 5.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    invoke-virtual {v1, v7, v2, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 688
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 689
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v7, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 690
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 691
    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 692
    return-object v8

    :cond_d0
    move v0, v7

    .line 669
    goto/16 :goto_14

    .line 675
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

    .line 648
    const/4 v0, 0x0

    move v4, v2

    .line 649
    :goto_9
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_64

    .line 650
    rem-int/lit8 v1, v4, 0x3

    if-nez v1, :cond_8e

    .line 651
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 652
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    if-nez v4, :cond_61

    move v0, v2

    :goto_1e
    invoke-static {v3, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v3, v1

    .line 654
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

    .line 655
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-direct {v5, v2, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 656
    rem-int/lit8 v1, v4, 0x3

    if-lez v1, :cond_4b

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 657
    :cond_4b
    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->tile(Lcom/isaigu/gymapp/bean/TrainUser;I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v3, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 649
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    move-object v0, v3

    goto :goto_9

    .line 652
    :cond_61
    const/16 v0, 0xa

    goto :goto_1e

    .line 659
    :cond_64
    if-eqz v0, :cond_8d

    .line 660
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    rem-int/lit8 v1, v1, 0x3

    :goto_6c
    if-lez v1, :cond_8d

    const/4 v3, 0x3

    if-ge v1, v3, :cond_8d

    .line 661
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v8}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    invoke-direct {v3, v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 662
    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 663
    new-instance v4, Landroid/view/View;

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 660
    add-int/lit8 v1, v1, 0x1

    goto :goto_6c

    .line 666
    :cond_8d
    return-void

    :cond_8e
    move-object v3, v0

    goto :goto_26
.end method

.method title(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 6

    .prologue
    .line 484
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

    .line 1241
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-wide v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwRun;->load(Lcom/isaigu/gymapp/bodytech/DwModel$Program;J)V

    .line 1242
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->whoName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->who:Ljava/lang/String;

    move v0, v1

    .line 1243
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

    .line 1244
    :cond_25
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    .line 1245
    return-void
.end method

.method toggleZone(I)V
    .registers 7

    .prologue
    const/4 v4, 0x2

    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 1222
    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-ne v2, v4, :cond_22

    .line 1223
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_e

    .line 1232
    :cond_d
    :goto_d
    return-void

    .line 1224
    :cond_e
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v3, v3, p1

    if-nez v3, :cond_20

    :goto_1a
    aput-boolean v0, v2, p1

    .line 1225
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_d

    :cond_20
    move v0, v1

    .line 1224
    goto :goto_1a

    .line 1226
    :cond_22
    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_d

    .line 1227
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

    .line 1228
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v2, v2, p1

    if-eqz v2, :cond_4b

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneCount()I

    move-result v2

    if-eq v2, v0, :cond_d

    .line 1229
    :cond_4b
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v3, v3, p1

    if-nez v3, :cond_5d

    :goto_57
    aput-boolean v0, v2, p1

    .line 1230
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    goto :goto_d

    :cond_5d
    move v0, v1

    .line 1229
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

    .line 405
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 406
    new-array v9, v1, [Ljava/lang/String;

    const-string v0, "\u041a\u043b\u0438\u0435\u043d\u0442 \u0438 \u0446\u0435\u043b"

    aput-object v0, v9, v3

    const-string v0, "\u0417\u043e\u043d\u0438 \u0438 \u0441\u0442\u0430\u0440\u0442"

    aput-object v0, v9, v2

    .line 407
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-le v0, v1, :cond_b3

    move v0, v1

    :goto_1a
    move v8, v3

    .line 408
    :goto_1b
    if-ge v8, v1, :cond_ef

    .line 409
    if-ne v8, v0, :cond_bd

    move v7, v2

    :goto_20
    if-ge v8, v0, :cond_c0

    move v4, v2

    .line 410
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

    .line 411
    if-eqz v7, :cond_da

    const/4 v5, -0x1

    move v6, v5

    :goto_42
    if-nez v7, :cond_46

    if-eqz v4, :cond_ea

    :cond_46
    move v5, v2

    .line 410
    :goto_47
    invoke-static {v10, v11, v12, v6, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 412
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 413
    invoke-virtual {p0, v14}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-virtual {p0, v14}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v10

    invoke-virtual {v5, v6, v3, v10, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 414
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

    .line 415
    :cond_7f
    if-eqz v4, :cond_93

    iget v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-ge v4, v13, :cond_93

    .line 416
    new-instance v6, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    if-nez v8, :cond_ed

    move v4, v2

    :goto_8a
    invoke-direct {v6, p0, v13, v4}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 417
    invoke-static {v5}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 419
    :cond_93
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x42100000    # 36.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 420
    if-lez v8, :cond_a9

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 421
    :cond_a9
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 408
    add-int/lit8 v4, v8, 0x1

    move v8, v4

    goto/16 :goto_1b

    .line 407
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

    .line 409
    goto/16 :goto_20

    :cond_c0
    move v4, v3

    goto/16 :goto_23

    .line 410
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

    .line 411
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

    .line 416
    goto :goto_8a

    .line 423
    :cond_ef
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->steps:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-lt v0, v13, :cond_12f

    const/16 v0, 0x8

    :goto_f7
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 424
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

    .line 425
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->chosen:Z

    if-eqz v0, :cond_134

    move v0, v3

    :goto_11f
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 426
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->clientChip:Landroid/widget/TextView;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    if-ge v1, v13, :cond_137

    :goto_128
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 427
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateSuit()V

    .line 428
    return-void

    :cond_12f
    move v0, v3

    .line 423
    goto :goto_f7

    .line 424
    :cond_131
    const-string v0, ""

    goto :goto_115

    .line 425
    :cond_134
    const/16 v0, 0x8

    goto :goto_11f

    :cond_137
    move v2, v3

    .line 426
    goto :goto_128
.end method

.method updateRun()V
    .registers 12

    .prologue
    .line 1493
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->step:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_9

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    if-nez v0, :cond_a

    .line 1592
    :cond_9
    :goto_9
    return-void

    .line 1494
    :cond_a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_16

    .line 1495
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_9

    .line 1498
    :cond_16
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    if-nez v0, :cond_21

    .line 1499
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->go(I)V

    goto :goto_9

    .line 1502
    :cond_21
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->kind()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v10

    .line 1503
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->totalSec()D

    move-result-wide v2

    .line 1504
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-wide v4, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iput-wide v4, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->elapsed:D

    .line 1505
    const/4 v1, 0x0

    .line 1506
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

    .line 1507
    :cond_47
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->live:F

    .line 1508
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget v1, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->liveColor:I

    .line 1509
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->minutes:[I

    .line 1510
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->ring:Lcom/isaigu/gymapp/bodytech/DwArt$Ring;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Ring;->invalidate()V

    .line 1511
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLeft:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-wide v4, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    sub-double v4, v2, v4

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->clock(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1512
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_1bb

    const-string v0, "\u041f\u0410\u0423\u0417\u0410"

    :goto_78
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1513
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvTotal:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1d4

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    :goto_88
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1514
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvPhase:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-gez v0, :cond_1da

    const-string v0, "\u0421\u0442\u0430\u0440\u0442\u2026"

    :goto_95
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1515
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

    .line 1516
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

    .line 1517
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvFeel:Landroid/widget/TextView;

    iget-object v1, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->feel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1518
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->rhythm:Lcom/isaigu/gymapp/bodytech/DwArt$Rhythm;

    if-eqz v0, :cond_135

    .line 1519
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

    .line 1522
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

    .line 1523
    iget v0, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->id:I

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/DwRun;->inPhase()D

    move-result-wide v2

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->smooth:Z

    invoke-static {v0, v2, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwModel;->squeeze(IDZ)Z

    move-result v1

    .line 1524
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

    .line 1525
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

    .line 1526
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    if-eqz v1, :cond_1f8

    const/4 v0, -0x1

    :goto_19b
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1527
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1531
    :goto_1a4
    const/4 v0, 0x0

    move v3, v0

    :goto_1a6
    const/4 v0, 0x5

    if-ge v3, v0, :cond_40e

    .line 1532
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v0, v0, v3

    if-eqz v0, :cond_1b7

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, v3

    if-nez v0, :cond_205

    .line 1531
    :cond_1b7
    :goto_1b7
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1a6

    .line 1512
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

    .line 1513
    :cond_1d4
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    goto/16 :goto_88

    .line 1514
    :cond_1da
    iget-object v0, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->name:Ljava/lang/String;

    goto/16 :goto_95

    .line 1515
    :cond_1de
    const v0, 0x3eb33333    # 0.35f

    goto/16 :goto_a8

    .line 1519
    :cond_1e3
    const/4 v8, 0x0

    goto/16 :goto_130

    .line 1524
    :cond_1e6
    const-string v0, "\u041e\u0422\u041f\u0423\u0421\u041d\u0418  "

    goto/16 :goto_161

    .line 1525
    :cond_1ea
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_1f4

    const v0, 0x33ffffff

    goto :goto_186

    :cond_1f4
    const v0, 0x330b2348

    goto :goto_186

    .line 1526
    :cond_1f8
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_19b

    .line 1529
    :cond_1fd
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvCue:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1a4

    .line 1533
    :cond_205
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v4, v0, v3

    .line 1534
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v0, v0, v3

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCol()I

    move-result v1

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->color:I

    .line 1535
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v0, v0, v3

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->level:[I

    aget v1, v1, v3

    int-to-float v1, v1

    const/high16 v2, 0x42700000    # 60.0f

    div-float/2addr v1, v2

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->level:F

    .line 1536
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v1, v0, v3

    if-eqz v4, :cond_37f

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v0, v0, v3

    :goto_231
    iput v0, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->live:F

    .line 1537
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v0, v0, v3

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->invalidate()V

    .line 1538
    invoke-static {v3}, Lcom/isaigu/gymapp/bodytech/DwRun;->hasChannel(I)Z

    move-result v0

    if-eqz v0, :cond_382

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, v3

    if-eqz v0, :cond_382

    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_382

    const/4 v0, 0x1

    move v1, v0

    .line 1539
    :goto_250
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownOn:[I

    aget v2, v0, v3

    if-eqz v4, :cond_386

    const/4 v0, 0x1

    :goto_257
    if-eq v2, v0, :cond_2a3

    .line 1541
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownOn:[I

    if-eqz v4, :cond_389

    const/4 v0, 0x1

    :goto_25e
    aput v0, v2, v3

    .line 1542
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneBtns:[Landroid/view/View;

    aget-object v2, v0, v3

    if-eqz v4, :cond_38c

    const/4 v0, 0x0

    :goto_267
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1543
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v2, v0, v3

    if-eqz v4, :cond_390

    const/4 v0, 0x0

    :goto_271
    invoke-virtual {v2, v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;->setVisibility(I)V

    .line 1544
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v0, v0, v3

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 1545
    const/4 v2, -0x2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 1546
    const/4 v2, 0x0

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1547
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v2, v2, v3

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1548
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    aget-object v2, v0, v3

    if-eqz v4, :cond_394

    const/4 v0, 0x0

    invoke-static {v3, v0}, Lcom/isaigu/gymapp/bodytech/DwRun;->channels(IZ)Ljava/lang/String;

    move-result-object v0

    :goto_296
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1550
    if-eqz v4, :cond_3aa

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v0, v0, v3

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1553
    :cond_2a3
    :goto_2a3
    if-eqz v4, :cond_2f6

    .line 1555
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v0, v0, v3

    const v2, 0x3ca3d70a    # 0.02f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_3bc

    const/4 v0, 0x1

    .line 1556
    :goto_2b3
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    aget-object v5, v2, v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_3bf

    const-string v2, "\u25cf  \u0440\u0430\u0431\u043e\u0442\u0438 \u0441\u0435\u0433\u0430"

    :goto_2c0
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "  \u00b7  "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v6, 0x0

    invoke-static {v3, v6}, Lcom/isaigu/gymapp/bodytech/DwRun;->channels(IZ)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1557
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    aget-object v2, v2, v3

    if-eqz v0, :cond_3c8

    iget v5, v10, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->color:I

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v6, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    if-eqz v0, :cond_3c3

    const v0, 0x3e4ccccd    # 0.2f

    :goto_2ef
    invoke-static {v5, v6, v0}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v0

    :goto_2f3
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1559
    :cond_2f6
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v2, v0, v3

    if-eqz v4, :cond_3ce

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

    :goto_315
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1560
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v2, v0, v3

    if-eqz v4, :cond_3d8

    const/high16 v0, 0x41f00000    # 30.0f

    :goto_320
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1561
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v2, v0, v3

    if-eqz v4, :cond_3dc

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    :goto_32d
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1562
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v2, v0, v3

    if-eqz v4, :cond_3e8

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_338
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1563
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v1, v0, v3

    if-eqz v4, :cond_3f3

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->live:[F

    aget v0, v0, v3

    const v2, 0x3d4ccccd    # 0.05f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_3f3

    .line 1564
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

    .line 1565
    invoke-static {v4, v5}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {p0, v5}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v5

    .line 1564
    invoke-static {v0, v2, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 1563
    :goto_37a
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_1b7

    .line 1536
    :cond_37f
    const/4 v0, 0x0

    goto/16 :goto_231

    .line 1538
    :cond_382
    const/4 v0, 0x0

    move v1, v0

    goto/16 :goto_250

    .line 1539
    :cond_386
    const/4 v0, 0x0

    goto/16 :goto_257

    .line 1541
    :cond_389
    const/4 v0, 0x0

    goto/16 :goto_25e

    .line 1542
    :cond_38c
    const/16 v0, 0x8

    goto/16 :goto_267

    .line 1543
    :cond_390
    const/16 v0, 0x8

    goto/16 :goto_271

    .line 1548
    :cond_394
    if-eqz v1, :cond_39a

    const-string v0, "\u0438\u0437\u043a\u043b\u044e\u0447\u0435\u043d\u0430 \u00b7 \u0434\u043e\u043a\u043e\u0441\u043d\u0438, \u0437\u0430 \u0434\u0430 \u044f \u0432\u043a\u043b\u044e\u0447\u0438\u0448"

    goto/16 :goto_296

    .line 1549
    :cond_39a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, v3

    if-eqz v0, :cond_3a6

    const-string v0, "\u043d\u044f\u043c\u0430 \u043a\u0430\u043d\u0430\u043b"

    goto/16 :goto_296

    :cond_3a6
    const-string v0, "\u043d\u0435 \u0435 \u0432 \u0442\u0430\u0437\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430"

    goto/16 :goto_296

    .line 1551
    :cond_3aa
    if-eqz v1, :cond_2a3

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aget-object v0, v0, v3

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v5, 0xa

    invoke-direct {v2, p0, v5, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto/16 :goto_2a3

    .line 1555
    :cond_3bc
    const/4 v0, 0x0

    goto/16 :goto_2b3

    .line 1556
    :cond_3bf
    const-string v2, "\u043f\u043e\u0447\u0438\u0432\u0430"

    goto/16 :goto_2c0

    .line 1557
    :cond_3c3
    const v0, 0x3ecccccd    # 0.4f

    goto/16 :goto_2ef

    :cond_3c8
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    goto/16 :goto_2f3

    .line 1559
    :cond_3ce
    if-eqz v1, :cond_3d4

    const-string v0, "+"

    goto/16 :goto_315

    :cond_3d4
    const-string v0, ""

    goto/16 :goto_315

    .line 1560
    :cond_3d8
    const/high16 v0, 0x41b00000    # 22.0f

    goto/16 :goto_320

    .line 1561
    :cond_3dc
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    const/16 v5, 0x99

    invoke-static {v0, v5}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v0

    goto/16 :goto_32d

    .line 1562
    :cond_3e8
    if-eqz v1, :cond_3ee

    const/high16 v0, 0x3f400000    # 0.75f

    goto/16 :goto_338

    :cond_3ee
    const v0, 0x3ecccccd    # 0.4f

    goto/16 :goto_338

    .line 1566
    :cond_3f3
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

    goto/16 :goto_37a

    .line 1568
    :cond_40e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-wide v2, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->elapsed:D

    iput-wide v2, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->elapsed:D

    .line 1569
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->minutes:[I

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->minutes:[I

    .line 1570
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->strip:Lcom/isaigu/gymapp/bodytech/DwArt$Strip;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Strip;->invalidate()V

    .line 1571
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_491

    const/4 v0, 0x1

    .line 1572
    :goto_42b
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_44f

    .line 1573
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_493

    const-string v1, "\u25b6  \u041f\u0440\u043e\u0434\u044a\u043b\u0436\u0438"

    :goto_435
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1574
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_496

    const/4 v1, 0x1

    :goto_43d
    invoke-virtual {p0, v2, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->style(Landroid/widget/TextView;I)V

    .line 1575
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->pauseBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    if-eqz v0, :cond_498

    const/16 v0, 0xd

    :goto_448
    const/4 v3, 0x0

    invoke-direct {v2, p0, v0, v3}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1577
    :cond_44f
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_473

    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_473

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-lez v0, :cond_473

    .line 1578
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopArmed:J

    .line 1579
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->stopBtn:Landroid/widget/TextView;

    const-string v1, "\u25a0  \u041a\u0440\u0430\u0439"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1581
    :cond_473
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    .line 1582
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    if-eqz v0, :cond_49b

    .line 1583
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1584
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_9

    .line 1571
    :cond_491
    const/4 v0, 0x0

    goto :goto_42b

    .line 1573
    :cond_493
    const-string v1, "\u275a\u275a  \u041f\u0430\u0443\u0437\u0430"

    goto :goto_435

    .line 1574
    :cond_496
    const/4 v1, 0x4

    goto :goto_43d

    .line 1575
    :cond_498
    const/16 v0, 0xc

    goto :goto_448

    .line 1586
    :cond_49b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v1}, Lcom/isaigu/gymapp/bodytech/DwStore;->count(JLjava/lang/String;)I

    move-result v0

    .line 1587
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

    if-lez v3, :cond_536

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

    :goto_4e5
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1588
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    if-ltz v0, :cond_539

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->cur:I

    add-int/lit8 v0, v0, 0x1

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwRun;->n:I

    if-ge v0, v3, :cond_539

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

    :goto_520
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1587
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1589
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_9

    .line 1587
    :cond_536
    const-string v0, ""

    goto :goto_4e5

    .line 1588
    :cond_539
    const-string v0, ""

    goto :goto_520
.end method

.method updateSuit()V
    .registers 5

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 431
    new-array v2, v0, [I

    .line 432
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/bodytech/BtBridge;->connectedMac(Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    .line 433
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-eqz v3, :cond_1b

    aget v2, v2, v1

    if-ne v2, v0, :cond_1b

    :goto_14
    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->training:Z

    .line 434
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    if-nez v0, :cond_1d

    .line 446
    :goto_1a
    return-void

    :cond_1b
    move v0, v1

    .line 433
    goto :goto_14

    .line 435
    :cond_1d
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    if-nez v0, :cond_32

    .line 436
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    const-string v1, "\u25cb  \u0421\u0432\u044a\u0440\u0436\u0438 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 437
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1a

    .line 438
    :cond_32
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->training:Z

    if-eqz v0, :cond_47

    .line 439
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    const-string v1, "\u25cf  \u041d\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 440
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1a

    .line 442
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

    .line 443
    :goto_5e
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u25cf  \u0423\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e \u2026"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 444
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitChip:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1a

    .line 442
    :cond_80
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->mac:Ljava/lang/String;

    goto :goto_5e
.end method

.method watchSuit()V
    .registers 5

    .prologue
    .line 276
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitWatch:Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 277
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitWatch:Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;

    const/16 v1, 0x384

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;->left:I

    .line 278
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->suitWatch:Lcom/isaigu/gymapp/bodytech/DwScreen$SuitWatch;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 279
    return-void
.end method

.method whoName()Ljava/lang/String;
    .registers 7

    .prologue
    .line 710
    iget-wide v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    if-nez v0, :cond_f

    :cond_c
    const-string v0, ""

    .line 712
    :goto_e
    return-object v0

    .line 711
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

    .line 712
    :cond_3a
    const-string v0, ""

    goto :goto_e
.end method

.method zoneCol()I
    .registers 3

    .prologue
    .line 1092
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

    .line 1392
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1393
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v0, :cond_14f

    const/4 v0, 0x6

    :goto_12
    iget-boolean v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v1, :cond_153

    const/16 v1, 0x2c

    .line 1394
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

    .line 1395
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

    .line 1396
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneCard:[Landroid/widget/LinearLayout;

    aput-object v3, v0, p1

    .line 1397
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1398
    const/16 v0, 0x10

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1399
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1400
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    sget-object v6, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v6, v6, p1

    const/high16 v7, 0x41880000    # 17.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    invoke-static {v5, v6, v7, v8, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 1401
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1402
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {p1, v9}, Lcom/isaigu/gymapp/bodytech/DwRun;->channels(IZ)Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41300000    # 11.0f

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v8, v8, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    invoke-static {v5, v6, v7, v8, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 1403
    const/high16 v6, 0x40000000    # 2.0f

    invoke-virtual {p0, v6}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v6

    invoke-virtual {v5, v9, v6, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1404
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1405
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneSub:[Landroid/widget/TextView;

    aput-object v5, v6, p1

    .line 1406
    new-instance v5, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v6, 0xa

    invoke-direct {v5, p0, v6, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1407
    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->shownOn:[I

    aput v10, v5, p1

    .line 1408
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v9, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1410
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 1411
    const/16 v0, 0x10

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1412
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

    .line 1413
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

    .line 1414
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v0, v0, p1

    const/16 v6, 0x11

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 1415
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->tvLevel:[Landroid/widget/TextView;

    aget-object v0, v0, p1

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42a80000    # 84.0f

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v7

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1416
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

    .line 1417
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1418
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneBtns:[Landroid/view/View;

    aput-object v5, v0, p1

    .line 1419
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1420
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    invoke-direct {v1, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwArt$Meter;-><init>(Landroid/content/Context;Lcom/isaigu/gymapp/bodytech/DwArt$Theme;)V

    aput-object v1, v0, p1

    .line 1421
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v0, :cond_15a

    const/high16 v0, 0x40a00000    # 5.0f

    :goto_136
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    invoke-direct {v1, v10, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1422
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->compactZ:Z

    if-eqz v0, :cond_15c

    :goto_141
    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v0

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1423
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->meter:[Lcom/isaigu/gymapp/bodytech/DwArt$Meter;

    aget-object v0, v0, p1

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1424
    return-object v3

    .line 1393
    :cond_14f
    const/16 v0, 0xa

    goto/16 :goto_12

    :cond_153
    const/16 v1, 0x34

    goto/16 :goto_18

    .line 1413
    :cond_157
    const/high16 v0, 0x41e00000    # 28.0f

    goto :goto_d9

    :cond_15a
    move v0, v2

    .line 1421
    goto :goto_136

    .line 1422
    :cond_15c
    const/high16 v2, 0x41000000    # 8.0f

    goto :goto_141
.end method

.method zoneLock(I)Ljava/lang/String;
    .registers 6

    .prologue
    .line 1081
    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwRun;->hasChannel(I)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "\u043d\u044f\u043c\u0430 \u043a\u0430\u043d\u0430\u043b \u2014 \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u0423\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e bodytech"

    .line 1087
    :goto_8
    return-object v0

    .line 1082
    :cond_9
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_14

    const-string v0, "\u043d\u0435 \u0435 \u0437\u0430 \u0442\u0430\u0437\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430"

    goto :goto_8

    .line 1083
    :cond_14
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->postpartum:Z

    if-eqz v0, :cond_37

    if-nez p1, :cond_37

    .line 1084
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-wide v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->uid:J

    invoke-virtual {v0, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->ppWeeks(J)I

    move-result v0

    .line 1085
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

    .line 1087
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

    .line 1096
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->zoneLock(I)Ljava/lang/String;

    move-result-object v4

    .line 1097
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->zoneOn:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_bf

    if-nez v4, :cond_bf

    move v0, v1

    .line 1098
    :goto_16
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 1099
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->prog:Lcom/isaigu/gymapp/bodytech/DwModel$Program;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    invoke-static {v3}, Lcom/isaigu/gymapp/bodytech/DwModel;->count([Z)I

    move-result v3

    const/4 v6, 0x4

    if-lt v3, v6, :cond_c2

    const/16 v3, 0xc

    .line 1100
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

    .line 1101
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

    .line 1102
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 1103
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    sget-object v3, Lcom/isaigu/gymapp/bodytech/DwModel;->ZONE:[Ljava/lang/String;

    aget-object v8, v3, p1

    if-eqz v4, :cond_c6

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    :goto_6e
    invoke-static {v7, v8, v11, v3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 1104
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v2, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1105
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

    .line 1106
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1107
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1109
    if-eqz v4, :cond_d8

    move-object v0, v4

    .line 1116
    :goto_96
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    invoke-static {v1, v0, v10, v3, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1117
    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1118
    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1119
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1120
    if-nez v4, :cond_11d

    .line 1121
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;

    const/16 v1, 0xa

    invoke-direct {v0, p0, v1, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen$Click;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;II)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1122
    invoke-static {v5}, Lcom/isaigu/gymapp/widget/XemsUi;->pressable(Landroid/view/View;)V

    .line 1126
    :goto_be
    return-object v5

    :cond_bf
    move v0, v2

    .line 1097
    goto/16 :goto_16

    .line 1099
    :cond_c2
    const/16 v3, 0x10

    goto/16 :goto_29

    .line 1103
    :cond_c6
    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->th:Lcom/isaigu/gymapp/bodytech/DwArt$Theme;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    goto :goto_6e

    .line 1105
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

    .line 1112
    :cond_d8
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->lastLevel(I)I

    move-result v3

    .line 1113
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-eq p1, v1, :cond_e5

    if-ne p1, v12, :cond_117

    :cond_e5
    const-string v0, "\u0431\u0435\u0434\u0440\u043e \u0438 \u0441\u0435\u0434\u0430\u043b\u0438\u0449\u0435 \u00b7 "

    :goto_e7
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1114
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

    .line 1113
    :cond_117
    const-string v0, ""

    goto :goto_e7

    .line 1114
    :cond_11a
    const-string v0, ""

    goto :goto_10e

    .line 1124
    :cond_11d
    const v0, 0x3f19999a    # 0.6f

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    goto :goto_be
.end method

.method zonesLine()Ljava/lang/String;
    .registers 4

    .prologue
    .line 1074
    const-string v0, ""

    .line 1075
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

    .line 1076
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
