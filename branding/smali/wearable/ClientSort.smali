.class public final Lcom/isaigu/gymapp/wearable/ClientSort;
.super Ljava/lang/Object;
.source "ClientSort.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/ClientSort$Order;,
        Lcom/isaigu/gymapp/wearable/ClientSort$Place;,
        Lcom/isaigu/gymapp/wearable/ClientSort$Sheet;,
        Lcom/isaigu/gymapp/wearable/ClientSort$Reset;,
        Lcom/isaigu/gymapp/wearable/ClientSort$Done;,
        Lcom/isaigu/gymapp/wearable/ClientSort$Entry;,
        Lcom/isaigu/gymapp/wearable/ClientSort$Pick;,
        Lcom/isaigu/gymapp/wearable/ClientSort$Open;
    }
.end annotation


# static fields
.field static final BAR_TAG:Ljava/lang/String; = "xems_client_sort"

.field static final DAY:J = 0x5265c00L

.field static final DEMO_ID:J = -0x1L

.field private static final FULL:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Object;",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field static final GUEST_TAG:Ljava/lang/String; = "xems_guest_scale"

.field static final PREFS:Ljava/lang/String; = "xems_client_view"

.field static final SORT_LAST:I = 0x1

.field static final SORT_MOST:I = 0x2

.field static final SORT_NAME:I = 0x0

.field static final SORT_NEW:I = 0x3

.field private static keepId:J

.field private static soon:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static stat:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Long;",
            "[J>;"
        }
    .end annotation
.end field

.field private static statAt:J


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .prologue
    const-wide/16 v2, -0x1

    .line 68
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/ClientSort;->FULL:Ljava/util/Map;

    .line 70
    sput-wide v2, Lcom/isaigu/gymapp/wearable/ClientSort;->keepId:J

    .line 72
    sput-wide v2, Lcom/isaigu/gymapp/wearable/ClientSort;->statAt:J

    .line 73
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/ClientSort;->stat:Ljava/util/Map;

    .line 206
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/ClientSort;->soon:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bar(Landroid/view/View;)V
    .registers 2

    .prologue
    .line 393
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/isaigu/gymapp/wearable/ClientSort;->bar(Landroid/view/View;Ljava/lang/Object;)V

    .line 394
    return-void
.end method

.method public static bar(Landroid/view/View;Ljava/lang/Object;)V
    .registers 4

    .prologue
    .line 398
    instance-of v0, p0, Landroid/widget/EditText;

    if-eqz v0, :cond_f

    .line 399
    new-instance v1, Lcom/isaigu/gymapp/wearable/ClientSort$Place;

    move-object v0, p0

    check-cast v0, Landroid/widget/EditText;

    invoke-direct {v1, v0, p1}, Lcom/isaigu/gymapp/wearable/ClientSort$Place;-><init>(Landroid/widget/EditText;Ljava/lang/Object;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 401
    :cond_f
    return-void
.end method

.method public static board(Landroid/content/Context;J)Ljava/util/List;
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "J)",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/ClientSort$Entry;",
            ">;"
        }
    .end annotation

    .prologue
    .line 716
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 718
    :try_start_5
    invoke-static {}, Lcom/isaigu/gymapp/wearable/Schedule;->users()Ljava/util/List;

    move-result-object v7

    .line 719
    invoke-static {}, Lcom/isaigu/gymapp/wearable/ClientSort;->busy()Ljava/util/Set;

    move-result-object v8

    .line 720
    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v8, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 721
    if-eqz p0, :cond_c0

    invoke-static/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/ClientSort;->stats(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v2

    move-object v5, v2

    .line 722
    :goto_1b
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 723
    const/4 v2, 0x0

    move v3, v2

    :goto_22
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :cond_55

    .line 724
    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/bean/TrainUser;

    .line 725
    if-eqz v2, :cond_c8

    iget-wide v10, v2, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    const-wide/16 v12, -0x1

    cmp-long v4, v10, v12

    if-nez v4, :cond_c8

    iget-wide v10, v2, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v8, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c8

    .line 726
    const/4 v3, 0x0

    invoke-static {v2, v3, v5}, Lcom/isaigu/gymapp/wearable/ClientSort;->entry(Lcom/isaigu/gymapp/bean/TrainUser;ILjava/util/Map;)Lcom/isaigu/gymapp/wearable/ClientSort$Entry;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 727
    iget-wide v2, v2, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 731
    :cond_55
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 732
    if-eqz p0, :cond_119

    invoke-static/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/Schedule;->canRead(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_119

    .line 733
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    .line 734
    invoke-virtual {v4, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 735
    const/16 v2, 0xb

    const/4 v3, 0x0

    invoke-virtual {v4, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 736
    const/16 v2, 0xc

    const/4 v3, 0x0

    invoke-virtual {v4, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 737
    const/16 v2, 0xd

    const/4 v3, 0x0

    invoke-virtual {v4, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 738
    const/16 v2, 0xe

    const/4 v3, 0x0

    invoke-virtual {v4, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 739
    invoke-virtual {v4}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    .line 740
    const-wide/32 v10, 0x5265c00

    add-long/2addr v10, v2

    move-object/from16 v0, p0

    invoke-static {v0, v2, v3, v10, v11}, Lcom/isaigu/gymapp/wearable/Schedule;->read(Landroid/content/Context;JJ)Ljava/util/List;

    move-result-object v10

    .line 741
    const/4 v2, 0x0

    move v4, v2

    :goto_90
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v2

    if-ge v4, v2, :cond_119

    .line 742
    invoke-interface {v10, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/wearable/Schedule$Appt;

    .line 743
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/Schedule$Appt;->user:Lcom/isaigu/gymapp/bean/TrainUser;

    if-eqz v3, :cond_bc

    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/Schedule$Appt;->user:Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v12, v3, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v9, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_bc

    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/Schedule$Appt;->user:Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v12, v3, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v8, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_cd

    .line 741
    :cond_bc
    :goto_bc
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_90

    .line 721
    :cond_c0
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    move-object v5, v2

    goto/16 :goto_1b

    .line 723
    :cond_c8
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto/16 :goto_22

    .line 746
    :cond_cd
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/Schedule$Appt;->user:Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v12, v3, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v7, v12, v13}, Lcom/isaigu/gymapp/wearable/ClientSort;->byId(Ljava/util/List;J)Lcom/isaigu/gymapp/bean/TrainUser;

    move-result-object v3

    .line 747
    if-eqz v3, :cond_114

    :goto_d7
    const/4 v11, 0x1

    invoke-static {v3, v11, v5}, Lcom/isaigu/gymapp/wearable/ClientSort;->entry(Lcom/isaigu/gymapp/bean/TrainUser;ILjava/util/Map;)Lcom/isaigu/gymapp/wearable/ClientSort$Entry;

    move-result-object v11

    .line 748
    iget-wide v12, v2, Lcom/isaigu/gymapp/wearable/Schedule$Appt;->begin:J

    iput-wide v12, v11, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->at:J

    .line 749
    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/NextClient;->done(Landroid/content/Context;Lcom/isaigu/gymapp/wearable/Schedule$Appt;)Z

    move-result v3

    if-nez v3, :cond_fb

    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/Schedule$Appt;->user:Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v12, v3, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    iget-wide v14, v2, Lcom/isaigu/gymapp/wearable/Schedule$Appt;->begin:J

    const-wide/32 v16, 0x2932e0

    sub-long v14, v14, v16

    move-object/from16 v0, p0

    invoke-static {v0, v12, v13, v14, v15}, Lcom/isaigu/gymapp/wearable/NextClient;->trainedSince(Landroid/content/Context;JJ)Z

    move-result v3

    if-eqz v3, :cond_117

    :cond_fb
    const/4 v3, 0x1

    :goto_fc
    iput-boolean v3, v11, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->done:Z

    .line 750
    invoke-interface {v6, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 751
    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/Schedule$Appt;->user:Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v2, v2, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_10c
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_10c} :catch_10d

    goto :goto_bc

    .line 774
    :catch_10d
    move-exception v2

    .line 775
    const-string v3, "ClientSort.board"

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 777
    :cond_113
    :goto_113
    return-object v6

    .line 747
    :cond_114
    :try_start_114
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/Schedule$Appt;->user:Lcom/isaigu/gymapp/bean/TrainUser;

    goto :goto_d7

    .line 749
    :cond_117
    const/4 v3, 0x0

    goto :goto_fc

    .line 754
    :cond_119
    sget-wide v2, Lcom/isaigu/gymapp/wearable/ClientSort;->keepId:J

    .line 755
    sput-wide p1, Lcom/isaigu/gymapp/wearable/ClientSort;->keepId:J
    :try_end_11d
    .catch Ljava/lang/Throwable; {:try_start_114 .. :try_end_11d} :catch_10d

    .line 758
    const/4 v4, 0x1

    :try_start_11e
    invoke-static {v7, v4}, Lcom/isaigu/gymapp/wearable/ClientSort;->view(Ljava/util/List;Z)Ljava/util/List;
    :try_end_121
    .catchall {:try_start_11e .. :try_end_121} :catchall_155

    move-result-object v4

    .line 760
    :try_start_122
    sput-wide v2, Lcom/isaigu/gymapp/wearable/ClientSort;->keepId:J

    .line 762
    const/4 v2, 0x0

    move v3, v2

    :goto_126
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :cond_159

    .line 763
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/bean/TrainUser;

    .line 764
    if-eqz v2, :cond_151

    iget-wide v10, v2, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v9, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_151

    .line 765
    const/4 v8, 0x2

    invoke-static {v2, v8, v5}, Lcom/isaigu/gymapp/wearable/ClientSort;->entry(Lcom/isaigu/gymapp/bean/TrainUser;ILjava/util/Map;)Lcom/isaigu/gymapp/wearable/ClientSort$Entry;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 766
    iget-wide v10, v2, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 762
    :cond_151
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_126

    .line 760
    :catchall_155
    move-exception v4

    sput-wide v2, Lcom/isaigu/gymapp/wearable/ClientSort;->keepId:J

    .line 761
    throw v4

    .line 770
    :cond_159
    move-wide/from16 v0, p1

    invoke-static {v7, v0, v1}, Lcom/isaigu/gymapp/wearable/ClientSort;->byId(Ljava/util/List;J)Lcom/isaigu/gymapp/bean/TrainUser;

    move-result-object v2

    .line 771
    if-eqz v2, :cond_113

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v9, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_113

    .line 772
    const/4 v3, 0x2

    invoke-static {v2, v3, v5}, Lcom/isaigu/gymapp/wearable/ClientSort;->entry(Lcom/isaigu/gymapp/bean/TrainUser;ILjava/util/Map;)Lcom/isaigu/gymapp/wearable/ClientSort$Entry;

    move-result-object v2

    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_173
    .catch Ljava/lang/Throwable; {:try_start_122 .. :try_end_173} :catch_10d

    goto :goto_113
.end method

.method static busy()Ljava/util/Set;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 321
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 323
    :try_start_7
    invoke-static {}, Lcom/isaigu/gymapp/mgr/DataMgr;->getInstance()Lcom/isaigu/gymapp/mgr/DataMgr;

    move-result-object v0

    .line 324
    if-eqz v0, :cond_34

    iget-object v0, v0, Lcom/isaigu/gymapp/mgr/DataMgr;->trainingUsers:Ljava/util/List;

    move-object v1, v0

    :goto_10
    move v4, v3

    .line 325
    :goto_11
    if-eqz v1, :cond_37

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_37

    .line 326
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    .line 327
    if-eqz v0, :cond_30

    iget-object v6, v0, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    if-eqz v6, :cond_30

    .line 328
    iget-object v0, v0, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v6, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_30} :catch_36

    .line 325
    :cond_30
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_11

    :cond_34
    move-object v1, v2

    .line 324
    goto :goto_10

    .line 331
    :catch_36
    move-exception v0

    .line 334
    :cond_37
    :try_start_37
    invoke-static {}, Lcom/isaigu/gymapp/wearable/WearableSyncHelper;->getItemManager()Lcom/isaigu/gymapp/train/TrainItemManager;

    move-result-object v0

    .line 335
    if-eqz v0, :cond_41

    invoke-virtual {v0}, Lcom/isaigu/gymapp/train/TrainItemManager;->getItemList()Ljava/util/List;

    move-result-object v2

    :cond_41
    move v1, v3

    .line 336
    :goto_42
    if-eqz v2, :cond_74

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_74

    .line 337
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/train/model/TrainItem;

    .line 338
    if-eqz v0, :cond_6f

    invoke-virtual {v0}, Lcom/isaigu/gymapp/train/model/TrainItem;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6f

    iget-object v3, v0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    if-eqz v3, :cond_6f

    iget-object v3, v0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v3, v3, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    if-eqz v3, :cond_6f

    .line 339
    iget-object v0, v0, Lcom/isaigu/gymapp/train/model/TrainItem;->data:Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v0, v0, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v6, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_6f
    .catch Ljava/lang/Throwable; {:try_start_37 .. :try_end_6f} :catch_73

    .line 336
    :cond_6f
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_42

    .line 342
    :catch_73
    move-exception v0

    .line 344
    :cond_74
    return-object v5
.end method

.method private static byId(Ljava/util/List;J)Lcom/isaigu/gymapp/bean/TrainUser;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/bean/TrainUser;",
            ">;J)",
            "Lcom/isaigu/gymapp/bean/TrainUser;"
        }
    .end annotation

    .prologue
    .line 792
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_1b

    .line 793
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    .line 794
    if-eqz v0, :cond_17

    iget-wide v2, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    cmp-long v2, v2, p1

    if-nez v2, :cond_17

    .line 798
    :goto_16
    return-object v0

    .line 792
    :cond_17
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    .line 798
    :cond_1b
    const/4 v0, 0x0

    goto :goto_16
.end method

.method private static cast(Ljava/lang/Object;)Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/bean/TrainUser;",
            ">;"
        }
    .end annotation

    .prologue
    .line 386
    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private static editedUser(Ljava/lang/Object;)J
    .registers 8

    .prologue
    const-wide/16 v4, -0x1

    .line 350
    if-nez p0, :cond_6

    move-wide v2, v4

    .line 363
    :goto_5
    return-wide v2

    .line 353
    :cond_6
    :try_start_6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getArguments"

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    .line 354
    if-nez v2, :cond_20

    move-wide v2, v4

    .line 355
    goto :goto_5

    .line 357
    :cond_20
    const-string v3, "data"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v3

    .line 358
    instance-of v2, v3, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    if-eqz v2, :cond_3a

    move-object v0, v3

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    move-object v2, v0

    iget-object v2, v2, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    if-eqz v2, :cond_3a

    .line 359
    check-cast v3, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;

    iget-object v2, v3, Lcom/isaigu/gymapp/bean/TrainUserProgramDataWrapper;->trainUser:Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v2, v2, Lcom/isaigu/gymapp/bean/TrainUser;->id:J
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_38} :catch_39

    goto :goto_5

    .line 361
    :catch_39
    move-exception v2

    :cond_3a
    move-wide v2, v4

    .line 363
    goto :goto_5
.end method

.method private static entry(Lcom/isaigu/gymapp/bean/TrainUser;ILjava/util/Map;)Lcom/isaigu/gymapp/wearable/ClientSort$Entry;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/isaigu/gymapp/bean/TrainUser;",
            "I",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Long;",
            "[J>;)",
            "Lcom/isaigu/gymapp/wearable/ClientSort$Entry;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 781
    new-instance v3, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;

    invoke-direct {v3}, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;-><init>()V

    .line 782
    iput-object p0, v3, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->user:Lcom/isaigu/gymapp/bean/TrainUser;

    .line 783
    iput p1, v3, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->group:I

    .line 784
    iget-wide v4, p0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    const-wide/16 v6, -0x1

    cmp-long v0, v4, v6

    if-nez v0, :cond_30

    move v0, v1

    :goto_14
    iput-boolean v0, v3, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->demo:Z

    .line 785
    iget-wide v4, p0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 786
    if-eqz v0, :cond_32

    aget-wide v4, v0, v2

    :goto_26
    iput-wide v4, v3, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->last:J

    .line 787
    if-eqz v0, :cond_2d

    aget-wide v0, v0, v1

    long-to-int v2, v0

    :cond_2d
    iput v2, v3, Lcom/isaigu/gymapp/wearable/ClientSort$Entry;->count:I

    .line 788
    return-object v3

    :cond_30
    move v0, v2

    .line 784
    goto :goto_14

    .line 786
    :cond_32
    const-wide/16 v4, 0x0

    goto :goto_26
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 367
    if-nez p0, :cond_4

    .line 381
    :cond_3
    :goto_3
    return-object v0

    .line 370
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    :goto_8
    if-eqz v1, :cond_3

    .line 372
    :try_start_a
    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 373
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 374
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_15
    .catch Ljava/lang/NoSuchFieldException; {:try_start_a .. :try_end_15} :catch_17
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_15} :catch_1d

    move-result-object v0

    goto :goto_3

    .line 375
    :catch_17
    move-exception v2

    .line 370
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_8

    .line 377
    :catch_1d
    move-exception v1

    goto :goto_3
.end method

.method public static filtersOn(Landroid/content/Context;)I
    .registers 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 823
    if-nez p0, :cond_5

    .line 827
    :goto_4
    return v2

    .line 826
    :cond_5
    const-string v0, "xems_client_view"

    invoke-virtual {p0, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 827
    const-string v0, "sex"

    invoke-interface {v4, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_29

    move v0, v1

    :goto_14
    const-string v3, "act"

    invoke-interface {v4, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-eqz v3, :cond_2b

    move v3, v1

    :goto_1d
    add-int/2addr v0, v3

    const-string v3, "goal"

    invoke-interface {v4, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-eqz v3, :cond_2d

    :goto_26
    add-int v2, v0, v1

    goto :goto_4

    :cond_29
    move v0, v2

    goto :goto_14

    :cond_2b
    move v3, v2

    goto :goto_1d

    :cond_2d
    move v1, v2

    goto :goto_26
.end method

.method static forPad(Ljava/util/List;Z)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/bean/TrainUser;",
            ">;Z)",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/bean/TrainUser;",
            ">;"
        }
    .end annotation

    .prologue
    .line 133
    :try_start_0
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/ClientSort;->view(Ljava/util/List;Z)Ljava/util/List;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_5

    move-result-object v0

    .line 135
    :goto_4
    return-object v0

    .line 134
    :catch_5
    move-exception v0

    .line 135
    if-eqz p0, :cond_e

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_4

    :cond_e
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_4
.end method

.method static goalIndex(Lcom/isaigu/gymapp/bean/TrainUser;)I
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 235
    :try_start_1
    invoke-static {p0}, Lcom/isaigu/gymapp/ai/AiProfile;->of(Lcom/isaigu/gymapp/bean/TrainUser;)Lcom/isaigu/gymapp/ai/AiProfile;

    move-result-object v1

    .line 236
    if-eqz v1, :cond_b

    iget-object v2, v1, Lcom/isaigu/gymapp/ai/AiProfile;->goal:Lcom/isaigu/gymapp/ai/AiModel$Goal;

    if-nez v2, :cond_c

    .line 243
    :cond_b
    :goto_b
    return v0

    .line 239
    :cond_c
    iget-object v1, v1, Lcom/isaigu/gymapp/ai/AiProfile;->goal:Lcom/isaigu/gymapp/ai/AiModel$Goal;

    .line 240
    sget-object v2, Lcom/isaigu/gymapp/ai/AiModel$Goal;->FAT:Lcom/isaigu/gymapp/ai/AiModel$Goal;

    if-ne v1, v2, :cond_14

    const/4 v0, 0x2

    goto :goto_b

    :cond_14
    sget-object v2, Lcom/isaigu/gymapp/ai/AiModel$Goal;->MASSAGE:Lcom/isaigu/gymapp/ai/AiModel$Goal;

    if-ne v1, v2, :cond_1a

    const/4 v0, 0x3

    goto :goto_b

    :cond_1a
    sget-object v2, Lcom/isaigu/gymapp/ai/AiModel$Goal;->DRAIN:Lcom/isaigu/gymapp/ai/AiModel$Goal;

    if-ne v1, v2, :cond_20

    const/4 v0, 0x4

    goto :goto_b

    .line 241
    :cond_20
    sget-object v0, Lcom/isaigu/gymapp/ai/AiModel$Goal;->CELLULITE:Lcom/isaigu/gymapp/ai/AiModel$Goal;
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_22} :catch_28

    if-ne v1, v0, :cond_26

    const/4 v0, 0x5

    goto :goto_b

    :cond_26
    const/4 v0, 0x1

    goto :goto_b

    .line 242
    :catch_28
    move-exception v1

    goto :goto_b
.end method

.method static guestChip(Landroid/content/Context;)Landroid/widget/TextView;
    .registers 6

    .prologue
    const/high16 v4, 0x41600000    # 14.0f

    const/4 v3, 0x0

    .line 480
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u2696  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u0413\u043e\u0441\u0442"

    const-string v2, "Guest"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/ClientSort;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-static {p0, v0, v3, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v0

    .line 481
    const-string v1, "xems_guest_scale"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 482
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 483
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 484
    invoke-static {p0, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 485
    const-string v1, "\u041a\u0430\u043d\u0442\u0430\u0440 \u0437\u0430 \u0433\u043e\u0441\u0442 \u0431\u0435\u0437 \u043f\u0440\u043e\u0444\u0438\u043b"

    const-string v2, "Scale for a guest without a profile"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/ClientSort;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 486
    new-instance v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Open;

    invoke-direct {v1}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Open;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 487
    return-object v0
.end method

.method public static list(Ljava/util/List;)Ljava/util/List;
    .registers 3

    .prologue
    .line 86
    if-nez p0, :cond_4

    .line 87
    const/4 p0, 0x0

    .line 92
    :goto_3
    return-object p0

    .line 89
    :cond_4
    const/4 v0, 0x0

    :try_start_5
    invoke-static {p0, v0}, Lcom/isaigu/gymapp/wearable/ClientSort;->view(Ljava/util/List;Z)Ljava/util/List;
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_8} :catch_a

    move-result-object p0

    goto :goto_3

    .line 90
    :catch_a
    move-exception v0

    .line 91
    const-string v1, "ClientSort.list"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method public static mark(Landroid/widget/TextView;Lcom/isaigu/gymapp/bean/TrainUser;)V
    .registers 10

    .prologue
    .line 214
    if-eqz p1, :cond_15

    :try_start_2
    sget-object v0, Lcom/isaigu/gymapp/wearable/ClientSort;->soon:Ljava/util/Map;

    iget-wide v2, p1, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 215
    :goto_10
    if-eqz p0, :cond_14

    if-nez v0, :cond_17

    .line 230
    :cond_14
    :goto_14
    return-void

    .line 214
    :cond_15
    const/4 v0, 0x0

    goto :goto_10

    .line 218
    :cond_17
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 219
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    const-wide/32 v6, 0xea60

    add-long/2addr v2, v6

    cmp-long v1, v4, v2

    if-gtz v1, :cond_8e

    const-string v0, "\u0441\u0435\u0433\u0430"

    const-string v1, "now"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/ClientSort;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 221
    :goto_2f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "   \u23f0 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 222
    new-instance v1, Landroid/text/SpannableString;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 223
    invoke-virtual {v1}, Landroid/text/SpannableString;->length()I

    move-result v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int v0, v2, v0

    .line 224
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    invoke-direct {v2, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableString;->length()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 225
    new-instance v2, Landroid/text/style/StyleSpan;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableString;->length()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 226
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_86
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_86} :catch_87

    goto :goto_14

    .line 227
    :catch_87
    move-exception v0

    .line 228
    const-string v1, "ClientSort.mark"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_14

    .line 220
    :cond_8e
    :try_start_8e
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-direct {v2, v4, v5}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    :try_end_a5
    .catch Ljava/lang/Throwable; {:try_start_8e .. :try_end_a5} :catch_87

    move-result-object v0

    goto :goto_2f
.end method

.method static name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 283
    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->name:Ljava/lang/String;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_19

    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->name:Ljava/lang/String;

    .line 284
    :goto_12
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_18
    return-object v0

    .line 283
    :cond_19
    iget-object v0, p0, Lcom/isaigu/gymapp/bean/TrainUser;->nickName:Ljava/lang/String;

    goto :goto_12

    .line 284
    :cond_1c
    const-string v0, ""

    goto :goto_18
.end method

.method public static nameOf(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 803
    if-eqz p0, :cond_7

    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/ClientSort;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v0

    :goto_6
    return-object v0

    :cond_7
    const-string v0, ""

    goto :goto_6
.end method

.method static paint(Landroid/widget/TextView;)V
    .registers 9

    .prologue
    const/high16 v7, 0x41600000    # 14.0f

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 492
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 493
    const-string v0, "xems_client_view"

    invoke-virtual {v4, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 494
    const-string v0, "sex"

    invoke-interface {v5, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_9d

    move v0, v1

    :goto_17
    const-string v3, "act"

    invoke-interface {v5, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-eqz v3, :cond_a0

    move v3, v1

    :goto_20
    add-int/2addr v3, v0

    .line 495
    const-string v0, "goal"

    invoke-interface {v5, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_a3

    move v0, v1

    :goto_2a
    add-int/2addr v3, v0

    .line 496
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u21c5  "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "sort"

    invoke-interface {v5, v6, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/ClientSort;->sortShort(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-lez v3, :cond_a5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "  \u00b7 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_59
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 497
    if-lez v3, :cond_a8

    .line 498
    :goto_63
    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    invoke-static {v4, v0, v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->chip(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v1

    .line 499
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 500
    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 501
    invoke-virtual {v1}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 502
    invoke-virtual {v1}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 503
    const/16 v0, 0x11

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 504
    invoke-static {v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p0, v0, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 505
    const-string v0, "\u041f\u043e\u0434\u0440\u0435\u0434\u0438 \u0438 \u0444\u0438\u043b\u0442\u0440\u0438\u0440\u0430\u0439 \u043a\u043b\u0438\u0435\u043d\u0442\u0438\u0442\u0435"

    const-string v1, "Sort and filter the clients"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/ClientSort;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 506
    return-void

    :cond_9d
    move v0, v2

    .line 494
    goto/16 :goto_17

    :cond_a0
    move v3, v2

    goto/16 :goto_20

    :cond_a3
    move v0, v2

    .line 495
    goto :goto_2a

    .line 496
    :cond_a5
    const-string v0, ""

    goto :goto_59

    :cond_a8
    move v1, v2

    .line 497
    goto :goto_63
.end method

.method public static pick(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 102
    if-nez p1, :cond_5

    move-object p1, v0

    .line 126
    :goto_4
    return-object p1

    .line 105
    :cond_5
    :try_start_5
    const-string v1, "this$0"

    invoke-static {p0, v1}, Lcom/isaigu/gymapp/wearable/ClientSort;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 106
    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/ClientSort;->editedUser(Ljava/lang/Object;)J

    move-result-wide v4

    sput-wide v4, Lcom/isaigu/gymapp/wearable/ClientSort;->keepId:J

    .line 107
    if-eqz v2, :cond_49

    const-string v0, "trainUsers"

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/wearable/ClientSort;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    .line 108
    :goto_1a
    if-ne v1, p1, :cond_63

    .line 109
    sget-object v0, Lcom/isaigu/gymapp/wearable/ClientSort;->FULL:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    .line 111
    if-eqz v0, :cond_4b

    const/4 v3, 0x0

    aget-object v3, v0, v3

    if-ne v3, v1, :cond_4b

    .line 112
    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/ClientSort;->cast(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 117
    :goto_32
    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/ClientSort;->view(Ljava/util/List;Z)Ljava/util/List;

    move-result-object v0

    .line 118
    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/ClientSort;->cast(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 119
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 120
    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_41} :catch_42

    goto :goto_4

    .line 124
    :catch_42
    move-exception v0

    .line 125
    const-string v1, "ClientSort.pick"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4

    :cond_49
    move-object v1, v0

    .line 107
    goto :goto_1a

    .line 114
    :cond_4b
    :try_start_4b
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/ClientSort;->cast(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 115
    sget-object v3, Lcom/isaigu/gymapp/wearable/ClientSort;->FULL:Ljava/util/Map;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v1, 0x1

    aput-object v0, v4, v1

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_32

    .line 123
    :cond_63
    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/isaigu/gymapp/wearable/ClientSort;->view(Ljava/util/List;Z)Ljava/util/List;
    :try_end_67
    .catch Ljava/lang/Throwable; {:try_start_4b .. :try_end_67} :catch_42

    move-result-object p1

    goto :goto_4
.end method

.method static refresh(Landroid/widget/EditText;Ljava/lang/Object;)V
    .registers 5

    .prologue
    .line 678
    if-eqz p1, :cond_4b

    :try_start_2
    sget-object v0, Lcom/isaigu/gymapp/wearable/ClientSort;->FULL:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    .line 679
    :goto_a
    if-eqz v0, :cond_32

    const/4 v1, 0x0

    aget-object v1, v0, v1

    instance-of v1, v1, Ljava/util/List;

    if-eqz v1, :cond_32

    const/4 v1, 0x0

    aget-object v1, v0, v1

    const-string v2, "trainUsers"

    invoke-static {p1, v2}, Lcom/isaigu/gymapp/wearable/ClientSort;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_32

    .line 680
    const/4 v1, 0x0

    aget-object v1, v0, v1

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/ClientSort;->cast(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 681
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 682
    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/ClientSort;->cast(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 684
    :cond_32
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 685
    if-eqz v0, :cond_4d

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3c
    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 686
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 690
    :goto_4a
    return-void

    .line 678
    :cond_4b
    const/4 v0, 0x0

    goto :goto_a

    .line 685
    :cond_4d
    const-string v0, ""
    :try_end_4f
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_4f} :catch_50

    goto :goto_3c

    .line 687
    :catch_50
    move-exception v0

    .line 688
    const-string v1, "ClientSort.refresh"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4a
.end method

.method public static setSort(Landroid/content/Context;I)V
    .registers 4

    .prologue
    .line 812
    if-eqz p0, :cond_16

    .line 813
    const-string v0, "xems_client_view"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sort"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 815
    :cond_16
    return-void
.end method

.method static sheet(Landroid/app/Activity;Landroid/widget/EditText;Ljava/lang/Object;Landroid/widget/TextView;)V
    .registers 10

    .prologue
    .line 538
    :try_start_0
    const-string v0, "\u041f\u043e\u0434\u0440\u0435\u0434\u0438 \u0438 \u0444\u0438\u043b\u0442\u0440\u0438\u0440\u0430\u0439"

    const-string v1, "Sort and filter"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/ClientSort;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u0412\u0430\u0436\u0438 \u0438 \u0437\u0430 \u0441\u043f\u0438\u0441\u044a\u043a\u0430 \u0441 \u043a\u043b\u0438\u0435\u043d\u0442\u0438, \u0438 \u0437\u0430 \u0438\u0437\u0431\u043e\u0440\u0430 \u043f\u0440\u0435\u0434\u0438 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430"

    const-string v2, "Applies to the client list and to the picker before a training"

    .line 539
    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/ClientSort;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x2f8

    .line 538
    invoke-static {p0, v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v2

    .line 541
    new-instance v0, Lcom/isaigu/gymapp/wearable/ClientSort$Sheet;

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/ClientSort$Sheet;-><init>(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;Landroid/widget/EditText;Ljava/lang/Object;Landroid/widget/TextView;)V

    .line 542
    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/ClientSort$Sheet;->build()V

    .line 543
    const-string v1, "\u0418\u0437\u0447\u0438\u0441\u0442\u0438"

    const-string v3, "Reset"

    invoke-static {v1, v3}, Lcom/isaigu/gymapp/wearable/ClientSort;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x3

    invoke-static {p0, v1, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 544
    new-instance v3, Lcom/isaigu/gymapp/wearable/ClientSort$Reset;

    invoke-direct {v3, v0}, Lcom/isaigu/gymapp/wearable/ClientSort$Reset;-><init>(Lcom/isaigu/gymapp/wearable/ClientSort$Sheet;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 545
    iget-object v0, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 546
    iget-object v0, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUi;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 547
    const-string v0, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v1, "Done"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/ClientSort;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 548
    new-instance v1, Lcom/isaigu/gymapp/wearable/ClientSort$Done;

    invoke-direct {v1, v2}, Lcom/isaigu/gymapp/wearable/ClientSort$Done;-><init>(Lcom/isaigu/gymapp/widget/XemsUi$Shell;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 549
    iget-object v1, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 550
    const v0, 0x3f6b851f    # 0.92f

    invoke-static {p0, v2, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->fitHeight(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;F)V

    .line 551
    iget-object v0, v2, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_end_6a
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_6a} :catch_6b

    .line 555
    :goto_6a
    return-void

    .line 552
    :catch_6b
    move-exception v0

    .line 553
    const-string v1, "ClientSort.sheet"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6a
.end method

.method public static sortLabel(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 818
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/ClientSort;->sortShort(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static sortOf(Landroid/content/Context;)I
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 808
    if-eqz p0, :cond_f

    const-string v1, "xems_client_view"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "sort"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    :cond_f
    return v0
.end method

.method static sortShort(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 509
    packed-switch p0, :pswitch_data_28

    .line 513
    const-string v0, "\u0410\u2013\u042f"

    const-string v1, "A\u2013Z"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/ClientSort;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_b
    return-object v0

    .line 510
    :pswitch_c
    const-string v0, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0430"

    const-string v1, "Last"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/ClientSort;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 511
    :pswitch_15
    const-string v0, "\u041d\u0430\u0439-\u0440\u0435\u0434\u043e\u0432\u043d\u0438"

    const-string v1, "Most"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/ClientSort;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 512
    :pswitch_1e
    const-string v0, "\u041d\u043e\u0432\u0438"

    const-string v1, "Newest"

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/ClientSort;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 509
    nop

    :pswitch_data_28
    .packed-switch 0x1
        :pswitch_c
        :pswitch_15
        :pswitch_1e
    .end packed-switch
.end method

.method static declared-synchronized stats(Landroid/content/Context;)Ljava/util/Map;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Long;",
            "[J>;"
        }
    .end annotation

    .prologue
    const-wide/16 v2, 0x0

    const/4 v0, 0x0

    .line 290
    const-class v4, Lcom/isaigu/gymapp/wearable/ClientSort;

    monitor-enter v4

    :try_start_6
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/SessionStore;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v5

    const-string v6, "index.json"

    invoke-direct {v1, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 291
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_20

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v6

    xor-long/2addr v2, v6

    .line 292
    :cond_20
    sget-wide v6, Lcom/isaigu/gymapp/wearable/ClientSort;->statAt:J

    cmp-long v1, v2, v6

    if-nez v1, :cond_2a

    .line 293
    sget-object v0, Lcom/isaigu/gymapp/wearable/ClientSort;->stat:Ljava/util/Map;
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_28} :catch_7d
    .catchall {:try_start_6 .. :try_end_28} :catchall_86

    .line 316
    :goto_28
    monitor-exit v4

    return-object v0

    .line 295
    :cond_2a
    :try_start_2a
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 296
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/SessionStore;->index(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v6

    move v1, v0

    .line 297
    :goto_34
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v1, v0, :cond_81

    .line 298
    invoke-virtual {v6, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 299
    if-nez v0, :cond_44

    .line 297
    :goto_40
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_34

    .line 302
    :cond_44
    const-string v7, "userId"

    const-wide/16 v8, -0x1

    invoke-virtual {v0, v7, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    .line 303
    const-string v7, "start"

    const-wide/16 v10, 0x0

    invoke-virtual {v0, v7, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 304
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 305
    if-nez v0, :cond_6a

    .line 306
    const/4 v0, 0x2

    new-array v0, v0, [J

    .line 307
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v5, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    :cond_6a
    const/4 v7, 0x0

    const/4 v8, 0x0

    aget-wide v8, v0, v8

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    aput-wide v8, v0, v7

    .line 310
    const/4 v7, 0x1

    aget-wide v8, v0, v7

    const-wide/16 v10, 0x1

    add-long/2addr v8, v10

    aput-wide v8, v0, v7
    :try_end_7c
    .catch Ljava/lang/Throwable; {:try_start_2a .. :try_end_7c} :catch_7d
    .catchall {:try_start_2a .. :try_end_7c} :catchall_86

    goto :goto_40

    .line 314
    :catch_7d
    move-exception v0

    .line 316
    :goto_7e
    :try_start_7e
    sget-object v0, Lcom/isaigu/gymapp/wearable/ClientSort;->stat:Ljava/util/Map;
    :try_end_80
    .catchall {:try_start_7e .. :try_end_80} :catchall_86

    goto :goto_28

    .line 312
    :cond_81
    :try_start_81
    sput-object v5, Lcom/isaigu/gymapp/wearable/ClientSort;->stat:Ljava/util/Map;

    .line 313
    sput-wide v2, Lcom/isaigu/gymapp/wearable/ClientSort;->statAt:J
    :try_end_85
    .catch Ljava/lang/Throwable; {:try_start_81 .. :try_end_85} :catch_7d
    .catchall {:try_start_81 .. :try_end_85} :catchall_86

    goto :goto_7e

    .line 290
    :catchall_86
    move-exception v0

    monitor-exit v4

    throw v0
.end method

.method static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 78
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/WearableUi;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static view(Ljava/util/List;Z)Ljava/util/List;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List;",
            "Z)",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/bean/TrainUser;",
            ">;"
        }
    .end annotation

    .prologue
    .line 142
    invoke-static/range {p0 .. p0}, Lcom/isaigu/gymapp/wearable/ClientSort;->cast(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    .line 143
    invoke-static {}, Lcom/isaigu/gymapp/wearable/WearableSyncHelper;->resolveActivityForPermissions()Landroid/app/Activity;

    move-result-object v14

    .line 144
    if-eqz v14, :cond_6d

    const-string v2, "xems_client_view"

    const/4 v3, 0x0

    invoke-virtual {v14, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    move-object v3, v2

    .line 145
    :goto_12
    if-eqz v3, :cond_70

    const-string v2, "sort"

    const/4 v4, 0x0

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    move v12, v2

    .line 146
    :goto_1c
    if-eqz v3, :cond_73

    const-string v2, "sex"

    const/4 v4, 0x0

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    move v11, v2

    .line 147
    :goto_26
    if-eqz v3, :cond_76

    const-string v2, "act"

    const/4 v4, 0x0

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    move v10, v2

    .line 148
    :goto_30
    if-eqz v3, :cond_79

    const-string v2, "goal"

    const/4 v4, 0x0

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    move v9, v2

    .line 149
    :goto_3a
    if-eqz p1, :cond_7c

    invoke-static {}, Lcom/isaigu/gymapp/wearable/ClientSort;->busy()Ljava/util/Set;

    move-result-object v2

    move-object v8, v2

    .line 150
    :goto_41
    if-eqz v14, :cond_7f

    if-nez v10, :cond_4b

    const/4 v2, 0x1

    if-eq v12, v2, :cond_4b

    const/4 v2, 0x2

    if-ne v12, v2, :cond_7f

    .line 151
    :cond_4b
    invoke-static {v14}, Lcom/isaigu/gymapp/wearable/ClientSort;->stats(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v2

    move-object v4, v2

    .line 152
    :goto_50
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    .line 153
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 154
    const/4 v2, 0x0

    move v5, v2

    :goto_5b
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v2

    if-ge v5, v2, :cond_104

    .line 155
    invoke-interface {v13, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/bean/TrainUser;

    .line 156
    if-nez v2, :cond_86

    .line 154
    :cond_69
    :goto_69
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    goto :goto_5b

    .line 144
    :cond_6d
    const/4 v2, 0x0

    move-object v3, v2

    goto :goto_12

    .line 145
    :cond_70
    const/4 v2, 0x0

    move v12, v2

    goto :goto_1c

    .line 146
    :cond_73
    const/4 v2, 0x0

    move v11, v2

    goto :goto_26

    .line 147
    :cond_76
    const/4 v2, 0x0

    move v10, v2

    goto :goto_30

    .line 148
    :cond_79
    const/4 v2, 0x0

    move v9, v2

    goto :goto_3a

    .line 149
    :cond_7c
    const/4 v2, 0x0

    move-object v8, v2

    goto :goto_41

    .line 151
    :cond_7f
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    move-object v4, v2

    goto :goto_50

    .line 159
    :cond_86
    if-eqz v8, :cond_9c

    iget-wide v6, v2, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v8, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9c

    iget-wide v6, v2, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    sget-wide v18, Lcom/isaigu/gymapp/wearable/ClientSort;->keepId:J

    cmp-long v3, v6, v18

    if-nez v3, :cond_69

    .line 162
    :cond_9c
    const/4 v3, 0x1

    if-ne v11, v3, :cond_a5

    iget-object v3, v2, Lcom/isaigu/gymapp/bean/TrainUser;->gender:Lcom/isaigu/gymapp/bean/Gender;

    sget-object v6, Lcom/isaigu/gymapp/bean/Gender;->Female:Lcom/isaigu/gymapp/bean/Gender;

    if-ne v3, v6, :cond_69

    :cond_a5
    const/4 v3, 0x2

    if-ne v11, v3, :cond_ae

    iget-object v3, v2, Lcom/isaigu/gymapp/bean/TrainUser;->gender:Lcom/isaigu/gymapp/bean/Gender;

    sget-object v6, Lcom/isaigu/gymapp/bean/Gender;->Male:Lcom/isaigu/gymapp/bean/Gender;

    if-ne v3, v6, :cond_69

    .line 165
    :cond_ae
    if-eqz v10, :cond_f2

    .line 166
    iget-wide v6, v2, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [J

    .line 167
    if-eqz v3, :cond_ff

    const/4 v6, 0x0

    aget-wide v6, v3, v6

    .line 168
    :goto_c1
    const-wide/16 v18, 0x0

    cmp-long v3, v6, v18

    if-lez v3, :cond_102

    sub-long v18, v16, v6

    const-wide v20, 0x9a7ec800L

    cmp-long v3, v18, v20

    if-gtz v3, :cond_102

    const/4 v3, 0x1

    .line 169
    :goto_d3
    const/16 v18, 0x1

    move/from16 v0, v18

    if-ne v10, v0, :cond_db

    if-eqz v3, :cond_69

    :cond_db
    const/16 v18, 0x2

    move/from16 v0, v18

    if-ne v10, v0, :cond_e9

    const-wide/16 v18, 0x0

    cmp-long v18, v6, v18

    if-lez v18, :cond_69

    if-nez v3, :cond_69

    :cond_e9
    const/4 v3, 0x3

    if-ne v10, v3, :cond_f2

    const-wide/16 v18, 0x0

    cmp-long v3, v6, v18

    if-gtz v3, :cond_69

    .line 173
    :cond_f2
    if-eqz v9, :cond_fa

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/ClientSort;->goalIndex(Lcom/isaigu/gymapp/bean/TrainUser;)I

    move-result v3

    if-ne v3, v9, :cond_69

    .line 176
    :cond_fa
    invoke-interface {v15, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_69

    .line 167
    :cond_ff
    const-wide/16 v6, 0x0

    goto :goto_c1

    .line 168
    :cond_102
    const/4 v3, 0x0

    goto :goto_d3

    .line 178
    :cond_104
    new-instance v2, Lcom/isaigu/gymapp/wearable/ClientSort$Order;

    invoke-direct {v2, v12, v4}, Lcom/isaigu/gymapp/wearable/ClientSort$Order;-><init>(ILjava/util/Map;)V

    invoke-static {v15, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 180
    move-wide/from16 v0, v16

    invoke-static {v14, v0, v1}, Lcom/isaigu/gymapp/wearable/NextClient;->soon(Landroid/content/Context;J)Ljava/util/Map;

    move-result-object v2

    sput-object v2, Lcom/isaigu/gymapp/wearable/ClientSort;->soon:Ljava/util/Map;

    .line 181
    sget-object v2, Lcom/isaigu/gymapp/wearable/ClientSort;->soon:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_161

    .line 182
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 183
    sget-object v2, Lcom/isaigu/gymapp/wearable/ClientSort;->soon:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_12b
    :goto_12b
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_15d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 184
    const/4 v3, 0x0

    move v4, v3

    :goto_139
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v3

    if-ge v4, v3, :cond_12b

    .line 185
    invoke-interface {v15, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v8, v3, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    cmp-long v3, v8, v10

    if-nez v3, :cond_159

    .line 186
    invoke-interface {v15, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12b

    .line 184
    :cond_159
    add-int/lit8 v3, v4, 0x1

    move v4, v3

    goto :goto_139

    .line 191
    :cond_15d
    const/4 v2, 0x0

    invoke-interface {v15, v2, v5}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    .line 194
    :cond_161
    if-eqz p1, :cond_189

    invoke-static {}, Lcom/isaigu/gymapp/bodytech/SuitStandard;->unlocked()Z

    move-result v2

    if-eqz v2, :cond_189

    .line 195
    const/4 v2, 0x1

    move v3, v2

    :goto_16b
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :cond_189

    .line 196
    invoke-interface {v15, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v4, v2, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    const-wide/16 v6, -0x1

    cmp-long v2, v4, v6

    if-nez v2, :cond_18a

    .line 197
    const/4 v4, 0x0

    invoke-interface {v15, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-interface {v15, v4, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 202
    :cond_189
    return-object v15

    .line 195
    :cond_18a
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_16b
.end method
