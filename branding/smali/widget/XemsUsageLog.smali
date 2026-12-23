.class public final Lcom/isaigu/gymapp/widget/XemsUsageLog;
.super Ljava/lang/Object;
.source "XemsUsageLog.java"


# static fields
.field static final BATCH:I = 0x190

.field static final FILE:Ljava/lang/String; = "xems_usage.json"

.field static final KEEP:I = 0x1388

.field static final K_REPORTING:Ljava/lang/String; = "reporting"

.field static final K_SENT_AT:Ljava/lang/String; = "sent_at"

.field static final PREFS:Ljava/lang/String; = "xems_usage"

.field static final RETRY_MS:J = 0xa4cb80L

.field static final SEND_EVERY_MS:J = 0x5265c00L

.field static final SETTLE_MS:J = 0x6ddd00L

.field private static app:Landroid/content/Context;

.field private static volatile sending:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .registers 2

    .prologue
    .line 43
    if-eqz p0, :cond_c

    sget-object v0, Lcom/isaigu/gymapp/widget/XemsUsageLog;->app:Landroid/content/Context;

    if-nez v0, :cond_c

    .line 44
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/widget/XemsUsageLog;->app:Landroid/content/Context;

    .line 46
    :cond_c
    return-void
.end method

.method public static onRefresh(Landroid/content/Context;Ljava/lang/Object;)V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 79
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->init(Landroid/content/Context;)V

    .line 80
    sget-object v0, Lcom/isaigu/gymapp/widget/XemsUsageLog;->app:Landroid/content/Context;

    if-nez v0, :cond_9

    .line 89
    :cond_8
    :goto_8
    return-void

    .line 83
    :cond_9
    if-eqz p1, :cond_47

    const-string v0, "0"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    const-string v0, "0.0"

    .line 84
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    const-string v0, "false"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    const/4 v0, 0x1

    .line 85
    :goto_30
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "reporting"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 86
    if-eqz v0, :cond_8

    .line 87
    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->sendIfDue(Z)V

    goto :goto_8

    :cond_47
    move v0, v1

    .line 84
    goto :goto_30
.end method

.method public static declared-synchronized pending()I
    .registers 2

    .prologue
    .line 157
    const-class v1, Lcom/isaigu/gymapp/widget/XemsUsageLog;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/isaigu/gymapp/widget/XemsUsageLog;->app:Landroid/content/Context;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_13

    if-nez v0, :cond_a

    const/4 v0, 0x0

    :goto_8
    monitor-exit v1

    return v0

    :cond_a
    :try_start_a
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->read()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_13

    move-result v0

    goto :goto_8

    :catchall_13
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .registers 3

    .prologue
    .line 161
    sget-object v0, Lcom/isaigu/gymapp/widget/XemsUsageLog;->app:Landroid/content/Context;

    const-string v1, "xems_usage"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static read()Lorg/json/JSONObject;
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 184
    new-instance v3, Ljava/io/File;

    sget-object v0, Lcom/isaigu/gymapp/widget/XemsUsageLog;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "xems_usage.json"

    invoke-direct {v3, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 185
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 186
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 202
    :cond_19
    :goto_19
    return-object v0

    .line 188
    :cond_1a
    const/4 v0, 0x0

    .line 190
    :try_start_1b
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_20} :catch_4a
    .catchall {:try_start_1b .. :try_end_20} :catchall_59

    .line 191
    :try_start_20
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    long-to-int v0, v4

    new-array v3, v0, [B

    .line 193
    :goto_27
    array-length v0, v3

    if-ge v2, v0, :cond_32

    .line 194
    array-length v0, v3

    sub-int/2addr v0, v2

    invoke-virtual {v1, v3, v2, v0}, Ljava/io/FileInputStream;->read([BII)I

    move-result v0

    .line 195
    if-gez v0, :cond_47

    .line 200
    :cond_32
    new-instance v0, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "UTF-8"

    invoke-direct {v4, v3, v5, v2, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-direct {v0, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_3f
    .catch Ljava/lang/Throwable; {:try_start_20 .. :try_end_3f} :catch_68
    .catchall {:try_start_20 .. :try_end_3f} :catchall_64

    .line 205
    if-eqz v1, :cond_19

    .line 206
    :try_start_41
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_44
    .catch Ljava/lang/Throwable; {:try_start_41 .. :try_end_44} :catch_45

    goto :goto_19

    .line 208
    :catch_45
    move-exception v1

    goto :goto_19

    .line 198
    :cond_47
    add-int/2addr v0, v2

    move v2, v0

    .line 199
    goto :goto_27

    .line 201
    :catch_4a
    move-exception v1

    move-object v1, v0

    .line 202
    :goto_4c
    :try_start_4c
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_51
    .catchall {:try_start_4c .. :try_end_51} :catchall_64

    .line 205
    if-eqz v1, :cond_19

    .line 206
    :try_start_53
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_56
    .catch Ljava/lang/Throwable; {:try_start_53 .. :try_end_56} :catch_57

    goto :goto_19

    .line 208
    :catch_57
    move-exception v1

    goto :goto_19

    .line 204
    :catchall_59
    move-exception v1

    move-object v2, v1

    move-object v3, v0

    .line 205
    :goto_5c
    if-eqz v3, :cond_61

    .line 206
    :try_start_5e
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_61
    .catch Ljava/lang/Throwable; {:try_start_5e .. :try_end_61} :catch_62

    .line 210
    :cond_61
    :goto_61
    throw v2

    .line 208
    :catch_62
    move-exception v0

    goto :goto_61

    .line 204
    :catchall_64
    move-exception v0

    move-object v2, v0

    move-object v3, v1

    goto :goto_5c

    .line 201
    :catch_68
    move-exception v0

    goto :goto_4c
.end method

.method public static declared-synchronized record(Landroid/content/Context;JJILjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Z)V
    .registers 24

    .prologue
    .line 54
    const-class v3, Lcom/isaigu/gymapp/widget/XemsUsageLog;

    monitor-enter v3

    :try_start_3
    invoke-static {p0}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->init(Landroid/content/Context;)V

    .line 55
    sget-object v2, Lcom/isaigu/gymapp/widget/XemsUsageLog;->app:Landroid/content/Context;
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_95

    if-eqz v2, :cond_16

    const-wide/16 v4, 0x0

    cmp-long v2, p1, v4

    if-lez v2, :cond_16

    cmp-long v2, p3, p1

    if-ltz v2, :cond_16

    if-gtz p5, :cond_18

    .line 75
    :cond_16
    :goto_16
    monitor-exit v3

    return-void

    .line 59
    :cond_18
    :try_start_18
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->read()Lorg/json/JSONObject;

    move-result-object v2

    .line 60
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 61
    const-string v5, "id"

    invoke-virtual {v4, v5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 62
    const-string v5, "end"

    invoke-virtual {v4, v5, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 63
    const-string v5, "work"

    sub-long v6, p3, p1

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    long-to-int v6, v6

    add-int/lit8 v6, v6, 0x5

    move/from16 v0, p5

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 64
    const-string v5, "mode"

    if-nez p6, :cond_44

    const-string p6, "other"

    :cond_44
    move-object/from16 v0, p6

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 65
    const-string v5, "program"

    if-nez p7, :cond_4f

    const-string p7, ""

    :cond_4f
    move-object/from16 v0, p7

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 66
    const-string v5, "cid"

    const-wide/16 v6, 0x0

    move-wide/from16 v0, p8

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 67
    const-string v5, "client"

    const-wide/16 v6, 0x0

    cmp-long v6, p8, v6

    if-lez v6, :cond_92

    if-eqz p10, :cond_92

    :goto_6b
    move-object/from16 v0, p10

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 68
    const-string v5, "suit"

    if-nez p11, :cond_76

    const-string p11, ""

    :cond_76
    move-object/from16 v0, p11

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 69
    const-string v5, "stopped"

    move/from16 v0, p12

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 70
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 71
    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->trim(Lorg/json/JSONObject;)V

    .line 72
    invoke-static {v2}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->write(Lorg/json/JSONObject;)V

    goto :goto_16

    .line 73
    :catch_90
    move-exception v2

    goto :goto_16

    .line 67
    :cond_92
    const-string p10, ""
    :try_end_94
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_94} :catch_90
    .catchall {:try_start_18 .. :try_end_94} :catchall_95

    goto :goto_6b

    .line 54
    :catchall_95
    move-exception v2

    monitor-exit v3

    throw v2
.end method

.method public static reporting()Z
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 92
    sget-object v1, Lcom/isaigu/gymapp/widget/XemsUsageLog;->app:Landroid/content/Context;

    if-eqz v1, :cond_12

    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "reporting"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_12

    const/4 v0, 0x1

    :cond_12
    return v0
.end method

.method static sendIfDue(Z)V
    .registers 15

    .prologue
    .line 97
    sget-boolean v0, Lcom/isaigu/gymapp/widget/XemsUsageLog;->sending:Z

    if-nez v0, :cond_e

    sget-object v0, Lcom/isaigu/gymapp/widget/XemsUsageLog;->app:Landroid/content/Context;

    if-eqz v0, :cond_e

    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->reporting()Z

    move-result v0

    if-nez v0, :cond_f

    .line 153
    :cond_e
    :goto_e
    return-void

    .line 100
    :cond_f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 101
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "sent_at"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 102
    if-nez p0, :cond_2e

    sub-long v2, v4, v0

    const-wide/32 v6, 0x5265c00

    cmp-long v2, v2, v6

    if-gez v2, :cond_2e

    cmp-long v0, v4, v0

    if-gez v0, :cond_e

    .line 105
    :cond_2e
    const/4 v0, 0x1

    sput-boolean v0, Lcom/isaigu/gymapp/widget/XemsUsageLog;->sending:Z

    .line 107
    const/4 v1, 0x1

    .line 108
    const/4 v0, 0x0

    move v2, v0

    move v3, v1

    :goto_35
    if-eqz v3, :cond_a2

    const/16 v0, 0xa

    if-ge v2, v0, :cond_a2

    .line 109
    :try_start_3b
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 110
    const-class v1, Lcom/isaigu/gymapp/widget/XemsUsageLog;

    monitor-enter v1
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_43} :catch_7b
    .catchall {:try_start_3b .. :try_end_43} :catchall_157

    .line 111
    :try_start_43
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->read()Lorg/json/JSONObject;

    move-result-object v6

    .line 112
    invoke-virtual {v6}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v7

    .line 113
    :cond_4b
    :goto_4b
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9b

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    const/16 v8, 0x190

    if-ge v0, v8, :cond_9b

    .line 114
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 115
    if-eqz v0, :cond_4b

    const-string v8, "end"

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    sub-long v8, v4, v8

    const-wide/32 v10, 0x6ddd00

    cmp-long v8, v8, v10

    if-ltz v8, :cond_4b

    .line 116
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4b

    .line 119
    :catchall_78
    move-exception v0

    monitor-exit v1
    :try_end_7a
    .catchall {:try_start_43 .. :try_end_7a} :catchall_78

    :try_start_7a
    throw v0
    :try_end_7b
    .catch Ljava/lang/Throwable; {:try_start_7a .. :try_end_7b} :catch_7b
    .catchall {:try_start_7a .. :try_end_7b} :catchall_157

    .line 148
    :catch_7b
    move-exception v0

    .line 149
    :try_start_7c
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sent_at"

    const-wide/32 v2, 0x5265c00

    sub-long v2, v4, v2

    const-wide/32 v4, 0xa4cb80

    add-long/2addr v2, v4

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_96
    .catchall {:try_start_7c .. :try_end_96} :catchall_157

    .line 151
    const/4 v0, 0x0

    sput-boolean v0, Lcom/isaigu/gymapp/widget/XemsUsageLog;->sending:Z

    goto/16 :goto_e

    .line 119
    :cond_9b
    :try_start_9b
    monitor-exit v1
    :try_end_9c
    .catchall {:try_start_9b .. :try_end_9c} :catchall_78

    .line 120
    :try_start_9c
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b8

    .line 147
    :cond_a2
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sent_at"

    invoke-interface {v0, v1, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_b3
    .catch Ljava/lang/Throwable; {:try_start_9c .. :try_end_b3} :catch_7b
    .catchall {:try_start_9c .. :try_end_b3} :catchall_157

    .line 151
    const/4 v0, 0x0

    sput-boolean v0, Lcom/isaigu/gymapp/widget/XemsUsageLog;->sending:Z

    goto/16 :goto_e

    .line 123
    :cond_b8
    :try_start_b8
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 124
    const/4 v0, 0x0

    :goto_be
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    if-ge v0, v6, :cond_ce

    .line 125
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 124
    add-int/lit8 v0, v0, 0x1

    goto :goto_be

    .line 127
    :cond_ce
    sget-object v0, Lcom/isaigu/gymapp/widget/XemsUsageLog;->app:Landroid/content/Context;

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsLicenseClient;->postUsage(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 128
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v6, "ok"

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_105

    .line 129
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sent_at"

    const-wide/32 v2, 0x5265c00

    sub-long v2, v4, v2

    const-wide/32 v6, 0xa4cb80

    add-long/2addr v2, v6

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_100
    .catch Ljava/lang/Throwable; {:try_start_b8 .. :try_end_100} :catch_7b
    .catchall {:try_start_b8 .. :try_end_100} :catchall_157

    .line 151
    const/4 v0, 0x0

    sput-boolean v0, Lcom/isaigu/gymapp/widget/XemsUsageLog;->sending:Z

    goto/16 :goto_e

    .line 132
    :cond_105
    :try_start_105
    const-class v6, Lcom/isaigu/gymapp/widget/XemsUsageLog;

    monitor-enter v6
    :try_end_108
    .catch Ljava/lang/Throwable; {:try_start_105 .. :try_end_108} :catch_7b
    .catchall {:try_start_105 .. :try_end_108} :catchall_157

    .line 133
    :try_start_108
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->read()Lorg/json/JSONObject;

    move-result-object v7

    .line 134
    const/4 v0, 0x0

    move v1, v0

    :goto_10e
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_141

    .line 135
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 136
    const-string v8, "id"

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v8

    .line 137
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    .line 139
    if-eqz v9, :cond_13d

    const-string v10, "end"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v10

    const-string v9, "end"

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v12

    cmp-long v0, v10, v12

    if-nez v0, :cond_13d

    .line 140
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 134
    :cond_13d
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_10e

    .line 143
    :cond_141
    invoke-static {v7}, Lcom/isaigu/gymapp/widget/XemsUsageLog;->write(Lorg/json/JSONObject;)V

    .line 144
    monitor-exit v6
    :try_end_145
    .catchall {:try_start_108 .. :try_end_145} :catchall_154

    .line 145
    :try_start_145
    invoke-interface {v3}, Ljava/util/List;->size()I
    :try_end_148
    .catch Ljava/lang/Throwable; {:try_start_145 .. :try_end_148} :catch_7b
    .catchall {:try_start_145 .. :try_end_148} :catchall_157

    move-result v0

    const/16 v1, 0x190

    if-lt v0, v1, :cond_15c

    const/4 v0, 0x1

    .line 108
    :goto_14e
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    move v3, v0

    goto/16 :goto_35

    .line 144
    :catchall_154
    move-exception v0

    :try_start_155
    monitor-exit v6
    :try_end_156
    .catchall {:try_start_155 .. :try_end_156} :catchall_154

    :try_start_156
    throw v0
    :try_end_157
    .catch Ljava/lang/Throwable; {:try_start_156 .. :try_end_157} :catch_7b
    .catchall {:try_start_156 .. :try_end_157} :catchall_157

    .line 151
    :catchall_157
    move-exception v0

    const/4 v1, 0x0

    sput-boolean v1, Lcom/isaigu/gymapp/widget/XemsUsageLog;->sending:Z

    .line 152
    throw v0

    .line 145
    :cond_15c
    const/4 v0, 0x0

    goto :goto_14e
.end method

.method private static trim(Lorg/json/JSONObject;)V
    .registers 5

    .prologue
    .line 165
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v0

    add-int/lit16 v1, v0, -0x1388

    .line 166
    if-gtz v1, :cond_9

    .line 181
    :cond_8
    return-void

    .line 169
    :cond_9
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 170
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    .line 171
    :goto_12
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 173
    :try_start_18
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_25
    .catch Ljava/lang/NumberFormatException; {:try_start_18 .. :try_end_25} :catch_26

    goto :goto_12

    .line 174
    :catch_26
    move-exception v0

    goto :goto_12

    .line 177
    :cond_28
    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 178
    const/4 v0, 0x0

    :goto_2c
    if-ge v0, v1, :cond_8

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_8

    .line 179
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 178
    add-int/lit8 v0, v0, 0x1

    goto :goto_2c
.end method

.method private static write(Lorg/json/JSONObject;)V
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 214
    sget-object v1, Lcom/isaigu/gymapp/widget/XemsUsageLog;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    .line 215
    new-instance v3, Ljava/io/File;

    const-string v1, "xems_usage.json.tmp"

    invoke-direct {v3, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 218
    :try_start_e
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_13} :catch_3b

    .line 219
    :try_start_13
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/io/FileOutputStream;->write([B)V

    .line 220
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/FileDescriptor;->sync()V

    .line 221
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_2a} :catch_44

    .line 223
    :try_start_2a
    new-instance v1, Ljava/io/File;

    const-string v4, "xems_usage.json"

    invoke-direct {v1, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_3a

    .line 224
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_3a
    .catch Ljava/lang/Throwable; {:try_start_2a .. :try_end_3a} :catch_3b

    .line 234
    :cond_3a
    :goto_3a
    return-void

    .line 226
    :catch_3b
    move-exception v1

    .line 228
    :goto_3c
    if-eqz v0, :cond_3a

    .line 229
    :try_start_3e
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_3e .. :try_end_41} :catch_42

    goto :goto_3a

    .line 231
    :catch_42
    move-exception v0

    goto :goto_3a

    .line 226
    :catch_44
    move-exception v0

    move-object v0, v1

    goto :goto_3c
.end method
