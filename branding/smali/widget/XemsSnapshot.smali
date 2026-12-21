.class public final Lcom/isaigu/gymapp/widget/XemsSnapshot;
.super Ljava/lang/Object;
.source "XemsSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/widget/XemsSnapshot$Upload;,
        Lcom/isaigu/gymapp/widget/XemsSnapshot$Done;,
        Lcom/isaigu/gymapp/widget/XemsSnapshot$ListRun;,
        Lcom/isaigu/gymapp/widget/XemsSnapshot$Applied;,
        Lcom/isaigu/gymapp/widget/XemsSnapshot$Take;,
        Lcom/isaigu/gymapp/widget/XemsSnapshot$Chosen;,
        Lcom/isaigu/gymapp/widget/XemsSnapshot$ShowList;
    }
.end annotation


# static fields
.field static final AUTO_MS:J = 0x1499700L

.field private static final MAIN:Landroid/os/Handler;

.field static final MAX_ZIP:J = 0x3c00000L

.field static final OWN_FILES:[Ljava/lang/String;

.field static final OWN_PREFS:[Ljava/lang/String;

.field static final PART:I = 0xc3500

.field static final PREFS:Ljava/lang/String; = "xems_snapshot"

.field private static volatile busy:Z


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .prologue
    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 52
    new-array v0, v6, [Ljava/lang/String;

    const-string v1, "xems_license"

    aput-object v1, v0, v2

    const-string v1, "xems_deepwave_mode"

    aput-object v1, v0, v3

    const-string v1, "xems_snapshot"

    aput-object v1, v0, v4

    const-string v1, "xems_usage"

    aput-object v1, v0, v5

    sput-object v0, Lcom/isaigu/gymapp/widget/XemsSnapshot;->OWN_PREFS:[Ljava/lang/String;

    .line 54
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "voice"

    aput-object v1, v0, v2

    const-string v1, "diag-logs"

    aput-object v1, v0, v3

    const-string v1, "xems_usage.json"

    aput-object v1, v0, v4

    const-string v1, "xems_snapshot.zip"

    aput-object v1, v0, v5

    const-string v1, "xems_restore"

    aput-object v1, v0, v6

    sput-object v0, Lcom/isaigu/gymapp/widget/XemsSnapshot;->OWN_FILES:[Ljava/lang/String;

    .line 56
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/isaigu/gymapp/widget/XemsSnapshot;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Z)Z
    .registers 1

    .prologue
    .line 46
    sput-boolean p0, Lcom/isaigu/gymapp/widget/XemsSnapshot;->busy:Z

    return p0
.end method

.method static synthetic access$100()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 46
    sget-object v0, Lcom/isaigu/gymapp/widget/XemsSnapshot;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static apply(Landroid/content/Context;Ljava/io/File;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 478
    new-instance v2, Ljava/io/File;

    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->dataDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const-string v3, "shared_prefs"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 479
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    move v1, v0

    .line 480
    :goto_11
    if-eqz v3, :cond_32

    array-length v4, v3

    if-ge v1, v4, :cond_32

    .line 481
    aget-object v4, v3, v1

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2f

    aget-object v4, v3, v1

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->ownPref(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2f

    aget-object v4, v3, v1

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 480
    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 483
    :cond_32
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    move v1, v0

    .line 484
    :goto_3b
    if-eqz v3, :cond_54

    array-length v4, v3

    if-ge v1, v4, :cond_54

    .line 485
    aget-object v4, v3, v1

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->ownFile(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_51

    aget-object v4, v3, v1

    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->deleteTree(Ljava/io/File;)V

    .line 484
    :cond_51
    add-int/lit8 v1, v1, 0x1

    goto :goto_3b

    .line 487
    :cond_54
    new-instance v1, Ljava/io/File;

    const-string v3, "p"

    invoke-direct {v1, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    move v1, v0

    .line 488
    :goto_60
    if-eqz v3, :cond_84

    array-length v4, v3

    if-ge v1, v4, :cond_84

    .line 489
    aget-object v4, v3, v1

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->ownPref(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_81

    aget-object v4, v3, v1

    new-instance v5, Ljava/io/File;

    aget-object v6, v3, v1

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->move(Ljava/io/File;Ljava/io/File;)V

    .line 488
    :cond_81
    add-int/lit8 v1, v1, 0x1

    goto :goto_60

    .line 491
    :cond_84
    new-instance v1, Ljava/io/File;

    const-string v2, "f"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 492
    :goto_8f
    if-eqz v1, :cond_b7

    array-length v2, v1

    if-ge v0, v2, :cond_b7

    .line 493
    aget-object v2, v1, v0

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->ownFile(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b4

    aget-object v2, v1, v0

    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    aget-object v5, v1, v0

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->move(Ljava/io/File;Ljava/io/File;)V

    .line 492
    :cond_b4
    add-int/lit8 v0, v0, 0x1

    goto :goto_8f

    .line 495
    :cond_b7
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->deleteTree(Ljava/io/File;)V

    .line 496
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fp"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "try"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 497
    return-void
.end method

.method public static auto(Landroid/content/Context;)V
    .registers 10

    .prologue
    const/4 v8, 0x0

    .line 147
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 148
    sget-boolean v1, Lcom/isaigu/gymapp/widget/XemsSnapshot;->busy:Z

    if-nez v1, :cond_19

    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsLicense;->token()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_19

    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsLicense;->token()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1a

    .line 156
    :cond_19
    :goto_19
    return-void

    .line 149
    :cond_1a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v4, "try"

    const-wide/16 v6, 0x0

    invoke-interface {v1, v4, v6, v7}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x1499700

    cmp-long v1, v2, v4

    if-ltz v1, :cond_19

    .line 150
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->clientCount()I

    move-result v1

    if-eqz v1, :cond_19

    .line 151
    const/4 v1, 0x1

    sput-boolean v1, Lcom/isaigu/gymapp/widget/XemsSnapshot;->busy:Z

    .line 152
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/isaigu/gymapp/widget/XemsSnapshot$Upload;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v2, v0, v3, v4}, Lcom/isaigu/gymapp/widget/XemsSnapshot$Upload;-><init>(Landroid/content/Context;ZLcom/isaigu/gymapp/widget/XemsSnapshot$Done;)V

    const-string v0, "xems-snapshot"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_4c
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_4c} :catch_4d

    goto :goto_19

    .line 153
    :catch_4d
    move-exception v0

    .line 154
    sput-boolean v8, Lcom/isaigu/gymapp/widget/XemsSnapshot;->busy:Z

    goto :goto_19
.end method

.method static carried(Landroid/content/Context;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List",
            "<[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 81
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 82
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->dataDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    const-string v4, "shared_prefs"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    move v1, v0

    .line 83
    :goto_16
    if-eqz v3, :cond_66

    array-length v4, v3

    if-ge v1, v4, :cond_66

    .line 84
    aget-object v4, v3, v1

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_63

    aget-object v4, v3, v1

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".xml"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_63

    aget-object v4, v3, v1

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->ownPref(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_63

    .line 85
    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "p/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v6, v3, v1

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v0

    const/4 v5, 0x1

    aget-object v6, v3, v1

    aput-object v6, v4, v5

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    :cond_63
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 88
    :cond_66
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 89
    :goto_6e
    if-eqz v1, :cond_a0

    array-length v3, v1

    if-ge v0, v3, :cond_a0

    .line 90
    aget-object v3, v1, v0

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->ownFile(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_9d

    aget-object v3, v1, v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "f/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v5, v1, v0

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v2}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->walk(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    .line 89
    :cond_9d
    add-int/lit8 v0, v0, 0x1

    goto :goto_6e

    .line 92
    :cond_a0
    return-object v2
.end method

.method static clientCount()I
    .registers 10

    .prologue
    const/4 v2, 0x0

    .line 118
    :try_start_1
    invoke-static {}, Lcom/isaigu/gymapp/mgr/DataMgr;->getInstance()Lcom/isaigu/gymapp/mgr/DataMgr;

    move-result-object v0

    iget-object v4, v0, Lcom/isaigu/gymapp/mgr/DataMgr;->trainUsers:Ljava/util/List;

    move v3, v2

    move v1, v2

    .line 120
    :goto_9
    if-eqz v4, :cond_2b

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_2b

    .line 121
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 122
    instance-of v5, v0, Lcom/isaigu/gymapp/bean/TrainUser;

    if-eqz v5, :cond_2c

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v6, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1d} :catch_29

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-ltz v0, :cond_2c

    add-int/lit8 v0, v1, 0x1

    .line 120
    :goto_25
    add-int/lit8 v3, v3, 0x1

    move v1, v0

    goto :goto_9

    .line 125
    :catch_29
    move-exception v0

    move v1, v2

    .line 126
    :cond_2b
    return v1

    :cond_2c
    move v0, v1

    goto :goto_25
.end method

.method static dataDir(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .prologue
    .line 64
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static deleteTree(Ljava/io/File;)V
    .registers 4

    .prologue
    .line 545
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    .line 549
    :cond_8
    :goto_8
    return-void

    .line 546
    :cond_9
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 547
    const/4 v0, 0x0

    :goto_e
    if-eqz v1, :cond_1b

    array-length v2, v1

    if-ge v0, v2, :cond_1b

    aget-object v2, v1, v0

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->deleteTree(Ljava/io/File;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 548
    :cond_1b
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    goto :goto_8
.end method

.method static download(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 398
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsLicenseClient;->common(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",\"token\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsLicense;->token()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsLicenseToken;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",\"from\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 399
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsLicenseToken;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",\"part\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 400
    new-instance v4, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "xems_snapshot.zip"

    invoke-direct {v4, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 401
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v5

    .line 402
    const/4 v2, 0x0

    .line 403
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 405
    const/4 v1, 0x1

    .line 406
    :goto_56
    if-ge v0, v1, :cond_ba

    .line 407
    :try_start_58
    new-instance v7, Lorg/json/JSONObject;

    const-string v1, "POST"

    const-string v2, "/v1/snapshot/get"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "}"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const v9, 0xea60

    invoke-static {v1, v2, v8, v9}, Lcom/isaigu/gymapp/widget/XemsLicenseClient;->http(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v7, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 408
    const-string v1, "ok"

    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9a

    new-instance v0, Ljava/lang/Exception;

    const-string v1, "message"

    const-string v2, "\u0441\u044a\u0440\u0432\u044a\u0440\u044a\u0442 \u043e\u0442\u043a\u0430\u0437\u0430"

    invoke-virtual {v7, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_95
    .catchall {:try_start_58 .. :try_end_95} :catchall_95

    .line 416
    :catchall_95
    move-exception v0

    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    .line 417
    throw v0

    .line 409
    :cond_9a
    :try_start_9a
    const-string v1, "parts"

    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 410
    const-string v2, "sha"

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 411
    const-string v8, "data"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x2

    invoke-static {v7, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v7

    .line 412
    invoke-virtual {v5, v7}, Ljava/security/MessageDigest;->update([B)V

    .line 413
    invoke-virtual {v6, v7}, Ljava/io/OutputStream;->write([B)V
    :try_end_b7
    .catchall {:try_start_9a .. :try_end_b7} :catchall_95

    .line 406
    add-int/lit8 v0, v0, 0x1

    goto :goto_56

    .line 416
    :cond_ba
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    .line 418
    if-eqz v2, :cond_cd

    invoke-virtual {v5}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->hex([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d8

    .line 419
    :cond_cd
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 420
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u043a\u043e\u043f\u0438\u0435\u0442\u043e \u043f\u0440\u0438\u0441\u0442\u0438\u0433\u043d\u0430 \u043f\u043e\u0432\u0440\u0435\u0434\u0435\u043d\u043e \u2014 \u043e\u043f\u0438\u0442\u0430\u0439 \u043f\u0430\u043a"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 422
    :cond_d8
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "xems_restore"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 423
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->deleteTree(Ljava/io/File;)V

    .line 424
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 425
    new-instance v1, Ljava/util/zip/ZipInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 426
    const/high16 v2, 0x10000

    new-array v2, v2, [B

    .line 429
    :try_start_f7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 430
    :cond_10e
    :goto_10e
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v5

    if-eqz v5, :cond_155

    .line 431
    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_10e

    .line 432
    new-instance v6, Ljava/io/File;

    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 433
    invoke-virtual {v6}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_10e

    .line 434
    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    .line 435
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_139
    .catchall {:try_start_f7 .. :try_end_139} :catchall_149

    .line 438
    :goto_139
    :try_start_139
    invoke-virtual {v1, v2}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_151

    const/4 v7, 0x0

    invoke-virtual {v5, v2, v7, v6}, Ljava/io/OutputStream;->write([BII)V
    :try_end_143
    .catchall {:try_start_139 .. :try_end_143} :catchall_144

    goto :goto_139

    .line 440
    :catchall_144
    move-exception v0

    :try_start_145
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V

    .line 441
    throw v0
    :try_end_149
    .catchall {:try_start_145 .. :try_end_149} :catchall_149

    .line 444
    :catchall_149
    move-exception v0

    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->close()V

    .line 445
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 446
    throw v0

    .line 440
    :cond_151
    :try_start_151
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_154
    .catchall {:try_start_151 .. :try_end_154} :catchall_149

    goto :goto_10e

    .line 444
    :cond_155
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->close()V

    .line 445
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 447
    return-object v0
.end method

.method static fingerprint(Ljava/util/List;)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<[",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    const-wide/16 v8, 0x1f

    .line 106
    const-wide v0, 0x3ffffffffffe5L

    .line 107
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-wide v2, v0

    :goto_c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    .line 108
    const/4 v1, 0x1

    aget-object v1, v0, v1

    check-cast v1, Ljava/io/File;

    .line 109
    mul-long/2addr v2, v8

    const/4 v5, 0x0

    aget-object v0, v0, v5

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    int-to-long v6, v0

    add-long/2addr v2, v6

    .line 110
    mul-long/2addr v2, v8

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v6

    add-long/2addr v2, v6

    .line 111
    mul-long/2addr v2, v8

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    add-long/2addr v0, v2

    move-wide v2, v0

    .line 112
    goto :goto_c

    .line 113
    :cond_37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2, v3}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static hex([B)Ljava/lang/String;
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 564
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 565
    array-length v3, p0

    move v0, v1

    :goto_8
    if-ge v0, v3, :cond_23

    aget-byte v4, p0, v0

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v6, "%02x"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    aput-object v4, v7, v1

    invoke-static {v5, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 566
    :cond_23
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static lastLine(Landroid/content/Context;)Ljava/lang/String;
    .registers 7

    .prologue
    const-wide/16 v2, 0x0

    .line 136
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "t"

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 137
    cmp-long v2, v0, v2

    if-gtz v2, :cond_13

    const-string v0, ""

    .line 138
    :goto_12
    return-object v0

    :cond_13
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "dd.MM, HH:mm"

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v3, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 139
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "n"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u043a\u043b\u0438\u0435\u043d\u0442\u0430"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_12
.end method

.method static move(Ljava/io/File;Ljava/io/File;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 523
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->deleteTree(Ljava/io/File;)V

    .line 524
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_11

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 525
    :cond_11
    invoke-virtual {p0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 542
    :cond_17
    :goto_17
    return-void

    .line 526
    :cond_18
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 527
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 528
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 529
    :goto_25
    if-eqz v1, :cond_17

    array-length v2, v1

    if-ge v0, v2, :cond_17

    aget-object v2, v1, v0

    new-instance v3, Ljava/io/File;

    aget-object v4, v1, v0

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->move(Ljava/io/File;Ljava/io/File;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_25

    .line 532
    :cond_3d
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 533
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 535
    const/high16 v0, 0x10000

    :try_start_49
    new-array v0, v0, [B

    .line 537
    :goto_4b
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_5e

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v4, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_55
    .catchall {:try_start_49 .. :try_end_55} :catchall_56

    goto :goto_4b

    .line 539
    :catchall_56
    move-exception v0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 540
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 541
    throw v0

    .line 539
    :cond_5e
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 540
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    goto :goto_17
.end method

.method public static now(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 7

    .prologue
    const/4 v4, 0x1

    const/4 v1, 0x0

    .line 160
    sget-boolean v0, Lcom/isaigu/gymapp/widget/XemsSnapshot;->busy:Z

    if-eqz v0, :cond_10

    .line 161
    const-string v0, "\u041a\u043e\u043f\u0438\u0435\u0442\u043e \u0441\u0435 \u043a\u0430\u0447\u0432\u0430 \u0432 \u043c\u043e\u043c\u0435\u043d\u0442\u0430\u2026"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 167
    :goto_f
    return-void

    .line 164
    :cond_10
    sput-boolean v4, Lcom/isaigu/gymapp/widget/XemsSnapshot;->busy:Z

    .line 165
    const-string v0, "\u041a\u0430\u0447\u0432\u0430\u043c \u043a\u043e\u043f\u0438\u0435 \u043d\u0430 \u0432\u0441\u0438\u0447\u043a\u043e \u043d\u0430 \u0441\u044a\u0440\u0432\u044a\u0440\u0430\u2026"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 166
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/isaigu/gymapp/widget/XemsSnapshot$Upload;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Lcom/isaigu/gymapp/widget/XemsSnapshot$Done;

    invoke-direct {v3, p0, p1}, Lcom/isaigu/gymapp/widget/XemsSnapshot$Done;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    invoke-direct {v1, v2, v4, v3}, Lcom/isaigu/gymapp/widget/XemsSnapshot$Upload;-><init>(Landroid/content/Context;ZLcom/isaigu/gymapp/widget/XemsSnapshot$Done;)V

    const-string v2, "xems-snapshot"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_f
.end method

.method static ownFile(Ljava/lang/String;)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 75
    sget-object v2, Lcom/isaigu/gymapp/widget/XemsSnapshot;->OWN_FILES:[Ljava/lang/String;

    array-length v3, v2

    move v1, v0

    :goto_5
    if-ge v1, v3, :cond_10

    aget-object v4, v2, v1

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    const/4 v0, 0x1

    .line 76
    :cond_10
    return v0

    .line 75
    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_5
.end method

.method static ownPref(Ljava/lang/String;)Z
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 68
    const-string v2, ".xml"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 69
    :cond_14
    sget-object v3, Lcom/isaigu/gymapp/widget/XemsSnapshot;->OWN_PREFS:[Ljava/lang/String;

    array-length v4, v3

    move v2, v0

    :goto_18
    if-ge v2, v4, :cond_26

    aget-object v5, v3, v2

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_23

    .line 71
    :goto_22
    return v1

    .line 69
    :cond_23
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    .line 70
    :cond_26
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 71
    const-string v3, "webview"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_44

    const-string v3, "firebase"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_44

    const-string v3, "com.google"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_45

    :cond_44
    move v0, v1

    :cond_45
    move v1, v0

    goto :goto_22
.end method

.method public static pick(Landroid/app/Activity;)V
    .registers 4

    .prologue
    .line 277
    const-string v0, "\u0422\u044a\u0440\u0441\u044f \u043a\u043e\u043f\u0438\u044f\u0442\u0430 \u043d\u0430 \u0441\u0442\u0443\u0434\u0438\u043e\u0442\u043e\u2026"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 278
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/isaigu/gymapp/widget/XemsSnapshot$ListRun;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/widget/XemsSnapshot$ListRun;-><init>(Landroid/app/Activity;)V

    const-string v2, "xems-snapshot"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 279
    return-void
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 4

    .prologue
    .line 131
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "xems_snapshot"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static readAll(Ljava/io/File;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 552
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int v0, v0

    new-array v1, v0, [B

    .line 553
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 555
    const/4 v0, 0x0

    .line 556
    :goto_d
    :try_start_d
    array-length v3, v1

    if-ge v0, v3, :cond_1a

    array-length v3, v1

    sub-int/2addr v3, v0

    invoke-virtual {v2, v1, v0, v3}, Ljava/io/InputStream;->read([BII)I
    :try_end_15
    .catchall {:try_start_d .. :try_end_15} :catchall_1e

    move-result v3

    if-lez v3, :cond_1a

    add-int/2addr v0, v3

    goto :goto_d

    .line 558
    :cond_1a
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 560
    return-object v1

    .line 558
    :catchall_1e
    move-exception v0

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 559
    throw v0
.end method

.method static restart(Landroid/app/Activity;)V
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 501
    :try_start_1
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 502
    if-eqz v2, :cond_3b

    .line 503
    const v0, 0x10008000

    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 504
    const/high16 v3, 0x10000000

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x17

    if-lt v0, v4, :cond_53

    const/high16 v0, 0x4000000

    :goto_1f
    or-int/2addr v0, v3

    .line 505
    const/16 v3, 0x1c85

    invoke-static {p0, v3, v2, v0}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 506
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 507
    if-eqz v0, :cond_3b

    const/4 v3, 0x1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x2bc

    add-long/2addr v4, v6

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_3b} :catch_57

    .line 512
    :cond_3b
    :goto_3b
    :try_start_3b
    const-string v0, "\u0413\u043e\u0442\u043e\u0432\u043e. \u0410\u043a\u043e \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435\u0442\u043e \u043d\u0435 \u0441\u0435 \u043e\u0442\u0432\u043e\u0440\u0438 \u0441\u0430\u043c\u043e \u2014 \u043e\u0442\u0432\u043e\u0440\u0438 \u0433\u043e."

    const/4 v2, 0x1

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 513
    invoke-virtual {p0}, Landroid/app/Activity;->finishAffinity()V
    :try_end_48
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_48} :catch_55

    .line 516
    :goto_48
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 517
    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    .line 518
    return-void

    :cond_53
    move v0, v1

    .line 504
    goto :goto_1f

    .line 514
    :catch_55
    move-exception v0

    goto :goto_48

    .line 509
    :catch_57
    move-exception v0

    goto :goto_3b
.end method

.method static upload(Landroid/content/Context;Z)Ljava/lang/String;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 219
    invoke-static/range {p0 .. p0}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 220
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "try"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-interface {v0, v1, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 221
    invoke-static/range {p0 .. p0}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->carried(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 222
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->fingerprint(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    .line 223
    if-nez p1, :cond_30

    const-string v1, "fp"

    const-string v4, ""

    invoke-interface {v2, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    const-string v0, "\u041d\u044f\u043c\u0430 \u043f\u0440\u043e\u043c\u0435\u043d\u0438 \u043e\u0442 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u043e\u0442\u043e \u043a\u043e\u043f\u0438\u0435."

    .line 267
    :goto_2f
    return-object v0

    .line 224
    :cond_30
    new-instance v4, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v5, "xems_snapshot.zip"

    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 226
    :try_start_3b
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v5

    .line 227
    new-instance v6, Ljava/util/zip/ZipOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v6, v1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 228
    const/high16 v1, 0x10000

    new-array v7, v1, [B
    :try_end_4f
    .catchall {:try_start_3b .. :try_end_4f} :catchall_8b

    .line 230
    :try_start_4f
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_53
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_97

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    .line 231
    const/4 v1, 0x1

    aget-object v1, v0, v1

    check-cast v1, Ljava/io/File;
    :try_end_64
    .catchall {:try_start_4f .. :try_end_64} :catchall_86

    .line 234
    :try_start_64
    new-instance v9, Ljava/io/FileInputStream;

    invoke-direct {v9, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_69
    .catch Ljava/lang/Throwable; {:try_start_64 .. :try_end_69} :catch_1ea
    .catchall {:try_start_64 .. :try_end_69} :catchall_86

    .line 239
    :try_start_69
    new-instance v1, Ljava/util/zip/ZipEntry;

    const/4 v10, 0x0

    aget-object v0, v0, v10

    check-cast v0, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 241
    :goto_76
    invoke-virtual {v9, v7}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_90

    const/4 v1, 0x0

    invoke-virtual {v6, v7, v1, v0}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_80
    .catchall {:try_start_69 .. :try_end_80} :catchall_81

    goto :goto_76

    .line 244
    :catchall_81
    move-exception v0

    :try_start_82
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    .line 245
    throw v0
    :try_end_86
    .catchall {:try_start_82 .. :try_end_86} :catchall_86

    .line 248
    :catchall_86
    move-exception v0

    :try_start_87
    invoke-virtual {v6}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 249
    throw v0
    :try_end_8b
    .catchall {:try_start_87 .. :try_end_8b} :catchall_8b

    .line 269
    :catchall_8b
    move-exception v0

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 270
    throw v0

    .line 242
    :cond_90
    :try_start_90
    invoke-virtual {v6}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_81

    .line 244
    :try_start_93
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_96
    .catchall {:try_start_93 .. :try_end_96} :catchall_86

    goto :goto_53

    .line 248
    :cond_97
    :try_start_97
    invoke-virtual {v6}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 250
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v6

    .line 251
    const-wide/32 v0, 0x3c00000

    cmp-long v0, v6, v0

    if-lez v0, :cond_c7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041a\u043e\u043f\u0438\u0435\u0442\u043e \u0435 \u0442\u0432\u044a\u0440\u0434\u0435 \u0433\u043e\u043b\u044f\u043c\u043e ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x14

    shr-long v2, v6, v1

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " MB)."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_c1
    .catchall {:try_start_97 .. :try_end_c1} :catchall_8b

    move-result-object v0

    .line 269
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    goto/16 :goto_2f

    .line 252
    :cond_c7
    :try_start_c7
    invoke-static {v4}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->readAll(Ljava/io/File;)[B

    move-result-object v1

    .line 253
    invoke-virtual {v5, v1}, Ljava/security/MessageDigest;->update([B)V

    .line 254
    invoke-virtual {v5}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->hex([B)Ljava/lang/String;

    move-result-object v5

    .line 255
    array-length v0, v1

    const v8, 0xc3500

    add-int/2addr v0, v8

    add-int/lit8 v0, v0, -0x1

    const v8, 0xc3500

    div-int v8, v0, v8

    .line 256
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsLicense;->token()Ljava/lang/String;

    move-result-object v9

    .line 257
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->clientCount()I

    move-result v10

    .line 258
    const/4 v0, 0x0

    :goto_eb
    if-ge v0, v8, :cond_19c

    .line 259
    const v11, 0xc3500

    mul-int/2addr v11, v0

    const v12, 0xc3500

    array-length v13, v1

    sub-int/2addr v13, v11

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 260
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "{"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-static/range {p0 .. p0}, Lcom/isaigu/gymapp/widget/XemsLicenseClient;->common(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ",\"token\":"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-static {v9}, Lcom/isaigu/gymapp/widget/XemsLicenseToken;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ",\"part\":"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ",\"parts\":"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ",\"sha\":\""

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "\",\"clients\":"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ",\"data\":\""

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const/4 v14, 0x2

    .line 262
    invoke-static {v1, v11, v12, v14}, Landroid/util/Base64;->encodeToString([BIII)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "\"}"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 263
    new-instance v12, Lorg/json/JSONObject;

    const-string v13, "POST"

    const-string v14, "/v1/snapshot/put"

    const v15, 0xea60

    invoke-static {v13, v14, v11, v15}, Lcom/isaigu/gymapp/widget/XemsLicenseClient;->http(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v12, v11}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 264
    const-string v11, "ok"

    invoke-virtual {v12, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_198

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041a\u043e\u043f\u0438\u0435\u0442\u043e \u043d\u0435 \u0435 \u043a\u0430\u0447\u0435\u043d\u043e: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "message"

    const-string v2, "error"

    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_192
    .catchall {:try_start_c7 .. :try_end_192} :catchall_8b

    move-result-object v0

    .line 269
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    goto/16 :goto_2f

    .line 258
    :cond_198
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_eb

    .line 266
    :cond_19c
    :try_start_19c
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fp"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "t"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "n"

    invoke-interface {v0, v1, v10}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 267
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041a\u043e\u043f\u0438\u0435\u0442\u043e \u0435 \u043d\u0430 \u0441\u044a\u0440\u0432\u044a\u0440\u0430: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u043a\u043b\u0438\u0435\u043d\u0442\u0430, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-wide/16 v2, 0x1

    const/16 v1, 0x14

    shr-long/2addr v6, v1

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " MB."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_1e4
    .catchall {:try_start_19c .. :try_end_1e4} :catchall_8b

    move-result-object v0

    .line 269
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    goto/16 :goto_2f

    .line 235
    :catch_1ea
    move-exception v0

    goto/16 :goto_53
.end method

.method private static walk(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<[",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 96
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_35

    .line 97
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 98
    :goto_b
    if-eqz v1, :cond_46

    array-length v2, v1

    if-ge v0, v2, :cond_46

    aget-object v2, v1, v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, v1, v0

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, p2}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->walk(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 99
    :cond_35
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_46

    .line 100
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v0

    const/4 v0, 0x1

    aput-object p0, v1, v0

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    :cond_46
    return-void
.end method
