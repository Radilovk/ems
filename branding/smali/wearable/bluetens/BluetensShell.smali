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

.field public running:Z

.field runningFile:Ljava/lang/String;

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
    .registers 1

    .prologue
    .line 52
    const-string v0, "X[A-Z0-9_]{2,10}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->OURS:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;Z)V
    .registers 6

    .prologue
    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->version:Ljava/lang/String;

    .line 61
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryMv:I

    .line 65
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keep:Ljava/util/Set;

    .line 69
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->have:Ljava/util/Map;

    .line 91
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->log:Ljava/util/List;

    .line 92
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->t0:J

    .line 107
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    .line 116
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    .line 117
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    .line 118
    iput-boolean p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->v2:Z

    .line 119
    return-void
.end method

.method public static ascii(Ljava/lang/String;)[B
    .registers 4

    .prologue
    .line 873
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    new-array v1, v0, [B

    .line 874
    const/4 v0, 0x0

    :goto_7
    array-length v2, v1

    if-ge v0, v2, :cond_14

    .line 875
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    .line 874
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 877
    :cond_14
    return-object v1
.end method

.method public static batteryOf(Ljava/lang/String;Z)I
    .registers 5

    .prologue
    .line 825
    if-nez p1, :cond_d

    const-string v0, "32769:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 826
    const/16 v0, 0x1388

    .line 835
    :goto_c
    return v0

    .line 828
    :cond_d
    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 829
    array-length v1, v0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2f

    const-string v1, "mv"

    const/4 v2, 0x1

    aget-object v2, v0, v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 831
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

    .line 832
    :catch_2e
    move-exception v0

    .line 835
    :cond_2f
    const/4 v0, -0x1

    goto :goto_c
.end method

.method static fill(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;
    .registers 5

    .prologue
    .line 164
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v1, 0x9

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 165
    const/4 v1, 0x2

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-array v1, v1, [B

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 166
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    const/16 v2, 0x20

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 167
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v2, v2

    add-int/lit8 v2, v2, -0x2

    const/16 v3, 0xd

    aput-byte v3, v1, v2

    .line 168
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    const/16 v3, 0xa

    aput-byte v3, v1, v2

    .line 169
    return-object v0
.end method

.method public static md5([B)Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v0, 0x0

    .line 882
    :try_start_1
    const-string v1, "MD5"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v1

    .line 883
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 884
    array-length v3, v1

    :goto_11
    if-ge v0, v3, :cond_2f

    aget-byte v4, v1, v0

    .line 885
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

    .line 884
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 887
    :cond_2f
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_32} :catch_34

    move-result-object v0

    .line 889
    :goto_33
    return-object v0

    .line 888
    :catch_34
    move-exception v0

    .line 889
    const-string v0, ""

    goto :goto_33
.end method

.method static refused(I)Z
    .registers 2

    .prologue
    .line 365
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

    .line 812
    const/16 v1, 0x3a

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 813
    if-gtz v1, :cond_b

    .line 819
    :goto_a
    return v0

    .line 817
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

    .line 818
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

    .line 840
    const-string v1, "="

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 841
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

    .line 842
    :goto_1d
    if-nez v1, :cond_28

    .line 848
    :goto_1f
    return v0

    .line 841
    :cond_20
    array-length v2, v1

    if-ne v2, v5, :cond_26

    aget-object v1, v1, v4

    goto :goto_1d

    :cond_26
    const/4 v1, 0x0

    goto :goto_1d

    .line 846
    :cond_28
    :try_start_28
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_2f
    .catch Ljava/lang/NumberFormatException; {:try_start_28 .. :try_end_2f} :catch_31

    move-result v0

    goto :goto_1f

    .line 847
    :catch_31
    move-exception v1

    goto :goto_1f
.end method

.method public static versionOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 854
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 855
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 856
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move v0, v1

    .line 857
    :goto_11
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v0, v2, :cond_43

    .line 858
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 859
    :goto_21
    const/16 v6, 0x30

    if-lt v2, v6, :cond_32

    const/16 v6, 0x39

    if-gt v2, v6, :cond_32

    .line 860
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 857
    :cond_2c
    :goto_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 858
    :cond_2f
    const/16 v2, 0x20

    goto :goto_21

    .line 861
    :cond_32
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_2c

    .line 862
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 863
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_2c

    .line 866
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

    .line 867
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

    .line 866
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_4e

    .line 867
    :cond_6d
    const-string v0, ""

    goto :goto_5c

    .line 869
    :cond_70
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V
    .registers 3

    .prologue
    .line 318
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->closed:Z

    if-eqz v0, :cond_5

    .line 323
    :goto_4
    return-void

    .line 321
    :cond_5
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 322
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->next()V

    goto :goto_4
.end method

.method addSwap(Ljava/lang/String;[BIZ)V
    .registers 10

    .prologue
    const/4 v4, 0x1

    .line 212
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

    .line 213
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 214
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 215
    iput-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    .line 216
    iput-boolean p4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->retried:Z

    .line 217
    iput p3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 218
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 219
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

    .line 220
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 221
    iput-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    .line 222
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 223
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x7

    const-string v2, ">str"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 224
    iput p3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 225
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 226
    return-void
.end method

.method public battery()V
    .registers 4

    .prologue
    .line 288
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x2

    const-string v2, ">bat"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 289
    return-void
.end method

.method public batteryPct()I
    .registers 4

    .prologue
    .line 305
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryMv:I

    if-gez v0, :cond_6

    .line 306
    const/4 v0, -0x1

    .line 312
    :goto_5
    return v0

    .line 308
    :cond_6
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->v2:Z

    if-eqz v0, :cond_1c

    .line 309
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

    .line 311
    :cond_1c
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryMv:I

    const/16 v1, 0xed8

    if-gt v0, v1, :cond_26

    const/4 v0, 0x1

    .line 312
    :goto_23
    mul-int/lit8 v0, v0, 0x19

    goto :goto_5

    .line 311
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

    .line 354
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

    .line 361
    :cond_17
    :goto_17
    return-void

    .line 357
    :cond_18
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->sent:Z

    .line 358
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

    .line 359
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

    .line 360
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    invoke-interface {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->send([B)V

    goto :goto_17

    .line 359
    :cond_6e
    const-string v0, ""

    goto :goto_59
.end method

.method public clearMemory()V
    .registers 4

    .prologue
    .line 391
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keep:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 392
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->runningFile:Ljava/lang/String;

    if-eqz v0, :cond_14

    .line 393
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keep:Ljava/util/Set;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->runningFile:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 395
    :cond_14
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v1, 0xa

    const-string v2, ">ls"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 396
    const-string v0, "\ud83e\uddf9 \u0447\u0438\u0441\u0442\u044f \u043f\u0430\u043c\u0435\u0442\u0442\u0430 \u2014 \u043c\u0430\u0445\u0430\u043c \u043d\u0430\u0448\u0438\u0442\u0435 \u0444\u0430\u0439\u043b\u043e\u0432\u0435, \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0438\u0442\u0435 \u043d\u0430 \u043f\u0440\u043e\u0438\u0437\u0432\u043e\u0434\u0438\u0442\u0435\u043b\u044f \u043e\u0441\u0442\u0430\u0432\u0430\u0442"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 397
    return-void
.end method

.method public close()V
    .registers 2

    .prologue
    .line 296
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->closed:Z

    .line 297
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 298
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 299
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    .line 300
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    .line 301
    return-void
.end method

.method done()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 436
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 437
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 438
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    .line 439
    if-eqz v0, :cond_1a

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1a

    .line 440
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->uploading:Z

    .line 441
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onUpload(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 443
    :cond_1a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->next()V

    .line 444
    return-void
.end method

.method dropStart()V
    .registers 4

    .prologue
    .line 526
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_9
    if-ltz v1, :cond_27

    .line 527
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    .line 528
    const/4 v2, 0x6

    if-eq v0, v2, :cond_1e

    const/4 v2, 0x5

    if-eq v0, v2, :cond_1e

    const/4 v2, 0x7

    if-ne v0, v2, :cond_23

    .line 529
    :cond_1e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 526
    :cond_23
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_9

    .line 532
    :cond_27
    return-void
.end method

.method endSwap()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 516
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    if-eqz v0, :cond_10

    .line 517
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 518
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-nez v0, :cond_10

    .line 519
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onRunning(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 522
    :cond_10
    return-void
.end method

.method public has(Ljava/lang/String;[B)Z
    .registers 5

    .prologue
    .line 73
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
    .line 174
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x1

    const-string v2, ">ver"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 175
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x2

    const-string v2, ">bat"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 176
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x3

    const-string v2, ">stat"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 177
    return-void
.end method

.method public idle()Z
    .registers 2

    .prologue
    .line 292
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
    .line 799
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    if-ne p1, v0, :cond_c

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->closed:Z

    if-nez v0, :cond_c

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-nez v0, :cond_d

    .line 806
    :cond_c
    :goto_c
    return-void

    .line 802
    :cond_d
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->idle()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 803
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->battery()V

    .line 805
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

    .line 400
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 401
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

    .line 402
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

    .line 403
    :cond_2f
    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_33
    move v0, v1

    .line 407
    :goto_34
    const/16 v3, 0x1e

    if-ge v0, v3, :cond_64

    .line 408
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v4, "XM%02d"

    new-array v5, v7, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v1

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 409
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

    .line 410
    :cond_5e
    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 407
    :cond_61
    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    .line 413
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

    .line 414
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keep:Ljava/util/Set;

    invoke-interface {v6, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_80

    .line 415
    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 413
    :cond_80
    add-int/lit8 v0, v0, 0x1

    goto :goto_71

    .line 419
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

    .line 420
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

    .line 421
    iput-object v0, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 422
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    add-int/lit8 v0, v1, 0x1

    invoke-interface {v5, v1, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    move v1, v0

    .line 423
    goto :goto_87

    .line 424
    :cond_b8
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->then:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-eqz v0, :cond_c3

    .line 425
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    iget-object v3, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->then:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    invoke-interface {v0, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 427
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

    .line 428
    return-void
.end method

.method makeRoom(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V
    .registers 6

    .prologue
    .line 373
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x5

    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cmd:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 374
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 375
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 376
    iget v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 377
    iget-boolean v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    .line 378
    iget-boolean v1, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->retried:Z

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->retried:Z

    .line 379
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cleaned:Z

    .line 380
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v2, 0xa

    const-string v3, ">ls"

    invoke-direct {v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 381
    iput-object v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->then:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 382
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 383
    const-string v0, "\u26a0 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e \u043d\u0435 \u043f\u0440\u0438\u0435 \u043d\u043e\u0432 \u0444\u0430\u0439\u043b \u2014 \u043f\u0440\u0430\u0432\u044f \u043c\u044f\u0441\u0442\u043e (\u043c\u0430\u0445\u0430\u043c \u043d\u0430\u0448\u0438 \u0441\u0442\u0430\u0440\u0438 \u0444\u0430\u0439\u043b\u043e\u0432\u0435)"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 384
    return-void
.end method

.method next()V
    .registers 11

    .prologue
    const-wide/16 v8, 0x1c2

    const-wide/16 v2, 0x0

    const/4 v6, 0x5

    const/4 v5, 0x1

    .line 326
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->closed:Z

    if-eqz v0, :cond_17

    .line 351
    :cond_16
    :goto_16
    return-void

    .line 329
    :cond_17
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 330
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    .line 331
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v4, 0x7

    if-ne v0, v4, :cond_67

    .line 332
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

    .line 349
    :goto_49
    const-wide/16 v4, 0x1f40

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v0, v6, :cond_5b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v0, v0

    int-to-long v2, v0

    const-wide/16 v6, 0x4

    mul-long/2addr v2, v6

    add-long/2addr v2, v8

    :cond_5b
    add-long/2addr v2, v4

    .line 350
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;

    invoke-direct {v4, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    invoke-interface {v0, v4, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->later(Ljava/lang/Runnable;J)V

    goto :goto_16

    .line 333
    :cond_67
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v0, v6, :cond_86

    .line 334
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->uploading:Z

    .line 335
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onUpload(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 336
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cmd:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->send(Ljava/lang/String;)V

    .line 337
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$CatGo;

    invoke-direct {v4, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$CatGo;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    invoke-interface {v0, v4, v8, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->later(Ljava/lang/Runnable;J)V

    goto :goto_49

    .line 338
    :cond_86
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/16 v4, 0xa

    if-ne v0, v4, :cond_a1

    .line 339
    const-string v0, ">ls"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->send(Ljava/lang/String;)V

    .line 340
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;

    invoke-direct {v2, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    const-wide/16 v4, 0x9c4

    invoke-interface {v0, v2, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->later(Ljava/lang/Runnable;J)V

    goto/16 :goto_16

    .line 342
    :cond_a1
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/16 v4, 0x9

    if-ne v0, v4, :cond_df

    .line 343
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    if-eqz v0, :cond_d6

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    :goto_b5
    invoke-interface {v4, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->send([B)V

    .line 344
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;

    invoke-direct {v5, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    const-wide/16 v6, 0x1f4

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    if-eqz v0, :cond_dd

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v0, v0

    int-to-long v0, v0

    const-wide/16 v2, 0x2

    mul-long/2addr v0, v2

    :goto_d0
    add-long/2addr v0, v6

    invoke-interface {v4, v5, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->later(Ljava/lang/Runnable;J)V

    goto/16 :goto_16

    .line 343
    :cond_d6
    const-string v0, "\r\n"

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B

    move-result-object v0

    goto :goto_b5

    :cond_dd
    move-wide v0, v2

    .line 344
    goto :goto_d0

    .line 347
    :cond_df
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cmd:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->send(Ljava/lang/String;)V

    goto/16 :goto_49
.end method

.method note(Ljava/lang/String;)V
    .registers 11

    .prologue
    const/4 v8, 0x0

    .line 95
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->t0:J

    sub-long/2addr v0, v2

    .line 96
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

    .line 97
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->log:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x78

    if-le v0, v1, :cond_37

    .line 98
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->log:Ljava/util/List;

    invoke-interface {v0, v8}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 100
    :cond_37
    return-void
.end method

.method notify(Ljava/lang/String;)V
    .registers 7

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 732
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 733
    aget-object v1, v0, v3

    .line 734
    const-string v2, "strength"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2b

    array-length v2, v0

    if-le v2, v4, :cond_2b

    .line 736
    const/4 v1, 0x1

    :try_start_16
    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 737
    if-ltz v0, :cond_2a

    .line 738
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 739
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v2, 0x1

    invoke-interface {v1, p0, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onStrength(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;IZ)V
    :try_end_2a
    .catch Ljava/lang/NumberFormatException; {:try_start_16 .. :try_end_2a} :catch_9e

    .line 763
    :cond_2a
    :goto_2a
    return-void

    .line 743
    :cond_2b
    const-string v0, "stop"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 744
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->setStopped()V

    .line 745
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v1, 0x6

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 746
    :cond_3d
    const-string v0, "noload"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 747
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 748
    :cond_4b
    const-string v0, "low"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5f

    .line 749
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 750
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->setStopped()V

    .line 751
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v1, 0x2

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 752
    :cond_5f
    const-string v0, "shutdown"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6f

    const-string v0, "disconnect"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 753
    :cond_6f
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 754
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->setStopped()V

    .line 755
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v1, 0x3

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 756
    :cond_7b
    const-string v0, "error"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8f

    .line 757
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 758
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->setStopped()V

    .line 759
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v1, 0x4

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 760
    :cond_8f
    const-string v0, "insufficient"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 761
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v1, 0x5

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 741
    :catch_9e
    move-exception v0

    goto :goto_2a
.end method

.method public onBytes([B)V
    .registers 9

    .prologue
    const/16 v6, 0xd

    const/4 v1, 0x0

    .line 537
    if-eqz p1, :cond_9

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->closed:Z

    if-eqz v0, :cond_a

    .line 562
    :cond_9
    return-void

    .line 540
    :cond_a
    array-length v2, p1

    move v0, v1

    :goto_c
    if-ge v0, v2, :cond_9

    aget-byte v3, p1, v0

    .line 541
    and-int/lit16 v3, v3, 0xff

    int-to-char v3, v3

    .line 542
    const/16 v4, 0xa

    if-ne v3, v4, :cond_2e

    iget-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    if-eqz v4, :cond_2e

    .line 543
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    .line 544
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 545
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 546
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->onLine(Ljava/lang/String;)V

    .line 540
    :cond_2b
    :goto_2b
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    .line 547
    :cond_2e
    if-ne v3, v6, :cond_3d

    .line 548
    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    if-eqz v3, :cond_39

    .line 549
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 551
    :cond_39
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    goto :goto_2b

    .line 553
    :cond_3d
    iget-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    if-eqz v4, :cond_48

    .line 554
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 555
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    .line 557
    :cond_48
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    const/16 v5, 0x400

    if-ge v4, v5, :cond_2b

    .line 558
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2b
.end method

.method onLine(Ljava/lang/String;)V
    .registers 10

    .prologue
    const/16 v5, 0x5a

    const/4 v7, -0x1

    const/high16 v6, -0x80000000

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 565
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 566
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_12

    .line 729
    :cond_11
    :goto_11
    return-void

    .line 569
    :cond_12
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u2190 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v5, :cond_5a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\u2026"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3a
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 570
    const-string v0, "NOTIFY "

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 571
    const/4 v0, 0x7

    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->notify(Ljava/lang/String;)V

    goto :goto_11

    :cond_5a
    move-object v0, v1

    .line 569
    goto :goto_3a

    .line 574
    :cond_5c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-eqz v0, :cond_11

    .line 577
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    packed-switch v0, :pswitch_data_274

    goto :goto_11

    .line 579
    :pswitch_68
    const-string v0, "v."

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_78

    const-string v0, "ver"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 580
    :cond_78
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->versionOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->version:Ljava/lang/String;

    .line 581
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onInfo(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)V

    .line 582
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto :goto_11

    .line 586
    :pswitch_87
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->v2:Z

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryOf(Ljava/lang/String;Z)I

    move-result v0

    .line 587
    if-ltz v0, :cond_11

    .line 588
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryMv:I

    .line 589
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onInfo(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)V

    .line 590
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 595
    :pswitch_9b
    const-string v0, "tick"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ab

    const-string v0, "md5"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 596
    :cond_ab
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->stat(Ljava/lang/String;)V

    .line 597
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 601
    :pswitch_b3
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 602
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 603
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->md5:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_119

    .line 604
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

    .line 605
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    iput-object v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 606
    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    iput-object v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 607
    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    iput v4, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 608
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v4, v3, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 612
    :cond_fc
    :goto_fc
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->md5:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_124

    .line 613
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keep:Ljava/util/Set;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 614
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->have:Ljava/util/Map;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->md5:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 618
    :goto_114
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 609
    :cond_119
    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    if-ne v2, v7, :cond_fc

    .line 610
    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    goto :goto_fc

    .line 616
    :cond_124
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->have:Ljava/util/Map;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_114

    .line 622
    :pswitch_12c
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->status(Ljava/lang/String;)I

    move-result v0

    .line 623
    const/4 v1, 0x3

    if-ne v0, v1, :cond_164

    .line 624
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    if-ne v0, v7, :cond_13f

    .line 625
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    .line 627
    :cond_13f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    if-eqz v0, :cond_15f

    .line 628
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keep:Ljava/util/Set;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 629
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->have:Ljava/util/Map;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->md5([B)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 631
    :cond_15f
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 632
    :cond_164
    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->refused(I)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 633
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 634
    iget-boolean v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->sent:Z

    if-nez v0, :cond_186

    move v0, v2

    .line 635
    :goto_171
    iput-boolean v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->sent:Z

    .line 636
    if-nez v0, :cond_17a

    .line 637
    const-string v0, "   (\u043e\u0442\u043a\u0430\u0437\u044a\u0442 \u0434\u043e\u0439\u0434\u0435 \u0441\u043b\u0435\u0434 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0430\u0442\u0430)"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 639
    :cond_17a
    iget-boolean v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cleaned:Z

    if-nez v0, :cond_188

    .line 640
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->makeRoom(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 650
    :goto_181
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    :cond_186
    move v0, v3

    .line 634
    goto :goto_171

    .line 641
    :cond_188
    iget-boolean v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    if-eqz v0, :cond_194

    iget-boolean v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->retried:Z

    if-nez v0, :cond_194

    .line 644
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->retrySwap(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    goto :goto_181

    .line 646
    :cond_194
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->dropStart()V

    .line 647
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->endSwap()V

    .line 648
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const-string v1, "full"

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onFailed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Ljava/lang/String;)V

    goto :goto_181

    .line 655
    :pswitch_1a2
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->status(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v6, :cond_1c3

    const-string v0, "X[A-Z0-9_]{2,10}.*"

    invoke-virtual {v1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1c3

    .line 656
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 657
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 658
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    .line 659
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->lsDone(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 660
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->next()V

    goto/16 :goto_11

    .line 662
    :cond_1c3
    sget-object v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->OURS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 663
    :goto_1c9
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 664
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->names:Ljava/util/List;

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c9

    .line 670
    :pswitch_1db
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->status(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v6, :cond_11

    .line 671
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->have:Ljava/util/Map;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 672
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 676
    :pswitch_1ef
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->status(Ljava/lang/String;)I

    move-result v0

    .line 677
    if-eq v0, v6, :cond_11

    .line 678
    if-ltz v0, :cond_23a

    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_23a

    .line 679
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    if-eqz v0, :cond_210

    .line 680
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keep:Ljava/util/Set;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 681
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->runningFile:Ljava/lang/String;

    .line 683
    :cond_210
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    .line 684
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    .line 685
    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 686
    iput v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->tickS:I

    .line 687
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    if-eqz v1, :cond_22f

    .line 688
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 689
    if-nez v0, :cond_227

    .line 690
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onRunning(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 696
    :cond_227
    :goto_227
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->startKeepAlive()V

    .line 702
    :goto_22a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 693
    :cond_22f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onRunning(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 694
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onStrength(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;IZ)V

    goto :goto_227

    .line 698
    :cond_23a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->dropStart()V

    .line 699
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->endSwap()V

    .line 700
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const-string v1, "ssta"

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onFailed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Ljava/lang/String;)V

    goto :goto_22a

    .line 707
    :pswitch_248
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strengthOf(Ljava/lang/String;)I

    move-result v0

    .line 708
    if-ltz v0, :cond_11

    .line 709
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 710
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v1, p0, v0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onStrength(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;IZ)V

    .line 711
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 716
    :pswitch_25a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    if-nez v0, :cond_11

    .line 717
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 721
    :pswitch_265
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->status(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v6, :cond_11

    .line 722
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->setStopped()V

    .line 723
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 577
    nop

    :pswitch_data_274
    .packed-switch 0x1
        :pswitch_68
        :pswitch_87
        :pswitch_9b
        :pswitch_b3
        :pswitch_12c
        :pswitch_1ef
        :pswitch_248
        :pswitch_265
        :pswitch_25a
        :pswitch_1a2
        :pswitch_1db
    .end packed-switch
.end method

.method public play(Ljava/lang/String;I)V
    .registers 10

    .prologue
    const/4 v6, 0x7

    const/4 v5, 0x1

    .line 246
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    move v1, p2

    :goto_c
    if-ltz v2, :cond_2d

    .line 247
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v0, v6, :cond_66

    .line 248
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 249
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 246
    :goto_29
    add-int/lit8 v2, v2, -0x1

    move v1, v0

    goto :goto_c

    .line 252
    :cond_2d
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 253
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

    .line 254
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 255
    iput-boolean v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    .line 256
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 257
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const-string v2, ">str"

    invoke-direct {v0, v6, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 258
    const/16 v2, 0x3c

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 259
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 260
    return-void

    :cond_66
    move v0, v1

    goto :goto_29
.end method

.method retrySwap(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V
    .registers 9

    .prologue
    const/4 v6, 0x0

    .line 494
    const/4 v1, 0x0

    .line 495
    iget v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 496
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v3, v0

    :goto_d
    if-ltz v3, :cond_2e

    .line 497
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 498
    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v5, 0x5

    if-ne v4, v5, :cond_23

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    if-eqz v4, :cond_23

    if-nez v1, :cond_23

    move-object v1, v0

    .line 501
    :cond_23
    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v5, 0x7

    if-ne v4, v5, :cond_5a

    .line 502
    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 496
    :goto_2a
    add-int/lit8 v3, v3, -0x1

    move v2, v0

    goto :goto_d

    .line 505
    :cond_2e
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->dropStart()V

    .line 506
    if-eqz v1, :cond_58

    .line 509
    :goto_33
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v4, 0x8

    const-string v5, ">osto"

    invoke-direct {v3, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-interface {v0, v6, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 510
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v4, 0x9

    const-string v5, ""

    invoke-direct {v3, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-interface {v0, v6, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 511
    iget-object v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    const/4 v3, 0x1

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->addSwap(Ljava/lang/String;[BIZ)V

    .line 512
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
    .line 431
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

    .line 432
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

    .line 433
    return-void
.end method

.method public sending(Ljava/lang/String;)Z
    .registers 8

    .prologue
    const/4 v5, 0x5

    const/4 v4, 0x4

    const/4 v1, 0x1

    .line 78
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

    .line 86
    :goto_26
    return v0

    .line 81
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

    .line 82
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

    .line 83
    goto :goto_26

    .line 86
    :cond_4b
    const/4 v0, 0x0

    goto :goto_26
.end method

.method setStopped()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 766
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    .line 767
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v0, :cond_16

    .line 768
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    .line 769
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    if-nez v0, :cond_16

    .line 770
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onRunning(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 773
    :cond_16
    return-void
.end method

.method public start(Ljava/lang/String;[B)V
    .registers 7

    .prologue
    .line 181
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

    .line 182
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 183
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 184
    invoke-static {p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->md5([B)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->md5:Ljava/lang/String;

    .line 185
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 186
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

    .line 187
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 188
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 189
    return-void
.end method

.method startKeepAlive()V
    .registers 5

    .prologue
    .line 795
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$KeepAlive;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    invoke-direct {v1, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$KeepAlive;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    const-wide/16 v2, 0x4e20

    invoke-interface {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->later(Ljava/lang/Runnable;J)V

    .line 796
    return-void
.end method

.method stat(Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 776
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    move v0, v1

    :goto_9
    if-ge v0, v3, :cond_4e

    aget-object v4, v2, v0

    .line 777
    const-string v5, "="

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 778
    array-length v5, v4

    const/4 v6, 0x2

    if-ge v5, v6, :cond_1a

    .line 776
    :cond_17
    :goto_17
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 781
    :cond_1a
    aget-object v5, v4, v1

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 783
    :try_start_20
    const-string v6, "tick"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_38

    .line 784
    const/4 v5, 0x1

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->tickS:I

    goto :goto_17

    .line 788
    :catch_36
    move-exception v4

    goto :goto_17

    .line 785
    :cond_38
    const-string v6, "str"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17

    .line 786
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

    .line 791
    :cond_4e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onInfo(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)V

    .line 792
    return-void
.end method

.method public stop()V
    .registers 4

    .prologue
    .line 277
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_9
    if-ltz v1, :cond_2a

    .line 278
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    .line 279
    const/4 v2, 0x7

    if-eq v0, v2, :cond_21

    const/4 v2, 0x6

    if-eq v0, v2, :cond_21

    const/4 v2, 0x4

    if-eq v0, v2, :cond_21

    const/4 v2, 0x5

    if-ne v0, v2, :cond_26

    .line 280
    :cond_21
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 277
    :cond_26
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_9

    .line 283
    :cond_2a
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 284
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v1, 0x8

    const-string v2, ">osto"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 285
    return-void
.end method

.method public strength(I)V
    .registers 7

    .prologue
    const/4 v4, 0x7

    .line 264
    const/4 v0, 0x1

    const/16 v1, 0x3c

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 265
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

    .line 266
    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v3, v4, :cond_12

    .line 267
    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 274
    :goto_24
    return-void

    .line 271
    :cond_25
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const-string v2, ">str"

    invoke-direct {v0, v4, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 272
    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 273
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    goto :goto_24
.end method

.method public swap(Ljava/lang/String;[B)V
    .registers 10

    .prologue
    const/4 v6, 0x7

    const/4 v5, 0x1

    .line 197
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 198
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    :goto_d
    if-ltz v2, :cond_39

    .line 199
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 200
    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v3, v6, :cond_1d

    .line 201
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 203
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

    .line 204
    :cond_30
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 198
    :cond_35
    add-int/lit8 v0, v2, -0x1

    move v2, v0

    goto :goto_d

    .line 207
    :cond_39
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 208
    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->addSwap(Ljava/lang/String;[BIZ)V

    .line 209
    return-void
.end method

.method timedOut(I)V
    .registers 9

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x5

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 447
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    if-ne p1, v0, :cond_c

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-nez v0, :cond_d

    .line 491
    :cond_c
    :goto_c
    return-void

    .line 450
    :cond_d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 451
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/16 v2, 0xa

    if-ne v1, v2, :cond_24

    .line 452
    iput-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 453
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    .line 454
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->lsDone(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 455
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->next()V

    goto :goto_c

    .line 458
    :cond_24
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/16 v2, 0xb

    if-ne v1, v2, :cond_2e

    .line 459
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto :goto_c

    .line 462
    :cond_2e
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

    .line 463
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/16 v2, 0x9

    if-ne v1, v2, :cond_50

    .line 464
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto :goto_c

    .line 467
    :cond_50
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v2, 0x7

    if-ne v1, v2, :cond_60

    .line 468
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 469
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-interface {v1, p0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onStrength(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;IZ)V

    .line 471
    :cond_60
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v1, v4, :cond_7e

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->unstuck:Z

    if-nez v1, :cond_7e

    .line 472
    iput-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->unstuck:Z

    .line 473
    iput-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 474
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    .line 475
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 476
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->unstick()V

    .line 477
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->hello()V

    goto :goto_c

    .line 480
    :cond_7e
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v1, v5, :cond_97

    iget-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->sent:Z

    if-eqz v1, :cond_97

    .line 482
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v2, v2

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->fill(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 483
    const-string v1, "\u26a0 \u043a\u0430\u0447\u0432\u0430\u043d\u0435\u0442\u043e \u043d\u0435 \u0437\u0430\u0432\u044a\u0440\u0448\u0438 \u2014 \u0434\u043e\u0432\u044a\u0440\u0448\u0432\u0430\u043c \u0433\u043e \u0441 \u043f\u0440\u0430\u0437\u043d\u0438 \u0440\u0435\u0434\u043e\u0432\u0435"

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 485
    :cond_97
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v2, 0x6

    if-eq v1, v2, :cond_a5

    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-eq v1, v5, :cond_a5

    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_ab

    .line 486
    :cond_a5
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->dropStart()V

    .line 487
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->endSwap()V

    .line 489
    :cond_ab
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cmd:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v3

    invoke-interface {v1, p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onFailed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Ljava/lang/String;)V

    .line 490
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_c
.end method

.method unstick()V
    .registers 4

    .prologue
    .line 158
    const-string v0, "\u26a0 \u043f\u0430\u0434\u044a\u0442 \u043d\u0435 \u043e\u0442\u0433\u043e\u0432\u0430\u0440\u044f \u2014 \u043c\u043e\u0436\u0435 \u0434\u0430 \u0435 \u043e\u0441\u0442\u0430\u043d\u0430\u043b \u0432 \u043a\u0430\u0447\u0432\u0430\u043d\u0435; \u0434\u043e\u0432\u044a\u0440\u0448\u0432\u0430\u043c \u0433\u043e"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 159
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    const/4 v1, 0x0

    const/16 v2, 0x32c8

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->fill(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 160
    return-void
.end method

.method public upload(Ljava/lang/String;[B)V
    .registers 7

    .prologue
    .line 233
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

    .line 234
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 235
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 236
    invoke-static {p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->md5([B)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->md5:Ljava/lang/String;

    .line 237
    const/4 v1, -0x1

    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 238
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 239
    return-void
.end method
