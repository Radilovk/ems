.class public final Lcom/isaigu/gymapp/wearable/PartPick;
.super Ljava/lang/Object;
.source "PartPick.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/PartPick$Refresh;
    }
.end annotation


# static fields
.field static final IDLE_MS:J = 0x1388L

.field private static final LAST:[J

.field private static final MAIN:Landroid/os/Handler;

.field static final N:I = 0xa

.field private static final SAVED:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap",
            "<",
            "Landroid/view/View;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private static final TEXT_COLOR:[I

.field private static final TINTED:[Z

.field private static final YELLOW:[Z

.field private static ctl:[Z

.field private static frag:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/isaigu/gymapp/fragment/NewTrainFragment;",
            ">;"
        }
    .end annotation
.end field

.field public static single:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/16 v2, 0xa

    .line 41
    new-array v0, v2, [J

    sput-object v0, Lcom/isaigu/gymapp/wearable/PartPick;->LAST:[J

    .line 43
    new-array v0, v2, [Z

    sput-object v0, Lcom/isaigu/gymapp/wearable/PartPick;->YELLOW:[Z

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/isaigu/gymapp/wearable/PartPick;->MAIN:Landroid/os/Handler;

    .line 48
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/isaigu/gymapp/wearable/PartPick;->SAVED:Ljava/util/WeakHashMap;

    .line 50
    new-array v0, v2, [Z

    sput-object v0, Lcom/isaigu/gymapp/wearable/PartPick;->TINTED:[Z

    .line 269
    new-array v0, v2, [I

    sput-object v0, Lcom/isaigu/gymapp/wearable/PartPick;->TEXT_COLOR:[I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .registers 1

    .prologue
    .line 37
    sget-object v0, Lcom/isaigu/gymapp/wearable/PartPick;->frag:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method public static allGreen()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    move v0, v1

    .line 62
    :goto_2
    const/16 v2, 0xa

    if-ge v0, v2, :cond_d

    .line 63
    sget-object v2, Lcom/isaigu/gymapp/wearable/PartPick;->YELLOW:[Z

    aput-boolean v1, v2, v0

    .line 62
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 65
    :cond_d
    invoke-static {}, Lcom/isaigu/gymapp/wearable/PartPick;->refresh()V

    .line 66
    return-void
.end method

.method public static click(Lcom/isaigu/gymapp/fragment/NewTrainFragment;Lcom/isaigu/gymapp/train/TrainItemManager;[ZI)Z
    .registers 10

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 97
    if-eqz p2, :cond_d

    if-ltz p3, :cond_d

    array-length v2, p2

    if-ge p3, v2, :cond_d

    const/16 v2, 0xa

    if-lt p3, v2, :cond_f

    :cond_d
    move v0, v1

    .line 122
    :goto_e
    return v0

    .line 100
    :cond_f
    sget-object v2, Lcom/isaigu/gymapp/wearable/PartPick;->LAST:[J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    aput-wide v4, v2, p3

    .line 102
    :try_start_17
    sput-object p2, Lcom/isaigu/gymapp/wearable/PartPick;->ctl:[Z

    .line 103
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/isaigu/gymapp/wearable/PartPick;->frag:Ljava/lang/ref/WeakReference;

    .line 104
    invoke-static {}, Lcom/isaigu/gymapp/wearable/DoubleImpulse;->touchAll()V

    .line 105
    if-eqz p1, :cond_40

    invoke-virtual {p1}, Lcom/isaigu/gymapp/train/TrainItemManager;->getItemList()Ljava/util/List;

    move-result-object v2

    .line 106
    :goto_29
    sget-boolean v3, Lcom/isaigu/gymapp/wearable/PartPick;->single:Z

    if-nez v3, :cond_39

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/PartPick;->secondOn(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-static {}, Lcom/isaigu/gymapp/wearable/DoubleImpulse;->anyActive()Z

    move-result v2

    if-eqz v2, :cond_42

    .line 107
    :cond_39
    sget-object v0, Lcom/isaigu/gymapp/wearable/PartPick;->YELLOW:[Z

    const/4 v2, 0x0

    aput-boolean v2, v0, p3

    move v0, v1

    .line 108
    goto :goto_e

    .line 105
    :cond_40
    const/4 v2, 0x0

    goto :goto_29

    .line 110
    :cond_42
    aget-boolean v2, p2, p3

    if-nez v2, :cond_6a

    .line 111
    const/4 v2, 0x1

    aput-boolean v2, p2, p3

    .line 112
    sget-object v2, Lcom/isaigu/gymapp/wearable/PartPick;->YELLOW:[Z

    const/4 v3, 0x0

    aput-boolean v3, v2, p3
    :try_end_4e
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_4e} :catch_4f

    goto :goto_e

    .line 120
    :catch_4f
    move-exception v0

    .line 121
    const-string v2, "index"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "part click: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/isaigu/gymapp/wearable/WearableBleDiagLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    move v0, v1

    .line 122
    goto :goto_e

    .line 113
    :cond_6a
    :try_start_6a
    sget-object v2, Lcom/isaigu/gymapp/wearable/PartPick;->YELLOW:[Z

    aget-boolean v2, v2, p3

    if-nez v2, :cond_76

    .line 114
    sget-object v2, Lcom/isaigu/gymapp/wearable/PartPick;->YELLOW:[Z

    const/4 v3, 0x1

    aput-boolean v3, v2, p3

    goto :goto_e

    .line 116
    :cond_76
    const/4 v2, 0x0

    aput-boolean v2, p2, p3

    .line 117
    sget-object v2, Lcom/isaigu/gymapp/wearable/PartPick;->YELLOW:[Z

    const/4 v3, 0x0

    aput-boolean v3, v2, p3
    :try_end_7e
    .catch Ljava/lang/Throwable; {:try_start_6a .. :try_end_7e} :catch_4f

    goto :goto_e
.end method

.method static icons(Landroid/view/View;)[Landroid/view/View;
    .registers 8

    .prologue
    const/16 v6, 0xa

    .line 205
    new-array v0, v6, [Landroid/view/View;

    .line 207
    if-nez p0, :cond_7

    .line 218
    :cond_6
    :goto_6
    return-object v0

    .line 210
    :cond_7
    :try_start_7
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 211
    const/4 v1, 0x0

    move v2, v1

    :goto_11
    if-ge v2, v6, :cond_6

    .line 212
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "buwei"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v5, v2, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "id"

    invoke-virtual {v1, v4, v5, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 213
    if-eqz v1, :cond_3e

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 214
    :goto_38
    aput-object v1, v0, v2
    :try_end_3a
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_3a} :catch_40

    .line 211
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_11

    .line 213
    :cond_3e
    const/4 v1, 0x0

    goto :goto_38

    .line 216
    :catch_40
    move-exception v1

    goto :goto_6
.end method

.method public static isMarked(I)Z
    .registers 2

    .prologue
    .line 80
    if-ltz p0, :cond_17

    const/16 v0, 0xa

    if-ge p0, v0, :cond_17

    sget-object v0, Lcom/isaigu/gymapp/wearable/PartPick;->ctl:[Z

    if-eqz v0, :cond_17

    sget-object v0, Lcom/isaigu/gymapp/wearable/PartPick;->ctl:[Z

    array-length v0, v0

    if-ge p0, v0, :cond_17

    sget-object v0, Lcom/isaigu/gymapp/wearable/PartPick;->ctl:[Z

    aget-boolean v0, v0, p0

    if-eqz v0, :cond_17

    const/4 v0, 0x1

    :goto_16
    return v0

    :cond_17
    const/4 v0, 0x0

    goto :goto_16
.end method

.method public static isYellow(I)Z
    .registers 2

    .prologue
    .line 70
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/PartPick;->isMarked(I)Z

    move-result v0

    if-eqz v0, :cond_14

    sget-object v0, Lcom/isaigu/gymapp/wearable/PartPick;->YELLOW:[Z

    aget-boolean v0, v0, p0

    if-nez v0, :cond_12

    invoke-static {}, Lcom/isaigu/gymapp/wearable/DoubleImpulse;->anyActive()Z

    move-result v0

    if-eqz v0, :cond_14

    :cond_12
    const/4 v0, 0x1

    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method

.method public static refresh()V
    .registers 2

    .prologue
    .line 187
    sget-object v0, Lcom/isaigu/gymapp/wearable/PartPick;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/wearable/PartPick$Refresh;

    invoke-direct {v1}, Lcom/isaigu/gymapp/wearable/PartPick$Refresh;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 188
    return-void
.end method

.method static secondOn(Ljava/util/List;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/train/model/TrainItem;",
            ">;)Z"
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 128
    if-nez p0, :cond_5

    .line 139
    :cond_4
    :goto_4
    return v2

    :cond_5
    move v1, v2

    .line 131
    :goto_6
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_4

    .line 132
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/train/model/TrainItem;

    .line 133
    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Lcom/isaigu/gymapp/train/model/TrainItem;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2c

    invoke-virtual {v0}, Lcom/isaigu/gymapp/train/model/TrainItem;->getTrainProgram()Lcom/isaigu/gymapp/bean/TrainProgram;

    move-result-object v0

    .line 134
    :goto_1e
    if-eqz v0, :cond_2e

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bean/TrainProgram;->matchProgram()Lcom/isaigu/gymapp/bean/ProgramDataBean;

    move-result-object v0

    .line 135
    :goto_24
    if-eqz v0, :cond_30

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bean/ProgramDataBean;->activePause:Z

    if-eqz v0, :cond_30

    .line 136
    const/4 v2, 0x1

    goto :goto_4

    :cond_2c
    move-object v0, v3

    .line 133
    goto :goto_1e

    :cond_2e
    move-object v0, v3

    .line 134
    goto :goto_24

    .line 131
    :cond_30
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_6
.end method

.method public static tappedYellow(I)Z
    .registers 2

    .prologue
    .line 75
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/PartPick;->isMarked(I)Z

    move-result v0

    if-eqz v0, :cond_e

    sget-object v0, Lcom/isaigu/gymapp/wearable/PartPick;->YELLOW:[Z

    aget-boolean v0, v0, p0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method static tick(Ljava/util/List;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/train/model/TrainItem;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/4 v2, 0x1

    const/4 v4, 0x0

    .line 145
    if-eqz p0, :cond_10

    :try_start_4
    invoke-static {}, Lcom/isaigu/gymapp/wearable/ManualDefaults;->assisted()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-static {}, Lcom/isaigu/gymapp/train/utils/MusicSync;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 183
    :cond_10
    :goto_10
    return-void

    .line 148
    :cond_11
    const/4 v1, 0x0

    move v3, v4

    .line 149
    :goto_13
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_2d

    if-nez v1, :cond_2d

    .line 150
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/train/model/TrainItem;

    .line 151
    if-eqz v0, :cond_93

    iget-object v5, v0, Lcom/isaigu/gymapp/train/model/TrainItem;->partsControl:[Z

    if-eqz v5, :cond_93

    .line 152
    iget-object v0, v0, Lcom/isaigu/gymapp/train/model/TrainItem;->partsControl:[Z

    .line 149
    :goto_29
    add-int/lit8 v3, v3, 0x1

    move-object v1, v0

    goto :goto_13

    .line 155
    :cond_2d
    if-eqz v1, :cond_10

    .line 158
    sput-object v1, Lcom/isaigu/gymapp/wearable/PartPick;->ctl:[Z

    .line 159
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 160
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/PartPick;->secondOn(Ljava/util/List;)Z

    move-result v5

    move v3, v4

    move v0, v4

    .line 162
    :goto_3b
    const/16 v4, 0xa

    if-ge v3, v4, :cond_72

    array-length v4, v1

    if-ge v3, v4, :cond_72

    .line 163
    aget-boolean v4, v1, v3

    if-nez v4, :cond_4e

    .line 164
    sget-object v4, Lcom/isaigu/gymapp/wearable/PartPick;->YELLOW:[Z

    const/4 v8, 0x0

    aput-boolean v8, v4, v3

    .line 162
    :cond_4b
    :goto_4b
    add-int/lit8 v3, v3, 0x1

    goto :goto_3b

    .line 167
    :cond_4e
    if-nez v5, :cond_5c

    sget-object v4, Lcom/isaigu/gymapp/wearable/PartPick;->YELLOW:[Z

    aget-boolean v4, v4, v3

    if-eqz v4, :cond_5c

    .line 168
    sget-object v0, Lcom/isaigu/gymapp/wearable/PartPick;->YELLOW:[Z

    const/4 v4, 0x0

    aput-boolean v4, v0, v3

    move v0, v2

    .line 171
    :cond_5c
    sget-object v4, Lcom/isaigu/gymapp/wearable/PartPick;->LAST:[J

    aget-wide v8, v4, v3

    sub-long v8, v6, v8

    const-wide/16 v10, 0x1388

    cmp-long v4, v8, v10

    if-ltz v4, :cond_4b

    .line 172
    const/4 v0, 0x0

    aput-boolean v0, v1, v3

    .line 173
    sget-object v0, Lcom/isaigu/gymapp/wearable/PartPick;->YELLOW:[Z

    const/4 v4, 0x0

    aput-boolean v4, v0, v3

    move v0, v2

    .line 174
    goto :goto_4b

    .line 177
    :cond_72
    if-eqz v0, :cond_10

    .line 178
    invoke-static {}, Lcom/isaigu/gymapp/wearable/PartPick;->refresh()V
    :try_end_77
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_77} :catch_78

    goto :goto_10

    .line 180
    :catch_78
    move-exception v0

    .line 181
    const-string v1, "index"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "part tick: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/WearableBleDiagLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_10

    :cond_93
    move-object v0, v1

    goto :goto_29
.end method

.method public static tintAll(Landroid/view/View;)V
    .registers 11

    .prologue
    const/4 v4, 0x0

    .line 228
    if-nez p0, :cond_4

    .line 267
    :cond_3
    :goto_3
    return-void

    .line 231
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/isaigu/gymapp/utils/ThemeUtils;->isDarkMode(Landroid/content/Context;)Z

    move-result v6

    .line 232
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    move v5, v4

    .line 233
    :goto_15
    const/16 v1, 0xa

    if-ge v5, v1, :cond_3

    .line 234
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "buwei"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, v5, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v1, v2, v3, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 235
    if-eqz v1, :cond_46

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 236
    :goto_3e
    instance-of v1, v2, Landroid/view/ViewGroup;

    if-nez v1, :cond_48

    .line 233
    :cond_42
    :goto_42
    add-int/lit8 v1, v5, 0x1

    move v5, v1

    goto :goto_15

    .line 235
    :cond_46
    const/4 v2, 0x0

    goto :goto_3e

    .line 239
    :cond_48
    move-object v0, v2

    check-cast v0, Landroid/view/ViewGroup;

    move-object v1, v0

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 240
    move-object v0, v2

    check-cast v0, Landroid/view/ViewGroup;

    move-object v1, v0

    const/4 v8, 0x1

    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 241
    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/PartPick;->isYellow(I)Z

    move-result v1

    if-eqz v1, :cond_b2

    .line 242
    sget-object v1, Lcom/isaigu/gymapp/wearable/PartPick;->TINTED:[Z

    aget-boolean v1, v1, v5

    if-nez v1, :cond_8c

    if-nez v6, :cond_8c

    .line 243
    sget-object v1, Lcom/isaigu/gymapp/wearable/PartPick;->SAVED:Ljava/util/WeakHashMap;

    invoke-virtual {v2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v1, v2, v9}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    if-eqz v8, :cond_7c

    .line 245
    sget-object v1, Lcom/isaigu/gymapp/wearable/PartPick;->SAVED:Ljava/util/WeakHashMap;

    invoke-virtual {v8}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v1, v8, v9}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    :cond_7c
    sget-object v9, Lcom/isaigu/gymapp/wearable/PartPick;->TEXT_COLOR:[I

    instance-of v1, v3, Landroid/widget/TextView;

    if-eqz v1, :cond_b0

    move-object v0, v3

    check-cast v0, Landroid/widget/TextView;

    move-object v1, v0

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    :goto_8a
    aput v1, v9, v5

    .line 249
    :cond_8c
    sget-object v1, Lcom/isaigu/gymapp/wearable/PartPick;->TINTED:[Z

    const/4 v9, 0x1

    aput-boolean v9, v1, v5

    .line 250
    invoke-static {v2, v8, v3}, Lcom/isaigu/gymapp/wearable/PartPick;->yellow(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    :try_end_94
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_94} :catch_95

    goto :goto_42

    .line 264
    :catch_95
    move-exception v1

    .line 265
    const-string v2, "index"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "part tint: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/isaigu/gymapp/wearable/WearableBleDiagLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_b0
    move v1, v4

    .line 247
    goto :goto_8a

    .line 251
    :cond_b2
    :try_start_b2
    sget-object v1, Lcom/isaigu/gymapp/wearable/PartPick;->TINTED:[Z

    aget-boolean v1, v1, v5

    if-eqz v1, :cond_42

    .line 252
    sget-object v1, Lcom/isaigu/gymapp/wearable/PartPick;->TINTED:[Z

    const/4 v9, 0x0

    aput-boolean v9, v1, v5

    .line 253
    if-nez v6, :cond_42

    .line 254
    sget-object v1, Lcom/isaigu/gymapp/wearable/PartPick;->SAVED:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v2}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 255
    if-eqz v8, :cond_d7

    .line 256
    sget-object v1, Lcom/isaigu/gymapp/wearable/PartPick;->SAVED:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v8}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v8, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 258
    :cond_d7
    instance-of v1, v3, Landroid/widget/TextView;

    if-eqz v1, :cond_42

    sget-object v1, Lcom/isaigu/gymapp/wearable/PartPick;->TEXT_COLOR:[I

    aget v1, v1, v5

    if-eqz v1, :cond_42

    .line 259
    check-cast v3, Landroid/widget/TextView;

    sget-object v1, Lcom/isaigu/gymapp/wearable/PartPick;->TEXT_COLOR:[I

    aget v1, v1, v5

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_ea
    .catch Ljava/lang/Throwable; {:try_start_b2 .. :try_end_ea} :catch_95

    goto/16 :goto_42
.end method

.method public static touch()V
    .registers 4

    .prologue
    .line 85
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 86
    const/4 v0, 0x0

    :goto_5
    const/16 v1, 0xa

    if-ge v0, v1, :cond_10

    .line 87
    sget-object v1, Lcom/isaigu/gymapp/wearable/PartPick;->LAST:[J

    aput-wide v2, v1, v0

    .line 86
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 89
    :cond_10
    invoke-static {}, Lcom/isaigu/gymapp/wearable/DoubleImpulse;->touchAll()V

    .line 90
    return-void
.end method

.method private static yellow(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .registers 7

    .prologue
    const/16 v3, -0x3ef9

    .line 272
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 273
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 274
    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 275
    const v2, 0x33f9a825

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 276
    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 277
    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 278
    if-eqz p1, :cond_48

    .line 279
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 280
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 281
    const v2, 0x55ffd54f

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 282
    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 283
    invoke-virtual {p1, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 285
    :cond_48
    instance-of v0, p2, Landroid/widget/TextView;

    if-eqz v0, :cond_53

    .line 286
    check-cast p2, Landroid/widget/TextView;

    const/16 v0, -0x4d00

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 288
    :cond_53
    return-void
.end method
