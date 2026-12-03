.class public final Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;
.super Ljava/lang/Object;
.source "ScaleLefu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Pull"
.end annotation


# static fields
.field public static final DONE:I = 0x2

.field static final END:I = 0x4

.field public static final FRESH_S:J = 0x384L

.field static final HIST:I = 0x3

.field static final ID:I = 0x2

.field static final LIST:I = 0x0

.field public static final SEND:I = 0x1

.field static final START:I = 0x1

.field public static final WAIT:I


# instance fields
.field public best:Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;

.field final buf:Ljava/io/ByteArrayOutputStream;

.field final liveKg:D

.field final nowS:J

.field final offsetS:J

.field public final out:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<[B>;"
        }
    .end annotation
.end field

.field phase:I

.field public records:I

.field final seqs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field user:I

.field public final users:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<[B>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(JID)V
    .registers 8

    .prologue
    .line 616
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 607
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    .line 608
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->user:I

    .line 609
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->buf:Ljava/io/ByteArrayOutputStream;

    .line 610
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->seqs:Ljava/util/Set;

    .line 611
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->users:Ljava/util/List;

    .line 612
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    .line 617
    const-wide/16 v0, 0x3e8

    div-long v0, p1, v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->nowS:J

    .line 618
    div-int/lit16 v0, p3, 0x3e8

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->offsetS:J

    .line 619
    iput-wide p4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->liveKg:D

    .line 620
    return-void
.end method

.method static record([BI)Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;
    .registers 11

    .prologue
    const/4 v8, 0x5

    const/4 v1, 0x0

    .line 726
    new-instance v2, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;-><init>()V

    .line 727
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->u32([BI)J

    move-result-wide v4

    iput-wide v4, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->time:J

    .line 728
    add-int/lit8 v0, p1, 0x4

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v3, p1, 0x5

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v0, v3

    int-to-double v4, v0

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    div-double/2addr v4, v6

    iput-wide v4, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->kg:D

    .line 729
    add-int/lit8 v0, p1, 0x6

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    .line 730
    const/16 v3, 0xff

    if-ne v0, v3, :cond_2d

    move v0, v1

    :cond_2d
    iput v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->bpm:I

    .line 731
    add-int/lit8 v0, p1, 0x7

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    if-eqz v0, :cond_39

    move-object v0, v2

    .line 740
    :goto_38
    return-object v0

    .line 734
    :cond_39
    new-array v0, v8, [I

    fill-array-data v0, :array_6c

    .line 736
    :goto_3e
    if-ge v1, v8, :cond_69

    .line 737
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->z20:[I

    aget v4, v0, v1

    add-int/lit8 v5, p1, 0x8

    mul-int/lit8 v6, v1, 0x8

    add-int/2addr v5, v6

    invoke-static {p0, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->u32([BI)J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->decode(J)I

    move-result v5

    aput v5, v3, v4

    .line 738
    iget-object v3, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->z100:[I

    aget v4, v0, v1

    add-int/lit8 v5, p1, 0xc

    mul-int/lit8 v6, v1, 0x8

    add-int/2addr v5, v6

    invoke-static {p0, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->u32([BI)J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->decode(J)I

    move-result v5

    aput v5, v3, v4

    .line 736
    add-int/lit8 v1, v1, 0x1

    goto :goto_3e

    :cond_69
    move-object v0, v2

    .line 740
    goto :goto_38

    .line 734
    nop

    :array_6c
    .array-data 4
        0x2
        0x1
        0x0
        0x4
        0x3
    .end array-data
.end method


# virtual methods
.method public add([B)I
    .registers 11

    .prologue
    const/4 v8, 0x4

    const/4 v0, 0x1

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v1, 0x0

    .line 632
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 633
    if-eqz p1, :cond_13

    array-length v2, p1

    if-lt v2, v6, :cond_13

    iget v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    if-ne v2, v8, :cond_14

    .line 690
    :cond_13
    :goto_13
    return v1

    .line 636
    :cond_14
    aget-byte v2, p1, v1

    and-int/lit16 v3, v2, 0xff

    .line 637
    if-nez v3, :cond_37

    .line 638
    iget v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    if-ne v2, v7, :cond_2e

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->seqs:Ljava/util/Set;

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 641
    :cond_2e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->buf:Ljava/io/ByteArrayOutputStream;

    array-length v2, p1

    add-int/lit8 v2, v2, -0x2

    invoke-virtual {v0, p1, v6, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_13

    .line 644
    :cond_37
    array-length v2, p1

    if-lt v2, v7, :cond_13

    .line 647
    aget-byte v2, p1, v6

    and-int/lit16 v4, v2, 0xff

    array-length v2, p1

    if-le v2, v7, :cond_82

    aget-byte v2, p1, v7

    and-int/lit16 v2, v2, 0xff

    .line 648
    :goto_45
    const/4 v5, 0x5

    if-ne v3, v5, :cond_96

    const/4 v5, 0x5

    if-ne v4, v5, :cond_96

    iget v5, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    if-nez v5, :cond_96

    .line 649
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 650
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 651
    array-length v0, v2

    if-lez v0, :cond_84

    aget-byte v0, v2, v1

    and-int/lit16 v0, v0, 0xff

    .line 652
    :goto_61
    if-ge v1, v0, :cond_86

    add-int/lit8 v3, v1, 0x1

    mul-int/lit8 v3, v3, 0x40

    add-int/lit8 v3, v3, 0x1

    array-length v4, v2

    if-gt v3, v4, :cond_86

    .line 653
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->users:Ljava/util/List;

    mul-int/lit8 v4, v1, 0x40

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v5, v1, 0x1

    mul-int/lit8 v5, v5, 0x40

    add-int/lit8 v5, v5, 0x1

    invoke-static {v2, v4, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 652
    add-int/lit8 v1, v1, 0x1

    goto :goto_61

    :cond_82
    move v2, v1

    .line 647
    goto :goto_45

    :cond_84
    move v0, v1

    .line 651
    goto :goto_61

    .line 655
    :cond_86
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    new-array v1, v8, [B

    fill-array-data v1, :array_12a

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 656
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->next()I

    move-result v1

    goto/16 :goto_13

    .line 658
    :cond_96
    if-ne v3, v6, :cond_cc

    const/4 v5, 0x7

    if-ne v4, v5, :cond_cc

    iget v5, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    if-ne v5, v0, :cond_cc

    .line 659
    if-eqz v2, :cond_a7

    .line 660
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->next()I

    move-result v1

    goto/16 :goto_13

    .line 662
    :cond_a7
    iput v6, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    .line 663
    const/16 v2, 0x42

    new-array v2, v2, [B

    .line 664
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->users:Ljava/util/List;

    iget v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->user:I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    const/16 v4, 0x40

    invoke-static {v3, v1, v2, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 665
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 666
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    new-array v2, v7, [B

    fill-array-data v2, :array_130

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v1, v0

    .line 667
    goto/16 :goto_13

    .line 669
    :cond_cc
    if-ne v3, v6, :cond_f7

    const/16 v5, 0x8

    if-ne v4, v5, :cond_f7

    iget v5, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    if-ne v5, v6, :cond_f7

    .line 670
    if-eqz v2, :cond_de

    .line 671
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->next()I

    move-result v1

    goto/16 :goto_13

    .line 673
    :cond_de
    iput v7, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    .line 674
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 675
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->seqs:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 676
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    new-array v2, v7, [B

    fill-array-data v2, :array_136

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v1, v0

    .line 677
    goto/16 :goto_13

    .line 679
    :cond_f7
    if-ne v3, v6, :cond_13

    const/16 v0, 0xa

    if-ne v4, v0, :cond_13

    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    if-ne v0, v7, :cond_13

    .line 680
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 681
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 682
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->seqs:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->clear()V

    .line 683
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->batch([B)V

    .line 684
    array-length v0, v0

    if-lez v0, :cond_119

    if-eqz v2, :cond_13

    .line 687
    :cond_119
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    new-array v1, v8, [B

    fill-array-data v1, :array_13c

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 688
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->next()I

    move-result v1

    goto/16 :goto_13

    .line 655
    nop

    :array_12a
    .array-data 1
        0x5t
        0x2t
        0x5t
        0x1t
    .end array-data

    .line 666
    :array_130
    .array-data 1
        0x2t
        0x1t
        0x8t
    .end array-data

    .line 676
    :array_136
    .array-data 1
        0x2t
        0x1t
        0x9t
    .end array-data

    .line 687
    :array_13c
    .array-data 1
        0x2t
        0x2t
        0xat
        0x0t
    .end array-data
.end method

.method batch([B)V
    .registers 10

    .prologue
    const/16 v0, 0x30

    .line 705
    array-length v1, p1

    add-int/lit8 v1, v1, -0x40

    .line 706
    if-gtz v1, :cond_8

    .line 719
    :cond_7
    return-void

    .line 709
    :cond_8
    rem-int/lit8 v2, v1, 0x30

    if-nez v2, :cond_56

    .line 710
    :cond_c
    :goto_c
    const/16 v1, 0x40

    :goto_e
    add-int/lit8 v2, v1, 0x30

    array-length v3, p1

    if-gt v2, v3, :cond_7

    .line 711
    invoke-static {p1, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->record([BI)Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;

    move-result-object v2

    .line 712
    iget v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->records:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->records:I

    .line 713
    if-eqz v2, :cond_54

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->complete()Z

    move-result v3

    if-eqz v3, :cond_54

    iget-wide v4, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->time:J

    invoke-virtual {p0, v4, v5}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->fresh(J)Z

    move-result v3

    if-eqz v3, :cond_54

    iget-wide v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->liveKg:D

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    cmpg-double v3, v4, v6

    if-lez v3, :cond_44

    iget-wide v4, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->kg:D

    iget-wide v6, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->liveKg:D

    sub-double/2addr v4, v6

    .line 714
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide/high16 v6, 0x3ff8000000000000L    # 1.5

    cmpg-double v3, v4, v6

    if-gtz v3, :cond_54

    :cond_44
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->best:Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;

    if-eqz v3, :cond_52

    iget-wide v4, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->time:J

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->best:Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;

    iget-wide v6, v3, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->time:J

    cmp-long v3, v4, v6

    if-lez v3, :cond_54

    .line 716
    :cond_52
    iput-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->best:Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;

    .line 710
    :cond_54
    add-int/2addr v1, v0

    goto :goto_e

    .line 709
    :cond_56
    rem-int/lit8 v1, v1, 0x32

    if-nez v1, :cond_c

    const/16 v0, 0x32

    goto :goto_c
.end method

.method fresh(J)Z
    .registers 10

    .prologue
    const-wide/16 v4, 0x384

    .line 722
    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->nowS:J

    sub-long v0, p1, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    cmp-long v0, v0, v4

    if-lez v0, :cond_1d

    iget-wide v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->nowS:J

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->offsetS:J

    add-long/2addr v0, v2

    sub-long v0, p1, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    cmp-long v0, v0, v4

    if-gtz v0, :cond_1f

    :cond_1d
    const/4 v0, 0x1

    :goto_1e
    return v0

    :cond_1f
    const/4 v0, 0x0

    goto :goto_1e
.end method

.method next()I
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 694
    iget v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->user:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->user:I

    .line 695
    iget v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->user:I

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->users:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1f

    .line 696
    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    .line 697
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    const/4 v2, 0x5

    new-array v2, v2, [B

    fill-array-data v2, :array_24

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 701
    :goto_1e
    return v0

    .line 700
    :cond_1f
    const/4 v0, 0x4

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    .line 701
    const/4 v0, 0x2

    goto :goto_1e

    .line 697
    :array_24
    .array-data 1
        0x2t
        0x3t
        0x7t
        0x40t
        0x0t
    .end array-data
.end method

.method public start()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<[B>;"
        }
    .end annotation

    .prologue
    .line 623
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 624
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    .line 625
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 626
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    const/4 v1, 0x4

    new-array v1, v1, [B

    fill-array-data v1, :array_1c

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 627
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    return-object v0

    .line 626
    nop

    :array_1c
    .array-data 1
        0x5t
        0x2t
        0x5t
        0x0t
    .end array-data
.end method
