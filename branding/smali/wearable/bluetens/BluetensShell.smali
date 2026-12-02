.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;
.super Ljava/lang/Object;
.source "BluetensShell.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$CatGo;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$KeepAlive;
    }
.end annotation


# static fields
.field static final BAT:I = 0x2

.field static final CAT:I = 0x5

.field static final CAT_WAIT_MS:J = 0x1c2L

.field static final FLUSH:I = 0x9

.field static final FLUSH_MS:J = 0x1f4L

.field public static final KEEP_ALIVE_MS:J = 0x4e20L

.field static final LS:I = 0xa

.field static final LS_MS:J = 0x9c4L

.field public static final MAX_STRENGTH:I = 0x3c

.field static final MD5:I = 0x4

.field public static final NOTICE_ERROR:I = 0x4

.field public static final NOTICE_FULL:I = 0x5

.field public static final NOTICE_LOW:I = 0x2

.field public static final NOTICE_NOLOAD:I = 0x1

.field public static final NOTICE_OFF:I = 0x3

.field public static final NOTICE_STOP:I = 0x6

.field static final OSTO:I = 0x8

.field static final OURS:Ljava/util/regex/Pattern;

.field static final PROBE:I = 0xc

.field static final PROBES:[Ljava/lang/String;

.field static final RM:I = 0xb

.field static final SSTA:I = 0x6

.field static final STAT:I = 0x3

.field static final STR:I = 0x7

.field static final STUCK_FILL:I = 0x32c8

.field public static final TIMEOUT_MS:J = 0x1f40L

.field static final VER:I = 0x1


# instance fields
.field public batteryMv:I

.field closed:Z

.field cr:Z

.field cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

.field final ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

.field public filesDone:I

.field public final have:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

.field final keep:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field keepAliveToken:I

.field final line:Ljava/lang/StringBuilder;

.field public final log:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final queue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;",
            ">;"
        }
    .end annotation
.end field

.field public quietStr:Z

.field public rttMs:I

.field public running:Z

.field runningFile:Ljava/lang/String;

.field public startedNs:J

.field public starts:I

.field strSentAt:J

.field public strength:I

.field public swapping:Z

.field t0:J

.field public tickS:I

.field token:I

.field unstuck:Z

.field public uploading:Z

.field public final v2:Z

.field public version:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 51
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, ">help"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, ">?"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, ">h"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, ">cmd"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, ">cmds"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, ">list"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, ">info"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, ">mode"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, ">sdef"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, ">stat"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->PROBES:[Ljava/lang/String;

    .line 57
    const-string v0, "X[A-Z0-9_]{2,10}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->OURS:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;Z)V
    .registers 6

    .prologue
    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->version:Ljava/lang/String;

    .line 66
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryMv:I

    .line 70
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keep:Ljava/util/Set;

    .line 72
    const/16 v0, 0x78

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->rttMs:I

    .line 85
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->have:Ljava/util/Map;

    .line 107
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->log:Ljava/util/List;

    .line 108
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->t0:J

    .line 123
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    .line 132
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    .line 133
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    .line 134
    iput-boolean p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->v2:Z

    .line 135
    return-void
.end method

.method public static ascii(Ljava/lang/String;)[B
    .registers 4

    .prologue
    .line 914
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    new-array v1, v0, [B

    .line 915
    const/4 v0, 0x0

    :goto_7
    array-length v2, v1

    if-ge v0, v2, :cond_14

    .line 916
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    .line 915
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 918
    :cond_14
    return-object v1
.end method

.method public static batteryOf(Ljava/lang/String;Z)I
    .registers 5

    .prologue
    .line 866
    if-nez p1, :cond_d

    const-string v0, "32769:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 867
    const/16 v0, 0x1388

    .line 876
    :goto_c
    return v0

    .line 869
    :cond_d
    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 870
    array-length v1, v0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2f

    const-string v1, "mv"

    const/4 v2, 0x1

    aget-object v2, v0, v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 872
    const/4 v1, 0x0

    :try_start_23
    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_2c
    .catch Ljava/lang/NumberFormatException; {:try_start_23 .. :try_end_2c} :catch_2e

    move-result v0

    goto :goto_c

    .line 873
    :catch_2e
    move-exception v0

    .line 876
    :cond_2f
    const/4 v0, -0x1

    goto :goto_c
.end method

.method static fill(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;
    .registers 5

    .prologue
    .line 180
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v1, 0x9

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 181
    const/4 v1, 0x2

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-array v1, v1, [B

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 182
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    const/16 v2, 0x20

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 183
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v2, v2

    add-int/lit8 v2, v2, -0x2

    const/16 v3, 0xd

    aput-byte v3, v1, v2

    .line 184
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    const/16 v3, 0xa

    aput-byte v3, v1, v2

    .line 185
    return-object v0
.end method

.method public static md5([B)Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v0, 0x0

    .line 923
    :try_start_1
    const-string v1, "MD5"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v1

    .line 924
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 925
    array-length v3, v1

    :goto_11
    if-ge v0, v3, :cond_2f

    aget-byte v4, v1, v0

    .line 926
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v6, "%02X"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v7, v8

    invoke-static {v5, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 925
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 928
    :cond_2f
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_32} :catch_34

    move-result-object v0

    .line 930
    :goto_33
    return-object v0

    .line 929
    :catch_34
    move-exception v0

    .line 930
    const-string v0, ""

    goto :goto_33
.end method

.method static refused(I)Z
    .registers 2

    .prologue
    .line 390
    const/high16 v0, -0x80000000

    if-eq p0, v0, :cond_c

    if-ltz p0, :cond_a

    const/16 v0, 0x3e8

    if-lt p0, v0, :cond_c

    :cond_a
    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method public static status(Ljava/lang/String;)I
    .registers 4

    .prologue
    const/high16 v0, -0x80000000

    .line 853
    const/16 v1, 0x3a

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 854
    if-gtz v1, :cond_b

    .line 860
    :goto_a
    return v0

    .line 858
    :cond_b
    const/4 v2, 0x0

    :try_start_c
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_17
    .catch Ljava/lang/NumberFormatException; {:try_start_c .. :try_end_17} :catch_19

    move-result v0

    goto :goto_a

    .line 859
    :catch_19
    move-exception v1

    goto :goto_a
.end method

.method public static strengthOf(Ljava/lang/String;)I
    .registers 7

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v0, -0x1

    .line 881
    const-string v1, "="

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 882
    array-length v2, v1

    const/4 v3, 0x2

    if-ne v2, v3, :cond_20

    const-string v2, "str"

    aget-object v3, v1, v4

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    aget-object v1, v1, v5

    .line 883
    :goto_1d
    if-nez v1, :cond_28

    .line 889
    :goto_1f
    return v0

    .line 882
    :cond_20
    array-length v2, v1

    if-ne v2, v5, :cond_26

    aget-object v1, v1, v4

    goto :goto_1d

    :cond_26
    const/4 v1, 0x0

    goto :goto_1d

    .line 887
    :cond_28
    :try_start_28
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_2f
    .catch Ljava/lang/NumberFormatException; {:try_start_28 .. :try_end_2f} :catch_31

    move-result v0

    goto :goto_1f

    .line 888
    :catch_31
    move-exception v1

    goto :goto_1f
.end method

.method public static versionOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 895
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 896
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 897
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move v0, v1

    .line 898
    :goto_11
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v0, v2, :cond_43

    .line 899
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 900
    :goto_21
    const/16 v6, 0x30

    if-lt v2, v6, :cond_32

    const/16 v6, 0x39

    if-gt v2, v6, :cond_32

    .line 901
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 898
    :cond_2c
    :goto_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 899
    :cond_2f
    const/16 v2, 0x20

    goto :goto_21

    .line 902
    :cond_32
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_2c

    .line 903
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 904
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_2c

    .line 907
    :cond_43
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x3

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v1, v0

    :goto_4e
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_70

    .line 908
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_6d

    const-string v0, "."

    :goto_5c
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 907
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_4e

    .line 908
    :cond_6d
    const-string v0, ""

    goto :goto_5c

    .line 910
    :cond_70
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V
    .registers 3

    .prologue
    .line 334
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->closed:Z

    if-eqz v0, :cond_5

    .line 339
    :goto_4
    return-void

    .line 337
    :cond_5
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 338
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->next()V

    goto :goto_4
.end method

.method addSwap(Ljava/lang/String;[BIZ)V
    .registers 10

    .prologue
    const/4 v4, 0x1

    .line 228
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ">cat "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " -l="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, p2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 229
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 230
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 231
    iput-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    .line 232
    iput-boolean p4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->retried:Z

    .line 233
    iput p3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 234
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 235
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ">ssta "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 236
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 237
    iput-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    .line 238
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 239
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x7

    const-string v2, ">str"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 240
    iput p3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 241
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 242
    return-void
.end method

.method public battery()V
    .registers 4

    .prologue
    .line 304
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x2

    const-string v2, ">bat"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 305
    return-void
.end method

.method public batteryPct()I
    .registers 4

    .prologue
    .line 321
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryMv:I

    if-gez v0, :cond_6

    .line 322
    const/4 v0, -0x1

    .line 328
    :goto_5
    return v0

    .line 324
    :cond_6
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->v2:Z

    if-eqz v0, :cond_1c

    .line 325
    const/4 v0, 0x0

    const/16 v1, 0x64

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryMv:I

    mul-int/lit8 v2, v2, 0x64

    div-int/lit16 v2, v2, 0x1388

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_5

    .line 327
    :cond_1c
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryMv:I

    const/16 v1, 0xed8

    if-gt v0, v1, :cond_26

    const/4 v0, 0x1

    .line 328
    :goto_23
    mul-int/lit8 v0, v0, 0x19

    goto :goto_5

    .line 327
    :cond_26
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryMv:I

    const/16 v1, 0x1130

    if-gt v0, v1, :cond_2e

    const/4 v0, 0x2

    goto :goto_23

    :cond_2e
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryMv:I

    const/16 v1, 0x125c

    if-gt v0, v1, :cond_36

    const/4 v0, 0x3

    goto :goto_23

    :cond_36
    const/4 v0, 0x4

    goto :goto_23
.end method

.method catGo(I)V
    .registers 8

    .prologue
    const/16 v5, 0x78

    .line 379
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    if-ne p1, v0, :cond_17

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_17

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->sent:Z

    if-eqz v0, :cond_18

    .line 386
    :cond_17
    :goto_17
    return-void

    .line 382
    :cond_18
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->sent:Z

    .line 383
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v3, v3

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2, v3, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 384
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2192 ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " B] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v0, v0

    if-le v0, v5, :cond_6e

    const-string v0, "\u2026"

    :goto_59
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 385
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    invoke-interface {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->send([B)V

    goto :goto_17

    .line 384
    :cond_6e
    const-string v0, ""

    goto :goto_59
.end method

.method public clearMemory()V
    .registers 4

    .prologue
    .line 424
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keep:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 425
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->runningFile:Ljava/lang/String;

    if-eqz v0, :cond_14

    .line 426
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keep:Ljava/util/Set;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->runningFile:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 428
    :cond_14
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v1, 0xa

    const-string v2, ">ls"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 429
    const-string v0, "\ud83e\uddf9 \u0447\u0438\u0441\u0442\u044f \u043f\u0430\u043c\u0435\u0442\u0442\u0430 \u2014 \u043c\u0430\u0445\u0430\u043c \u043d\u0430\u0448\u0438\u0442\u0435 \u0444\u0430\u0439\u043b\u043e\u0432\u0435, \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0438\u0442\u0435 \u043d\u0430 \u043f\u0440\u043e\u0438\u0437\u0432\u043e\u0434\u0438\u0442\u0435\u043b\u044f \u043e\u0441\u0442\u0430\u0432\u0430\u0442"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 430
    return-void
.end method

.method public close()V
    .registers 2

    .prologue
    .line 312
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->closed:Z

    .line 313
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 314
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 315
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    .line 316
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    .line 317
    return-void
.end method

.method done()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 469
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 470
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 471
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    .line 472
    if-eqz v0, :cond_1a

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1a

    .line 473
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->uploading:Z

    .line 474
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onUpload(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 476
    :cond_1a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->next()V

    .line 477
    return-void
.end method

.method dropStart()V
    .registers 4

    .prologue
    .line 559
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_9
    if-ltz v1, :cond_27

    .line 560
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    .line 561
    const/4 v2, 0x6

    if-eq v0, v2, :cond_1e

    const/4 v2, 0x5

    if-eq v0, v2, :cond_1e

    const/4 v2, 0x7

    if-ne v0, v2, :cond_23

    .line 562
    :cond_1e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 559
    :cond_23
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_9

    .line 565
    :cond_27
    return-void
.end method

.method endSwap()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 549
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    if-eqz v0, :cond_10

    .line 550
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 551
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-nez v0, :cond_10

    .line 552
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onRunning(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 555
    :cond_10
    return-void
.end method

.method public has(Ljava/lang/String;[B)Z
    .registers 5

    .prologue
    .line 89
    invoke-static {p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->md5([B)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->have:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hello()V
    .registers 4

    .prologue
    .line 190
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x1

    const-string v2, ">ver"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 191
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x2

    const-string v2, ">bat"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 192
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x3

    const-string v2, ">stat"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 193
    return-void
.end method

.method public idle()Z
    .registers 2

    .prologue
    .line 308
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method keepAlive(I)V
    .registers 6

    .prologue
    .line 840
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    if-ne p1, v0, :cond_c

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->closed:Z

    if-nez v0, :cond_c

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-nez v0, :cond_d

    .line 847
    :cond_c
    :goto_c
    return-void

    .line 843
    :cond_d
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->idle()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 844
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->battery()V

    .line 846
    :cond_16
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$KeepAlive;

    invoke-direct {v1, p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$KeepAlive;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    const-wide/16 v2, 0x4e20

    invoke-interface {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->later(Ljava/lang/Runnable;J)V

    goto :goto_c
.end method

.method lsDone(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V
    .registers 10

    .prologue
    const/4 v7, 0x1

    const/4 v1, 0x0

    .line 433
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 434
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->names:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_d
    :goto_d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 435
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keep:Ljava/util/Set;

    invoke-interface {v4, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d

    iget-object v4, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->then:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-eqz v4, :cond_2f

    iget-object v4, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->then:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d

    .line 436
    :cond_2f
    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_33
    move v0, v1

    .line 440
    :goto_34
    const/16 v3, 0x1e

    if-ge v0, v3, :cond_64

    .line 441
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v4, "XM%02d"

    new-array v5, v7, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v1

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 442
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keep:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_61

    iget-object v4, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->then:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-eqz v4, :cond_5e

    iget-object v4, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->then:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_61

    .line 443
    :cond_5e
    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 440
    :cond_61
    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    .line 446
    :cond_64
    const/4 v0, 0x2

    new-array v3, v0, [Ljava/lang/String;

    const-string v0, "XMRS"

    aput-object v0, v3, v1

    const-string v0, "XMUS"

    aput-object v0, v3, v7

    array-length v4, v3

    move v0, v1

    :goto_71
    if-ge v0, v4, :cond_83

    aget-object v5, v3, v0

    .line 447
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keep:Ljava/util/Set;

    invoke-interface {v6, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_80

    .line 448
    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 446
    :cond_80
    add-int/lit8 v0, v0, 0x1

    goto :goto_71

    .line 452
    :cond_83
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_87
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 453
    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v5, 0xb

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ">rm "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 454
    iput-object v0, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 455
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    add-int/lit8 v0, v1, 0x1

    invoke-interface {v5, v1, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    move v1, v0

    .line 456
    goto :goto_87

    .line 457
    :cond_b8
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->then:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-eqz v0, :cond_c3

    .line 458
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    iget-object v3, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->then:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    invoke-interface {v0, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 460
    :cond_c3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "   \u0444\u0430\u0439\u043b\u043e\u0432\u0435 \u043d\u0430 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->names:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2192 \u043c\u0430\u0445\u0430\u043c "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 461
    return-void
.end method

.method makeRoom(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V
    .registers 6

    .prologue
    .line 398
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x5

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cmd:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 399
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 400
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 401
    iget v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 402
    iget-boolean v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    .line 403
    iget-boolean v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->retried:Z

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->retried:Z

    .line 404
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cleaned:Z

    .line 405
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v2, 0xa

    const-string v3, ">ls"

    invoke-direct {v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 406
    iput-object v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->then:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 407
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 408
    const-string v0, "\u26a0 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e \u043d\u0435 \u043f\u0440\u0438\u0435 \u043d\u043e\u0432 \u0444\u0430\u0439\u043b \u2014 \u043f\u0440\u0430\u0432\u044f \u043c\u044f\u0441\u0442\u043e (\u043c\u0430\u0445\u0430\u043c \u043d\u0430\u0448\u0438 \u0441\u0442\u0430\u0440\u0438 \u0444\u0430\u0439\u043b\u043e\u0432\u0435)"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 409
    return-void
.end method

.method next()V
    .registers 11

    .prologue
    const-wide/16 v8, 0x1c2

    const-wide/16 v2, 0x0

    const/4 v6, 0x5

    const/4 v5, 0x1

    .line 342
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->closed:Z

    if-eqz v0, :cond_17

    .line 376
    :cond_16
    :goto_16
    return-void

    .line 345
    :cond_17
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 346
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    .line 347
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v4, 0x7

    if-ne v0, v4, :cond_98

    .line 348
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strSentAt:J

    .line 349
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->quietStr:Z

    if-eqz v0, :cond_7d

    .line 350
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ">str "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\r\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B

    move-result-object v4

    invoke-interface {v0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->send([B)V

    .line 374
    :goto_5f
    const-wide/16 v4, 0x1f40

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v0, v6, :cond_71

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v0, v0

    int-to-long v2, v0

    const-wide/16 v6, 0x4

    mul-long/2addr v2, v6

    add-long/2addr v2, v8

    :cond_71
    add-long/2addr v2, v4

    .line 375
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;

    invoke-direct {v4, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    invoke-interface {v0, v4, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->later(Ljava/lang/Runnable;J)V

    goto :goto_16

    .line 352
    :cond_7d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ">str "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->send(Ljava/lang/String;)V

    goto :goto_5f

    .line 354
    :cond_98
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v0, v6, :cond_b7

    .line 355
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->uploading:Z

    .line 356
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onUpload(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 357
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cmd:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->send(Ljava/lang/String;)V

    .line 358
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$CatGo;

    invoke-direct {v4, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$CatGo;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    invoke-interface {v0, v4, v8, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->later(Ljava/lang/Runnable;J)V

    goto :goto_5f

    .line 359
    :cond_b7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/16 v4, 0xa

    if-ne v0, v4, :cond_d2

    .line 360
    const-string v0, ">ls"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->send(Ljava/lang/String;)V

    .line 361
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;

    invoke-direct {v2, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    const-wide/16 v4, 0x9c4

    invoke-interface {v0, v2, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->later(Ljava/lang/Runnable;J)V

    goto/16 :goto_16

    .line 363
    :cond_d2
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/16 v4, 0xc

    if-ne v0, v4, :cond_ef

    .line 364
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cmd:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->send(Ljava/lang/String;)V

    .line 365
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;

    invoke-direct {v2, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    const-wide/16 v4, 0x5dc

    invoke-interface {v0, v2, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->later(Ljava/lang/Runnable;J)V

    goto/16 :goto_16

    .line 367
    :cond_ef
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/16 v4, 0x9

    if-ne v0, v4, :cond_12d

    .line 368
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    if-eqz v0, :cond_124

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    :goto_103
    invoke-interface {v4, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->send([B)V

    .line 369
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;

    invoke-direct {v5, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    const-wide/16 v6, 0x1f4

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    if-eqz v0, :cond_12b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v0, v0

    int-to-long v0, v0

    const-wide/16 v2, 0x2

    mul-long/2addr v0, v2

    :goto_11e
    add-long/2addr v0, v6

    invoke-interface {v4, v5, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->later(Ljava/lang/Runnable;J)V

    goto/16 :goto_16

    .line 368
    :cond_124
    const-string v0, "\r\n"

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B

    move-result-object v0

    goto :goto_103

    :cond_12b
    move-wide v0, v2

    .line 369
    goto :goto_11e

    .line 372
    :cond_12d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cmd:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->send(Ljava/lang/String;)V

    goto/16 :goto_5f
.end method

.method note(Ljava/lang/String;)V
    .registers 11

    .prologue
    const/4 v8, 0x0

    .line 111
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->t0:J

    sub-long/2addr v0, v2

    .line 112
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->log:Ljava/util/List;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v4, "%6.1f  %s"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    long-to-double v0, v0

    const-wide v6, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v6

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    aput-object v0, v5, v8

    const/4 v0, 0x1

    aput-object p1, v5, v0

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 113
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->log:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x78

    if-le v0, v1, :cond_37

    .line 114
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->log:Ljava/util/List;

    invoke-interface {v0, v8}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 116
    :cond_37
    return-void
.end method

.method notify(Ljava/lang/String;)V
    .registers 7

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 773
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 774
    aget-object v1, v0, v3

    .line 775
    const-string v2, "strength"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2b

    array-length v2, v0

    if-le v2, v4, :cond_2b

    .line 777
    const/4 v1, 0x1

    :try_start_16
    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 778
    if-ltz v0, :cond_2a

    .line 779
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 780
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v2, 0x1

    invoke-interface {v1, p0, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onStrength(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;IZ)V
    :try_end_2a
    .catch Ljava/lang/NumberFormatException; {:try_start_16 .. :try_end_2a} :catch_9e

    .line 804
    :cond_2a
    :goto_2a
    return-void

    .line 784
    :cond_2b
    const-string v0, "stop"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 785
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->setStopped()V

    .line 786
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v1, 0x6

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 787
    :cond_3d
    const-string v0, "noload"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 788
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 789
    :cond_4b
    const-string v0, "low"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5f

    .line 790
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 791
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->setStopped()V

    .line 792
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v1, 0x2

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 793
    :cond_5f
    const-string v0, "shutdown"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6f

    const-string v0, "disconnect"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 794
    :cond_6f
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 795
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->setStopped()V

    .line 796
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v1, 0x3

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 797
    :cond_7b
    const-string v0, "error"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8f

    .line 798
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 799
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->setStopped()V

    .line 800
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v1, 0x4

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 801
    :cond_8f
    const-string v0, "insufficient"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 802
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v1, 0x5

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 782
    :catch_9e
    move-exception v0

    goto :goto_2a
.end method

.method public onBytes([B)V
    .registers 9

    .prologue
    const/16 v6, 0xd

    const/4 v1, 0x0

    .line 570
    if-eqz p1, :cond_9

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->closed:Z

    if-eqz v0, :cond_a

    .line 595
    :cond_9
    return-void

    .line 573
    :cond_a
    array-length v2, p1

    move v0, v1

    :goto_c
    if-ge v0, v2, :cond_9

    aget-byte v3, p1, v0

    .line 574
    and-int/lit16 v3, v3, 0xff

    int-to-char v3, v3

    .line 575
    const/16 v4, 0xa

    if-ne v3, v4, :cond_2e

    iget-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    if-eqz v4, :cond_2e

    .line 576
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    .line 577
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 578
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 579
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->onLine(Ljava/lang/String;)V

    .line 573
    :cond_2b
    :goto_2b
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    .line 580
    :cond_2e
    if-ne v3, v6, :cond_3d

    .line 581
    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    if-eqz v3, :cond_39

    .line 582
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 584
    :cond_39
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    goto :goto_2b

    .line 586
    :cond_3d
    iget-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    if-eqz v4, :cond_48

    .line 587
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 588
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    .line 590
    :cond_48
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    const/16 v5, 0x400

    if-ge v4, v5, :cond_2b

    .line 591
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2b
.end method

.method onLine(Ljava/lang/String;)V
    .registers 14

    .prologue
    const/4 v8, 0x7

    const/4 v7, -0x1

    const/high16 v6, -0x80000000

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 598
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 599
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_11

    .line 770
    :cond_10
    :goto_10
    :pswitch_10
    return-void

    .line 602
    :cond_11
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->quietStr:Z

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-eq v0, v8, :cond_56

    .line 603
    :cond_1f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u2190 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v5, 0x5a

    if-le v0, v5, :cond_6a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v5, 0x5a

    invoke-virtual {v1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\u2026"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4b
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 605
    :cond_56
    const-string v0, "NOTIFY "

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 606
    invoke-virtual {v1, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->notify(Ljava/lang/String;)V

    goto :goto_10

    :cond_6a
    move-object v0, v1

    .line 603
    goto :goto_4b

    .line 609
    :cond_6c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-eqz v0, :cond_10

    .line 612
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    packed-switch v0, :pswitch_data_2ae

    goto :goto_10

    .line 614
    :pswitch_78
    const-string v0, "v."

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_88

    const-string v0, "ver"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 615
    :cond_88
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->versionOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->version:Ljava/lang/String;

    .line 616
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onInfo(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)V

    .line 617
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_10

    .line 621
    :pswitch_98
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->v2:Z

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryOf(Ljava/lang/String;Z)I

    move-result v0

    .line 622
    if-ltz v0, :cond_10

    .line 623
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryMv:I

    .line 624
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onInfo(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)V

    .line 625
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_10

    .line 630
    :pswitch_ac
    const-string v0, "tick"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_bc

    const-string v0, "md5"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 631
    :cond_bc
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->stat(Ljava/lang/String;)V

    .line 632
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_10

    .line 636
    :pswitch_c4
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 637
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 638
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->md5:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12a

    .line 639
    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v4, 0x5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ">cat "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " -l="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v6, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 640
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    iput-object v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 641
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    iput-object v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 642
    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    iput v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 643
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v4, v3, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 647
    :cond_10d
    :goto_10d
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->md5:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_135

    .line 648
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keep:Ljava/util/Set;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 649
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->have:Ljava/util/Map;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->md5:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 653
    :goto_125
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_10

    .line 644
    :cond_12a
    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    if-ne v2, v7, :cond_10d

    .line 645
    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    goto :goto_10d

    .line 651
    :cond_135
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->have:Ljava/util/Map;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_125

    .line 657
    :pswitch_13d
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->status(Ljava/lang/String;)I

    move-result v0

    .line 658
    const/4 v1, 0x3

    if-ne v0, v1, :cond_175

    .line 659
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    if-ne v0, v7, :cond_150

    .line 660
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    .line 662
    :cond_150
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    if-eqz v0, :cond_170

    .line 663
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keep:Ljava/util/Set;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 664
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->have:Ljava/util/Map;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->md5([B)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 666
    :cond_170
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_10

    .line 667
    :cond_175
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->refused(I)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 668
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 669
    iget-boolean v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->sent:Z

    if-nez v0, :cond_197

    move v0, v2

    .line 670
    :goto_182
    iput-boolean v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->sent:Z

    .line 671
    if-nez v0, :cond_18b

    .line 672
    const-string v0, "   (\u043e\u0442\u043a\u0430\u0437\u044a\u0442 \u0434\u043e\u0439\u0434\u0435 \u0441\u043b\u0435\u0434 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430)"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 674
    :cond_18b
    iget-boolean v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cleaned:Z

    if-nez v0, :cond_199

    .line 675
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->makeRoom(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 685
    :goto_192
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_10

    :cond_197
    move v0, v3

    .line 669
    goto :goto_182

    .line 676
    :cond_199
    iget-boolean v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    if-eqz v0, :cond_1a5

    iget-boolean v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->retried:Z

    if-nez v0, :cond_1a5

    .line 679
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->retrySwap(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    goto :goto_192

    .line 681
    :cond_1a5
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->dropStart()V

    .line 682
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->endSwap()V

    .line 683
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const-string v1, "full"

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onFailed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Ljava/lang/String;)V

    goto :goto_192

    .line 690
    :pswitch_1b3
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->status(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v6, :cond_1d4

    const-string v0, "X[A-Z0-9_]{2,10}.*"

    invoke-virtual {v1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1d4

    .line 691
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 692
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 693
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    .line 694
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->lsDone(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 695
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->next()V

    goto/16 :goto_10

    .line 697
    :cond_1d4
    sget-object v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->OURS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 698
    :goto_1da
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 699
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->names:Ljava/util/List;

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1da

    .line 707
    :pswitch_1ec
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->status(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v6, :cond_10

    .line 708
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->have:Ljava/util/Map;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 709
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_10

    .line 713
    :pswitch_200
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->status(Ljava/lang/String;)I

    move-result v0

    .line 714
    if-eq v0, v6, :cond_10

    .line 715
    if-ltz v0, :cond_257

    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_257

    .line 716
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    if-eqz v0, :cond_221

    .line 717
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keep:Ljava/util/Set;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 718
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->runningFile:Ljava/lang/String;

    .line 720
    :cond_221
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->startedNs:J

    .line 721
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->starts:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->starts:I

    .line 722
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    .line 723
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    .line 724
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 725
    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->tickS:I

    .line 726
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    if-eqz v1, :cond_24c

    .line 727
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 728
    if-nez v0, :cond_244

    .line 729
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onRunning(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 735
    :cond_244
    :goto_244
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->startKeepAlive()V

    .line 741
    :goto_247
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_10

    .line 732
    :cond_24c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onRunning(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 733
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onStrength(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;IZ)V

    goto :goto_244

    .line 737
    :cond_257
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->dropStart()V

    .line 738
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->endSwap()V

    .line 739
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const-string v1, "ssta"

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onFailed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Ljava/lang/String;)V

    goto :goto_247

    .line 746
    :pswitch_265
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strengthOf(Ljava/lang/String;)I

    move-result v0

    .line 747
    if-ltz v0, :cond_10

    .line 748
    const-wide/16 v4, 0xa

    const-wide/16 v6, 0x3e8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iget-wide v10, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strSentAt:J

    sub-long/2addr v8, v10

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-int v1, v4

    .line 749
    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->rttMs:I

    mul-int/lit8 v2, v2, 0x7

    add-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x8

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->rttMs:I

    .line 750
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 751
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v1, p0, v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onStrength(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;IZ)V

    .line 752
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_10

    .line 757
    :pswitch_294
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    if-nez v0, :cond_10

    .line 758
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_10

    .line 762
    :pswitch_29f
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->status(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v6, :cond_10

    .line 763
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->setStopped()V

    .line 764
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_10

    .line 612
    nop

    :pswitch_data_2ae
    .packed-switch 0x1
        :pswitch_78
        :pswitch_98
        :pswitch_ac
        :pswitch_c4
        :pswitch_13d
        :pswitch_200
        :pswitch_265
        :pswitch_29f
        :pswitch_294
        :pswitch_1b3
        :pswitch_1ec
        :pswitch_10
    .end packed-switch
.end method

.method public play(Ljava/lang/String;I)V
    .registers 10

    .prologue
    const/4 v6, 0x7

    const/4 v5, 0x1

    .line 262
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    move v1, p2

    :goto_c
    if-ltz v2, :cond_2d

    .line 263
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v0, v6, :cond_66

    .line 264
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 265
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 262
    :goto_29
    add-int/lit8 v2, v2, -0x1

    move v1, v0

    goto :goto_c

    .line 268
    :cond_2d
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 269
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v2, 0x6

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ">ssta "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 270
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 271
    iput-boolean v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    .line 272
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 273
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const-string v2, ">str"

    invoke-direct {v0, v6, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 274
    const/16 v2, 0x3c

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 275
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 276
    return-void

    :cond_66
    move v0, v1

    goto :goto_29
.end method

.method public probe()V
    .registers 7

    .prologue
    .line 413
    const-string v0, "\ud83d\udd0e \u043f\u0438\u0442\u0430\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e \u0437\u0430 \u0441\u043a\u0440\u0438\u0442\u0438 \u043a\u043e\u043c\u0430\u043d\u0434\u0438 (\u0441\u0430\u043c\u043e \u0447\u0435\u0442\u0435\u043d\u0435)"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 414
    sget-object v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->PROBES:[Ljava/lang/String;

    array-length v2, v1

    const/4 v0, 0x0

    :goto_9
    if-ge v0, v2, :cond_1a

    aget-object v3, v1, v0

    .line 415
    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v5, 0xc

    invoke-direct {v4, v5, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 414
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 417
    :cond_1a
    return-void
.end method

.method retrySwap(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V
    .registers 9

    .prologue
    const/4 v6, 0x0

    .line 527
    const/4 v1, 0x0

    .line 528
    iget v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 529
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v3, v0

    :goto_d
    if-ltz v3, :cond_2e

    .line 530
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 531
    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v5, 0x5

    if-ne v4, v5, :cond_23

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    if-eqz v4, :cond_23

    if-nez v1, :cond_23

    move-object v1, v0

    .line 534
    :cond_23
    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v5, 0x7

    if-ne v4, v5, :cond_5a

    .line 535
    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 529
    :goto_2a
    add-int/lit8 v3, v3, -0x1

    move v2, v0

    goto :goto_d

    .line 538
    :cond_2e
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->dropStart()V

    .line 539
    if-eqz v1, :cond_58

    .line 542
    :goto_33
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v4, 0x8

    const-string v5, ">osto"

    invoke-direct {v3, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-interface {v0, v6, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 543
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v4, 0x9

    const-string v5, ""

    invoke-direct {v3, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-interface {v0, v6, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 544
    iget-object v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    const/4 v3, 0x1

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->addSwap(Ljava/lang/String;[BIZ)V

    .line 545
    return-void

    :cond_58
    move-object v1, p1

    goto :goto_33

    :cond_5a
    move v0, v2

    goto :goto_2a
.end method

.method send(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 464
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u2192 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 465
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\r\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->send([B)V

    .line 466
    return-void
.end method

.method public sending(Ljava/lang/String;)Z
    .registers 8

    .prologue
    const/4 v5, 0x5

    const/4 v4, 0x4

    const/4 v1, 0x1

    .line 94
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-eq v0, v4, :cond_25

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-eq v0, v5, :cond_25

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/16 v2, 0xa

    if-ne v0, v2, :cond_27

    :cond_25
    move v0, v1

    .line 102
    :goto_26
    return v0

    .line 97
    :cond_27
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 98
    iget-object v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2d

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-eq v3, v4, :cond_49

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v0, v5, :cond_2d

    :cond_49
    move v0, v1

    .line 99
    goto :goto_26

    .line 102
    :cond_4b
    const/4 v0, 0x0

    goto :goto_26
.end method

.method setStopped()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 807
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    .line 808
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v0, :cond_16

    .line 809
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    .line 810
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    if-nez v0, :cond_16

    .line 811
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onRunning(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 814
    :cond_16
    return-void
.end method

.method public start(Ljava/lang/String;[B)V
    .registers 7

    .prologue
    .line 197
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ">md5 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 198
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 199
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 200
    invoke-static {p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->md5([B)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->md5:Ljava/lang/String;

    .line 201
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 202
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ">ssta "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 203
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 204
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 205
    return-void
.end method

.method startKeepAlive()V
    .registers 5

    .prologue
    .line 836
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$KeepAlive;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    invoke-direct {v1, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$KeepAlive;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    const-wide/16 v2, 0x4e20

    invoke-interface {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->later(Ljava/lang/Runnable;J)V

    .line 837
    return-void
.end method

.method stat(Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 817
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    move v0, v1

    :goto_9
    if-ge v0, v3, :cond_4e

    aget-object v4, v2, v0

    .line 818
    const-string v5, "="

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 819
    array-length v5, v4

    const/4 v6, 0x2

    if-ge v5, v6, :cond_1a

    .line 817
    :cond_17
    :goto_17
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 822
    :cond_1a
    aget-object v5, v4, v1

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 824
    :try_start_20
    const-string v6, "tick"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_38

    .line 825
    const/4 v5, 0x1

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->tickS:I

    goto :goto_17

    .line 829
    :catch_36
    move-exception v4

    goto :goto_17

    .line 826
    :cond_38
    const-string v6, "str"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17

    .line 827
    const/4 v5, 0x1

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I
    :try_end_4d
    .catch Ljava/lang/NumberFormatException; {:try_start_20 .. :try_end_4d} :catch_36

    goto :goto_17

    .line 832
    :cond_4e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onInfo(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)V

    .line 833
    return-void
.end method

.method public stop()V
    .registers 4

    .prologue
    .line 293
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_9
    if-ltz v1, :cond_2a

    .line 294
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    .line 295
    const/4 v2, 0x7

    if-eq v0, v2, :cond_21

    const/4 v2, 0x6

    if-eq v0, v2, :cond_21

    const/4 v2, 0x4

    if-eq v0, v2, :cond_21

    const/4 v2, 0x5

    if-ne v0, v2, :cond_26

    .line 296
    :cond_21
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 293
    :cond_26
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_9

    .line 299
    :cond_2a
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 300
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v1, 0x8

    const-string v2, ">osto"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 301
    return-void
.end method

.method public strength(I)V
    .registers 7

    .prologue
    const/4 v4, 0x7

    .line 280
    const/4 v0, 0x1

    const/16 v1, 0x3c

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 281
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 282
    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v3, v4, :cond_12

    .line 283
    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 290
    :goto_24
    return-void

    .line 287
    :cond_25
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const-string v2, ">str"

    invoke-direct {v0, v4, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 288
    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 289
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    goto :goto_24
.end method

.method public swap(Ljava/lang/String;[B)V
    .registers 10

    .prologue
    const/4 v6, 0x7

    const/4 v5, 0x1

    .line 213
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 214
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    :goto_d
    if-ltz v2, :cond_39

    .line 215
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 216
    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v3, v6, :cond_1d

    .line 217
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 219
    :cond_1d
    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-eq v3, v6, :cond_30

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v4, 0x6

    if-eq v3, v4, :cond_30

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v4, 0x4

    if-eq v3, v4, :cond_30

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v3, 0x5

    if-ne v0, v3, :cond_35

    .line 220
    :cond_30
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 214
    :cond_35
    add-int/lit8 v0, v2, -0x1

    move v2, v0

    goto :goto_d

    .line 223
    :cond_39
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 224
    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->addSwap(Ljava/lang/String;[BIZ)V

    .line 225
    return-void
.end method

.method timedOut(I)V
    .registers 9

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x5

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 480
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    if-ne p1, v0, :cond_c

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-nez v0, :cond_d

    .line 524
    :cond_c
    :goto_c
    return-void

    .line 483
    :cond_d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 484
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/16 v2, 0xa

    if-ne v1, v2, :cond_24

    .line 485
    iput-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 486
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    .line 487
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->lsDone(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 488
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->next()V

    goto :goto_c

    .line 491
    :cond_24
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/16 v2, 0xb

    if-eq v1, v2, :cond_30

    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/16 v2, 0xc

    if-ne v1, v2, :cond_34

    .line 492
    :cond_30
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto :goto_c

    .line 495
    :cond_34
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u231b \u0431\u0435\u0437 \u043e\u0442\u0433\u043e\u0432\u043e\u0440: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cmd:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 496
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/16 v2, 0x9

    if-ne v1, v2, :cond_56

    .line 497
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto :goto_c

    .line 500
    :cond_56
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v2, 0x7

    if-ne v1, v2, :cond_66

    .line 501
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 502
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-interface {v1, p0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onStrength(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;IZ)V

    .line 504
    :cond_66
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v1, v4, :cond_84

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->unstuck:Z

    if-nez v1, :cond_84

    .line 505
    iput-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->unstuck:Z

    .line 506
    iput-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 507
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    .line 508
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 509
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->unstick()V

    .line 510
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->hello()V

    goto :goto_c

    .line 513
    :cond_84
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v1, v5, :cond_9d

    iget-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->sent:Z

    if-eqz v1, :cond_9d

    .line 515
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v2, v2

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->fill(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 516
    const-string v1, "\u26a0 \u043a\u0430\u0447\u0432\u0430\u043d\u0435\u0442\u043e \u043d\u0435 \u0437\u0430\u0432\u044a\u0440\u0448\u0438 \u2014 \u0434\u043e\u0432\u044a\u0440\u0448\u0432\u0430\u043c \u0433\u043e \u0441 \u043f\u0440\u0430\u0437\u043d\u0438 \u0440\u0435\u0434\u043e\u0432\u0435"

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 518
    :cond_9d
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v2, 0x6

    if-eq v1, v2, :cond_ab

    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-eq v1, v5, :cond_ab

    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_b1

    .line 519
    :cond_ab
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->dropStart()V

    .line 520
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->endSwap()V

    .line 522
    :cond_b1
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cmd:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v3

    invoke-interface {v1, p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onFailed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Ljava/lang/String;)V

    .line 523
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_c
.end method

.method unstick()V
    .registers 4

    .prologue
    .line 174
    const-string v0, "\u26a0 \u043f\u0430\u0434\u044a\u0442 \u043d\u0435 \u043e\u0442\u0433\u043e\u0432\u0430\u0440\u044f \u2014 \u043c\u043e\u0436\u0435 \u0434\u0430 \u0435 \u043e\u0441\u0442\u0430\u043d\u0430\u043b \u0432 \u043a\u0430\u0447\u0432\u0430\u043d\u0435; \u0434\u043e\u0432\u044a\u0440\u0448\u0432\u0430\u043c \u0433\u043e"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 175
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    const/4 v1, 0x0

    const/16 v2, 0x32c8

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->fill(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 176
    return-void
.end method

.method public upload(Ljava/lang/String;[B)V
    .registers 7

    .prologue
    .line 249
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ">md5 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 250
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 251
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 252
    invoke-static {p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->md5([B)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->md5:Ljava/lang/String;

    .line 253
    const/4 v1, -0x1

    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 254
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 255
    return-void
.end method
