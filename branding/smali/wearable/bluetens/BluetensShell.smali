.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;
.super Ljava/lang/Object;
.source "BluetensShell.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$KeepAlive;
    }
.end annotation


# static fields
.field static final BAT:I = 0x2

.field static final CAT:I = 0x5

.field static final FLUSH:I = 0x9

.field static final FLUSH_MS:J = 0x1f4L

.field public static final KEEP_ALIVE_MS:J = 0x4e20L

.field public static final MAX_STRENGTH:I = 0x3c

.field static final MD5:I = 0x4

.field public static final NOTICE_ERROR:I = 0x4

.field public static final NOTICE_FULL:I = 0x5

.field public static final NOTICE_LOW:I = 0x2

.field public static final NOTICE_NOLOAD:I = 0x1

.field public static final NOTICE_OFF:I = 0x3

.field public static final NOTICE_STOP:I = 0x6

.field static final OSTO:I = 0x8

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

.field final io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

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
.method public constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;Z)V
    .registers 6

    .prologue
    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->version:Ljava/lang/String;

    .line 55
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryMv:I

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->log:Ljava/util/List;

    .line 62
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->t0:J

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    .line 86
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    .line 87
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    .line 88
    iput-boolean p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->v2:Z

    .line 89
    return-void
.end method

.method public static ascii(Ljava/lang/String;)[B
    .registers 4

    .prologue
    .line 704
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    new-array v1, v0, [B

    .line 705
    const/4 v0, 0x0

    :goto_7
    array-length v2, v1

    if-ge v0, v2, :cond_14

    .line 706
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    .line 705
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 708
    :cond_14
    return-object v1
.end method

.method public static batteryOf(Ljava/lang/String;Z)I
    .registers 5

    .prologue
    .line 656
    if-nez p1, :cond_d

    const-string v0, "32769:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 657
    const/16 v0, 0x1388

    .line 666
    :goto_c
    return v0

    .line 659
    :cond_d
    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 660
    array-length v1, v0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2f

    const-string v1, "mv"

    const/4 v2, 0x1

    aget-object v2, v0, v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 662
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

    .line 663
    :catch_2e
    move-exception v0

    .line 666
    :cond_2f
    const/4 v0, -0x1

    goto :goto_c
.end method

.method static fill(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;
    .registers 5

    .prologue
    .line 127
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v1, 0x9

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 128
    const/4 v1, 0x2

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-array v1, v1, [B

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 129
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    const/16 v2, 0x20

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 130
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v2, v2

    add-int/lit8 v2, v2, -0x2

    const/16 v3, 0xd

    aput-byte v3, v1, v2

    .line 131
    iget-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    const/16 v3, 0xa

    aput-byte v3, v1, v2

    .line 132
    return-object v0
.end method

.method public static md5([B)Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v0, 0x0

    .line 713
    :try_start_1
    const-string v1, "MD5"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v1

    .line 714
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 715
    array-length v3, v1

    :goto_11
    if-ge v0, v3, :cond_2f

    aget-byte v4, v1, v0

    .line 716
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

    .line 715
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 718
    :cond_2f
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_32} :catch_34

    move-result-object v0

    .line 720
    :goto_33
    return-object v0

    .line 719
    :catch_34
    move-exception v0

    .line 720
    const-string v0, ""

    goto :goto_33
.end method

.method public static status(Ljava/lang/String;)I
    .registers 4

    .prologue
    const/high16 v0, -0x80000000

    .line 643
    const/16 v1, 0x3a

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 644
    if-gtz v1, :cond_b

    .line 650
    :goto_a
    return v0

    .line 648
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

    .line 649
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

    .line 671
    const-string v1, "="

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 672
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

    .line 673
    :goto_1d
    if-nez v1, :cond_28

    .line 679
    :goto_1f
    return v0

    .line 672
    :cond_20
    array-length v2, v1

    if-ne v2, v5, :cond_26

    aget-object v1, v1, v4

    goto :goto_1d

    :cond_26
    const/4 v1, 0x0

    goto :goto_1d

    .line 677
    :cond_28
    :try_start_28
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_2f
    .catch Ljava/lang/NumberFormatException; {:try_start_28 .. :try_end_2f} :catch_31

    move-result v0

    goto :goto_1f

    .line 678
    :catch_31
    move-exception v1

    goto :goto_1f
.end method

.method public static versionOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 685
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 686
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 687
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move v0, v1

    .line 688
    :goto_11
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v0, v2, :cond_43

    .line 689
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 690
    :goto_21
    const/16 v6, 0x30

    if-lt v2, v6, :cond_32

    const/16 v6, 0x39

    if-gt v2, v6, :cond_32

    .line 691
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 688
    :cond_2c
    :goto_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 689
    :cond_2f
    const/16 v2, 0x20

    goto :goto_21

    .line 692
    :cond_32
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_2c

    .line 693
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 694
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_2c

    .line 697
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

    .line 698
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

    .line 697
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_4e

    .line 698
    :cond_6d
    const-string v0, ""

    goto :goto_5c

    .line 700
    :cond_70
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V
    .registers 3

    .prologue
    .line 281
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->closed:Z

    if-eqz v0, :cond_5

    .line 286
    :goto_4
    return-void

    .line 284
    :cond_5
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 285
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->next()V

    goto :goto_4
.end method

.method addSwap(Ljava/lang/String;[BIZ)V
    .registers 10

    .prologue
    const/4 v4, 0x1

    .line 175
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

    .line 176
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 177
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 178
    iput-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    .line 179
    iput-boolean p4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->retried:Z

    .line 180
    iput p3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 181
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 182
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

    .line 183
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 184
    iput-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    .line 185
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 186
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x7

    const-string v2, ">str"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 187
    iput p3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 188
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 189
    return-void
.end method

.method public battery()V
    .registers 4

    .prologue
    .line 251
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x2

    const-string v2, ">bat"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 252
    return-void
.end method

.method public batteryPct()I
    .registers 4

    .prologue
    .line 268
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryMv:I

    if-gez v0, :cond_6

    .line 269
    const/4 v0, -0x1

    .line 275
    :goto_5
    return v0

    .line 271
    :cond_6
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->v2:Z

    if-eqz v0, :cond_1c

    .line 272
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

    .line 274
    :cond_1c
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryMv:I

    const/16 v1, 0xed8

    if-gt v0, v1, :cond_26

    const/4 v0, 0x1

    .line 275
    :goto_23
    mul-int/lit8 v0, v0, 0x19

    goto :goto_5

    .line 274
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

.method public close()V
    .registers 2

    .prologue
    .line 259
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->closed:Z

    .line 260
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 261
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 262
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    .line 263
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    .line 264
    return-void
.end method

.method done()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 320
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 321
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 322
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    .line 323
    if-eqz v0, :cond_1a

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1a

    .line 324
    iput-boolean v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->uploading:Z

    .line 325
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onUpload(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 327
    :cond_1a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->next()V

    .line 328
    return-void
.end method

.method dropStart()V
    .registers 4

    .prologue
    .line 399
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_9
    if-ltz v1, :cond_27

    .line 400
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    .line 401
    const/4 v2, 0x6

    if-eq v0, v2, :cond_1e

    const/4 v2, 0x5

    if-eq v0, v2, :cond_1e

    const/4 v2, 0x7

    if-ne v0, v2, :cond_23

    .line 402
    :cond_1e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 399
    :cond_23
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_9

    .line 405
    :cond_27
    return-void
.end method

.method endSwap()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 389
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    if-eqz v0, :cond_10

    .line 390
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 391
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-nez v0, :cond_10

    .line 392
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onRunning(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 395
    :cond_10
    return-void
.end method

.method public hello()V
    .registers 4

    .prologue
    .line 137
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x1

    const-string v2, ">ver"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 138
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x2

    const-string v2, ">bat"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 139
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v1, 0x3

    const-string v2, ">stat"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 140
    return-void
.end method

.method public idle()Z
    .registers 2

    .prologue
    .line 255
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
    .line 630
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    if-ne p1, v0, :cond_c

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->closed:Z

    if-nez v0, :cond_c

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-nez v0, :cond_d

    .line 637
    :cond_c
    :goto_c
    return-void

    .line 633
    :cond_d
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->idle()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 634
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->battery()V

    .line 636
    :cond_16
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$KeepAlive;

    invoke-direct {v1, p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$KeepAlive;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    const-wide/16 v2, 0x4e20

    invoke-interface {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->later(Ljava/lang/Runnable;J)V

    goto :goto_c
.end method

.method next()V
    .registers 11

    .prologue
    const-wide/16 v2, 0x0

    const/16 v9, 0x78

    const/4 v8, 0x5

    const/4 v5, 0x1

    const/4 v7, 0x0

    .line 289
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_17

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->closed:Z

    if-eqz v0, :cond_18

    .line 312
    :cond_17
    :goto_17
    return-void

    .line 292
    :cond_18
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 293
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    .line 294
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v4, 0x7

    if-ne v0, v4, :cond_66

    .line 295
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

    .line 310
    :goto_49
    const-wide/16 v4, 0x1f40

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v0, v8, :cond_5a

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v0, v0

    int-to-long v2, v0

    const-wide/16 v6, 0x4

    mul-long/2addr v2, v6

    :cond_5a
    add-long/2addr v2, v4

    .line 311
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;

    invoke-direct {v4, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    invoke-interface {v0, v4, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->later(Ljava/lang/Runnable;J)V

    goto :goto_17

    .line 296
    :cond_66
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v0, v8, :cond_cd

    .line 297
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->uploading:Z

    .line 298
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onUpload(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 299
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cmd:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->send(Ljava/lang/String;)V

    .line 300
    new-instance v0, Ljava/lang/String;

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v5, v5

    invoke-static {v5, v9}, Ljava/lang/Math;->min(II)I

    move-result v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, v4, v7, v5, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 301
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u2192 ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v5, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " B] "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v0, v0

    if-le v0, v9, :cond_ca

    const-string v0, "\u2026"

    :goto_b5
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 302
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    invoke-interface {v0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->send([B)V

    goto :goto_49

    .line 301
    :cond_ca
    const-string v0, ""

    goto :goto_b5

    .line 303
    :cond_cd
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/16 v4, 0x9

    if-ne v0, v4, :cond_10b

    .line 304
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    if-eqz v0, :cond_102

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    :goto_e1
    invoke-interface {v4, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->send([B)V

    .line 305
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;

    invoke-direct {v5, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Timeout;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    const-wide/16 v6, 0x1f4

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    if-eqz v0, :cond_109

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v0, v0

    int-to-long v0, v0

    const-wide/16 v2, 0x2

    mul-long/2addr v0, v2

    :goto_fc
    add-long/2addr v0, v6

    invoke-interface {v4, v5, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->later(Ljava/lang/Runnable;J)V

    goto/16 :goto_17

    .line 304
    :cond_102
    const-string v0, "\r\n"

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ascii(Ljava/lang/String;)[B

    move-result-object v0

    goto :goto_e1

    :cond_109
    move-wide v0, v2

    .line 305
    goto :goto_fc

    .line 308
    :cond_10b
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cmd:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->send(Ljava/lang/String;)V

    goto/16 :goto_49
.end method

.method note(Ljava/lang/String;)V
    .registers 11

    .prologue
    const/4 v8, 0x0

    .line 65
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->t0:J

    sub-long/2addr v0, v2

    .line 66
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

    .line 67
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->log:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x78

    if-le v0, v1, :cond_37

    .line 68
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->log:Ljava/util/List;

    invoke-interface {v0, v8}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 70
    :cond_37
    return-void
.end method

.method notify(Ljava/lang/String;)V
    .registers 7

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 563
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 564
    aget-object v1, v0, v3

    .line 565
    const-string v2, "strength"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2b

    array-length v2, v0

    if-le v2, v4, :cond_2b

    .line 567
    const/4 v1, 0x1

    :try_start_16
    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 568
    if-ltz v0, :cond_2a

    .line 569
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 570
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v2, 0x1

    invoke-interface {v1, p0, v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onStrength(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;IZ)V
    :try_end_2a
    .catch Ljava/lang/NumberFormatException; {:try_start_16 .. :try_end_2a} :catch_9e

    .line 594
    :cond_2a
    :goto_2a
    return-void

    .line 574
    :cond_2b
    const-string v0, "stop"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 575
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->setStopped()V

    .line 576
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v1, 0x6

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 577
    :cond_3d
    const-string v0, "noload"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 578
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 579
    :cond_4b
    const-string v0, "low"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5f

    .line 580
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 581
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->setStopped()V

    .line 582
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v1, 0x2

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 583
    :cond_5f
    const-string v0, "shutdown"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6f

    const-string v0, "disconnect"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 584
    :cond_6f
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 585
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->setStopped()V

    .line 586
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v1, 0x3

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 587
    :cond_7b
    const-string v0, "error"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8f

    .line 588
    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 589
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->setStopped()V

    .line 590
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v1, 0x4

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 591
    :cond_8f
    const-string v0, "insufficient"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 592
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const/4 v1, 0x5

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onNotice(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    goto :goto_2a

    .line 572
    :catch_9e
    move-exception v0

    goto :goto_2a
.end method

.method public onBytes([B)V
    .registers 9

    .prologue
    const/16 v6, 0xd

    const/4 v1, 0x0

    .line 410
    if-eqz p1, :cond_9

    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->closed:Z

    if-eqz v0, :cond_a

    .line 435
    :cond_9
    return-void

    .line 413
    :cond_a
    array-length v2, p1

    move v0, v1

    :goto_c
    if-ge v0, v2, :cond_9

    aget-byte v3, p1, v0

    .line 414
    and-int/lit16 v3, v3, 0xff

    int-to-char v3, v3

    .line 415
    const/16 v4, 0xa

    if-ne v3, v4, :cond_2e

    iget-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    if-eqz v4, :cond_2e

    .line 416
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    .line 417
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 418
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 419
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->onLine(Ljava/lang/String;)V

    .line 413
    :cond_2b
    :goto_2b
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    .line 420
    :cond_2e
    if-ne v3, v6, :cond_3d

    .line 421
    iget-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    if-eqz v3, :cond_39

    .line 422
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 424
    :cond_39
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    goto :goto_2b

    .line 426
    :cond_3d
    iget-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    if-eqz v4, :cond_48

    .line 427
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 428
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cr:Z

    .line 430
    :cond_48
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    const/16 v5, 0x400

    if-ge v4, v5, :cond_2b

    .line 431
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->line:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2b
.end method

.method onLine(Ljava/lang/String;)V
    .registers 10

    .prologue
    const/16 v3, 0x5a

    const/4 v7, -0x1

    const/high16 v6, -0x80000000

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 438
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 439
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_12

    .line 560
    :cond_11
    :goto_11
    return-void

    .line 442
    :cond_12
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2190 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v3, :cond_5a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\u2026"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3a
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 443
    const-string v0, "NOTIFY "

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 444
    const/4 v0, 0x7

    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->notify(Ljava/lang/String;)V

    goto :goto_11

    :cond_5a
    move-object v0, v1

    .line 442
    goto :goto_3a

    .line 447
    :cond_5c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-eqz v0, :cond_11

    .line 450
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    packed-switch v0, :pswitch_data_1b4

    goto :goto_11

    .line 452
    :pswitch_68
    const-string v0, "v."

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_78

    const-string v0, "ver"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 453
    :cond_78
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->versionOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->version:Ljava/lang/String;

    .line 454
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onInfo(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)V

    .line 455
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto :goto_11

    .line 459
    :pswitch_87
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->v2:Z

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryOf(Ljava/lang/String;Z)I

    move-result v0

    .line 460
    if-ltz v0, :cond_11

    .line 461
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->batteryMv:I

    .line 462
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onInfo(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)V

    .line 463
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 468
    :pswitch_9b
    const-string v0, "tick"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ab

    const-string v0, "md5"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 469
    :cond_ab
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->stat(Ljava/lang/String;)V

    .line 470
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 474
    :pswitch_b3
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 475
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 476
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->md5:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_101

    .line 477
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/4 v2, 0x5

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ">cat "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " -l="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 478
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    iput-object v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 479
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    iput-object v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 480
    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    iput v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 481
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v5, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 485
    :cond_fc
    :goto_fc
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 482
    :cond_101
    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    if-ne v0, v7, :cond_fc

    .line 483
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    goto :goto_fc

    .line 489
    :pswitch_10c
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->status(Ljava/lang/String;)I

    move-result v0

    .line 490
    const/4 v1, 0x3

    if-ne v0, v1, :cond_124

    .line 491
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    if-ne v0, v7, :cond_11f

    .line 492
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->filesDone:I

    .line 494
    :cond_11f
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 495
    :cond_124
    if-gez v0, :cond_11

    if-eq v0, v6, :cond_11

    .line 496
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 497
    iget-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    if-eqz v1, :cond_13a

    iget-boolean v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->retried:Z

    if-nez v1, :cond_13a

    .line 500
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->retrySwap(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 506
    :goto_135
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 502
    :cond_13a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->dropStart()V

    .line 503
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->endSwap()V

    .line 504
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const-string v1, "cat"

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onFailed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Ljava/lang/String;)V

    goto :goto_135

    .line 511
    :pswitch_148
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->status(Ljava/lang/String;)I

    move-result v0

    .line 512
    if-eq v0, v6, :cond_11

    .line 513
    if-ltz v0, :cond_17a

    .line 514
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    .line 515
    iput-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    .line 516
    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 517
    iput v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->tickS:I

    .line 518
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    if-eqz v1, :cond_16f

    .line 519
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 520
    if-nez v0, :cond_167

    .line 521
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onRunning(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 527
    :cond_167
    :goto_167
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->startKeepAlive()V

    .line 533
    :goto_16a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 524
    :cond_16f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onRunning(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 525
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onStrength(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;IZ)V

    goto :goto_167

    .line 529
    :cond_17a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->dropStart()V

    .line 530
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->endSwap()V

    .line 531
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    const-string v1, "ssta"

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onFailed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Ljava/lang/String;)V

    goto :goto_16a

    .line 538
    :pswitch_188
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strengthOf(Ljava/lang/String;)I

    move-result v0

    .line 539
    if-ltz v0, :cond_11

    .line 540
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 541
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v1, p0, v0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onStrength(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;IZ)V

    .line 542
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 547
    :pswitch_19a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    if-nez v0, :cond_11

    .line 548
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 552
    :pswitch_1a5
    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->status(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v6, :cond_11

    .line 553
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->setStopped()V

    .line 554
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_11

    .line 450
    nop

    :pswitch_data_1b4
    .packed-switch 0x1
        :pswitch_68
        :pswitch_87
        :pswitch_9b
        :pswitch_b3
        :pswitch_10c
        :pswitch_148
        :pswitch_188
        :pswitch_1a5
        :pswitch_19a
    .end packed-switch
.end method

.method public play(Ljava/lang/String;I)V
    .registers 10

    .prologue
    const/4 v6, 0x7

    const/4 v5, 0x1

    .line 209
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    move v1, p2

    :goto_c
    if-ltz v2, :cond_2d

    .line 210
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v0, v6, :cond_66

    .line 211
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 212
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 209
    :goto_29
    add-int/lit8 v2, v2, -0x1

    move v1, v0

    goto :goto_c

    .line 215
    :cond_2d
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 216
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

    .line 217
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 218
    iput-boolean v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    .line 219
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 220
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const-string v2, ">str"

    invoke-direct {v0, v6, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 221
    const/16 v2, 0x3c

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 222
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 223
    return-void

    :cond_66
    move v0, v1

    goto :goto_29
.end method

.method retrySwap(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V
    .registers 9

    .prologue
    const/4 v6, 0x0

    .line 367
    const/4 v1, 0x0

    .line 368
    iget v2, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 369
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v3, v0

    :goto_d
    if-ltz v3, :cond_2e

    .line 370
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 371
    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v5, 0x5

    if-ne v4, v5, :cond_23

    iget-boolean v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->swap:Z

    if-eqz v4, :cond_23

    if-nez v1, :cond_23

    move-object v1, v0

    .line 374
    :cond_23
    iget v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v5, 0x7

    if-ne v4, v5, :cond_5a

    .line 375
    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 369
    :goto_2a
    add-int/lit8 v3, v3, -0x1

    move v2, v0

    goto :goto_d

    .line 378
    :cond_2e
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->dropStart()V

    .line 379
    if-eqz v1, :cond_58

    .line 382
    :goto_33
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v4, 0x8

    const-string v5, ">osto"

    invoke-direct {v3, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-interface {v0, v6, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 383
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v4, 0x9

    const-string v5, ""

    invoke-direct {v3, v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-interface {v0, v6, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 384
    iget-object v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    const/4 v3, 0x1

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->addSwap(Ljava/lang/String;[BIZ)V

    .line 385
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
    .line 315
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

    .line 316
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

    .line 317
    return-void
.end method

.method setStopped()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 597
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    .line 598
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v0, :cond_16

    .line 599
    iput-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    .line 600
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    if-nez v0, :cond_16

    .line 601
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onRunning(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Z)V

    .line 604
    :cond_16
    return-void
.end method

.method public start(Ljava/lang/String;[B)V
    .registers 7

    .prologue
    .line 144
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

    .line 145
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 146
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 147
    invoke-static {p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->md5([B)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->md5:Ljava/lang/String;

    .line 148
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 149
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

    .line 150
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 151
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 152
    return-void
.end method

.method startKeepAlive()V
    .registers 5

    .prologue
    .line 626
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->io:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;

    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$KeepAlive;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->keepAliveToken:I

    invoke-direct {v1, p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$KeepAlive;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;I)V

    const-wide/16 v2, 0x4e20

    invoke-interface {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Io;->later(Ljava/lang/Runnable;J)V

    .line 627
    return-void
.end method

.method stat(Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 607
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    move v0, v1

    :goto_9
    if-ge v0, v3, :cond_4e

    aget-object v4, v2, v0

    .line 608
    const-string v5, "="

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 609
    array-length v5, v4

    const/4 v6, 0x2

    if-ge v5, v6, :cond_1a

    .line 607
    :cond_17
    :goto_17
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 612
    :cond_1a
    aget-object v5, v4, v1

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 614
    :try_start_20
    const-string v6, "tick"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_38

    .line 615
    const/4 v5, 0x1

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->tickS:I

    goto :goto_17

    .line 619
    :catch_36
    move-exception v4

    goto :goto_17

    .line 616
    :cond_38
    const-string v6, "str"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17

    .line 617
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

    .line 622
    :cond_4e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    invoke-interface {v0, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onInfo(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;)V

    .line 623
    return-void
.end method

.method public stop()V
    .registers 4

    .prologue
    .line 240
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_9
    if-ltz v1, :cond_2a

    .line 241
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    .line 242
    const/4 v2, 0x7

    if-eq v0, v2, :cond_21

    const/4 v2, 0x6

    if-eq v0, v2, :cond_21

    const/4 v2, 0x4

    if-eq v0, v2, :cond_21

    const/4 v2, 0x5

    if-ne v0, v2, :cond_26

    .line 243
    :cond_21
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 240
    :cond_26
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_9

    .line 246
    :cond_2a
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 247
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const/16 v1, 0x8

    const-string v2, ">osto"

    invoke-direct {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 248
    return-void
.end method

.method public strength(I)V
    .registers 7

    .prologue
    const/4 v4, 0x7

    .line 227
    const/4 v0, 0x1

    const/16 v1, 0x3c

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 228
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

    .line 229
    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v3, v4, :cond_12

    .line 230
    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 237
    :goto_24
    return-void

    .line 234
    :cond_25
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    const-string v2, ">str"

    invoke-direct {v0, v4, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;-><init>(ILjava/lang/String;)V

    .line 235
    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 236
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    goto :goto_24
.end method

.method public swap(Ljava/lang/String;[B)V
    .registers 10

    .prologue
    const/4 v6, 0x7

    const/4 v5, 0x1

    .line 160
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 161
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    :goto_d
    if-ltz v2, :cond_39

    .line 162
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 163
    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v3, v6, :cond_1d

    .line 164
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 166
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

    .line 167
    :cond_30
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 161
    :cond_35
    add-int/lit8 v0, v2, -0x1

    move v2, v0

    goto :goto_d

    .line 170
    :cond_39
    iput-boolean v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->swapping:Z

    .line 171
    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->addSwap(Ljava/lang/String;[BIZ)V

    .line 172
    return-void
.end method

.method timedOut(I)V
    .registers 8

    .prologue
    const/4 v5, 0x5

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 331
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    if-ne p1, v0, :cond_b

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    if-nez v0, :cond_c

    .line 364
    :cond_b
    :goto_b
    return-void

    .line 334
    :cond_c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 335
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

    .line 336
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/16 v2, 0x9

    if-ne v1, v2, :cond_30

    .line 337
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto :goto_b

    .line 340
    :cond_30
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v2, 0x7

    if-ne v1, v2, :cond_40

    .line 341
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    .line 342
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-interface {v1, p0, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onStrength(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;IZ)V

    .line 344
    :cond_40
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v1, v4, :cond_5f

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->unstuck:Z

    if-nez v1, :cond_5f

    .line 345
    iput-boolean v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->unstuck:Z

    .line 346
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->cur:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    .line 347
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->token:I

    .line 348
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 349
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->unstick()V

    .line 350
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->hello()V

    goto :goto_b

    .line 353
    :cond_5f
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-ne v1, v5, :cond_74

    .line 355
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    array-length v2, v2

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->fill(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 356
    const-string v1, "\u26a0 \u043a\u0430\u0447\u0432\u0430\u043d\u0435\u0442\u043e \u043d\u0435 \u0437\u0430\u0432\u044a\u0440\u0448\u0438 \u2014 \u0434\u043e\u0432\u044a\u0440\u0448\u0432\u0430\u043c \u0433\u043e \u0441 \u043f\u0440\u0430\u0437\u043d\u0438 \u0440\u0435\u0434\u043e\u0432\u0435"

    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 358
    :cond_74
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v2, 0x6

    if-eq v1, v2, :cond_82

    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    if-eq v1, v5, :cond_82

    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_88

    .line 359
    :cond_82
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->dropStart()V

    .line 360
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->endSwap()V

    .line 362
    :cond_88
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->ev:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cmd:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v3

    invoke-interface {v1, p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Events;->onFailed(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;Ljava/lang/String;)V

    .line 363
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->done()V

    goto/16 :goto_b
.end method

.method unstick()V
    .registers 4

    .prologue
    .line 121
    const-string v0, "\u26a0 \u043f\u0430\u0434\u044a\u0442 \u043d\u0435 \u043e\u0442\u0433\u043e\u0432\u0430\u0440\u044f \u2014 \u043c\u043e\u0436\u0435 \u0434\u0430 \u0435 \u043e\u0441\u0442\u0430\u043d\u0430\u043b \u0432 \u043a\u0430\u0447\u0432\u0430\u043d\u0435; \u0434\u043e\u0432\u044a\u0440\u0448\u0432\u0430\u043c \u0433\u043e"

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->note(Ljava/lang/String;)V

    .line 122
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->queue:Ljava/util/List;

    const/4 v1, 0x0

    const/16 v2, 0x32c8

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->fill(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 123
    return-void
.end method

.method public upload(Ljava/lang/String;[B)V
    .registers 7

    .prologue
    .line 196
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

    .line 197
    iput-object p1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->file:Ljava/lang/String;

    .line 198
    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->content:[B

    .line 199
    invoke-static {p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->md5([B)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->md5:Ljava/lang/String;

    .line 200
    const/4 v1, -0x1

    iput v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->value:I

    .line 201
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->add(Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;)V

    .line 202
    return-void
.end method
