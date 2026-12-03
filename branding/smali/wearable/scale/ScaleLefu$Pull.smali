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
    .line 601
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 592
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    .line 593
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->user:I

    .line 594
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->buf:Ljava/io/ByteArrayOutputStream;

    .line 595
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->seqs:Ljava/util/Set;

    .line 596
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->users:Ljava/util/List;

    .line 597
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    .line 602
    const-wide/16 v0, 0x3e8

    div-long v0, p1, v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->nowS:J

    .line 603
    div-int/lit16 v0, p3, 0x3e8

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->offsetS:J

    .line 604
    iput-wide p4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->liveKg:D

    .line 605
    return-void
.end method

.method static record([BI)Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;
    .registers 11

    .prologue
    const/4 v8, 0x5

    const/4 v1, 0x0

    .line 711
    new-instance v2, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;-><init>()V

    .line 712
    invoke-static {p0, p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->u32([BI)J

    move-result-wide v4

    iput-wide v4, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->time:J

    .line 713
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

    .line 714
    add-int/lit8 v0, p1, 0x6

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    .line 715
    const/16 v3, 0xff

    if-ne v0, v3, :cond_2d

    move v0, v1

    :cond_2d
    iput v0, v2, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;->bpm:I

    .line 716
    add-int/lit8 v0, p1, 0x7

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    if-eqz v0, :cond_39

    move-object v0, v2

    .line 725
    :goto_38
    return-object v0

    .line 719
    :cond_39
    new-array v0, v8, [I

    fill-array-data v0, :array_6c

    .line 721
    :goto_3e
    if-ge v1, v8, :cond_69

    .line 722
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

    .line 723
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

    .line 721
    add-int/lit8 v1, v1, 0x1

    goto :goto_3e

    :cond_69
    move-object v0, v2

    .line 725
    goto :goto_38

    .line 719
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

    .line 617
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 618
    if-eqz p1, :cond_13

    array-length v2, p1

    if-lt v2, v6, :cond_13

    iget v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    if-ne v2, v8, :cond_14

    .line 675
    :cond_13
    :goto_13
    return v1

    .line 621
    :cond_14
    aget-byte v2, p1, v1

    and-int/lit16 v3, v2, 0xff

    .line 622
    if-nez v3, :cond_37

    .line 623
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

    .line 626
    :cond_2e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->buf:Ljava/io/ByteArrayOutputStream;

    array-length v2, p1

    add-int/lit8 v2, v2, -0x2

    invoke-virtual {v0, p1, v6, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_13

    .line 629
    :cond_37
    array-length v2, p1

    if-lt v2, v7, :cond_13

    .line 632
    aget-byte v2, p1, v6

    and-int/lit16 v4, v2, 0xff

    array-length v2, p1

    if-le v2, v7, :cond_82

    aget-byte v2, p1, v7

    and-int/lit16 v2, v2, 0xff

    .line 633
    :goto_45
    const/4 v5, 0x5

    if-ne v3, v5, :cond_96

    const/4 v5, 0x5

    if-ne v4, v5, :cond_96

    iget v5, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    if-nez v5, :cond_96

    .line 634
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 635
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 636
    array-length v0, v2

    if-lez v0, :cond_84

    aget-byte v0, v2, v1

    and-int/lit16 v0, v0, 0xff

    .line 637
    :goto_61
    if-ge v1, v0, :cond_86

    add-int/lit8 v3, v1, 0x1

    mul-int/lit8 v3, v3, 0x40

    add-int/lit8 v3, v3, 0x1

    array-length v4, v2

    if-gt v3, v4, :cond_86

    .line 638
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->users:Ljava/util/List;

    mul-int/lit8 v4, v1, 0x40

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v5, v1, 0x1

    mul-int/lit8 v5, v5, 0x40

    add-int/lit8 v5, v5, 0x1

    invoke-static {v2, v4, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 637
    add-int/lit8 v1, v1, 0x1

    goto :goto_61

    :cond_82
    move v2, v1

    .line 632
    goto :goto_45

    :cond_84
    move v0, v1

    .line 636
    goto :goto_61

    .line 640
    :cond_86
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    new-array v1, v8, [B

    fill-array-data v1, :array_12a

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 641
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->next()I

    move-result v1

    goto/16 :goto_13

    .line 643
    :cond_96
    if-ne v3, v6, :cond_cc

    const/4 v5, 0x7

    if-ne v4, v5, :cond_cc

    iget v5, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    if-ne v5, v0, :cond_cc

    .line 644
    if-eqz v2, :cond_a7

    .line 645
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->next()I

    move-result v1

    goto/16 :goto_13

    .line 647
    :cond_a7
    iput v6, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    .line 648
    const/16 v2, 0x42

    new-array v2, v2, [B

    .line 649
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->users:Ljava/util/List;

    iget v4, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->user:I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    const/16 v4, 0x40

    invoke-static {v3, v1, v2, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 650
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 651
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    new-array v2, v7, [B

    fill-array-data v2, :array_130

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v1, v0

    .line 652
    goto/16 :goto_13

    .line 654
    :cond_cc
    if-ne v3, v6, :cond_f7

    const/16 v5, 0x8

    if-ne v4, v5, :cond_f7

    iget v5, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    if-ne v5, v6, :cond_f7

    .line 655
    if-eqz v2, :cond_de

    .line 656
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->next()I

    move-result v1

    goto/16 :goto_13

    .line 658
    :cond_de
    iput v7, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    .line 659
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 660
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->seqs:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 661
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    new-array v2, v7, [B

    fill-array-data v2, :array_136

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v1, v0

    .line 662
    goto/16 :goto_13

    .line 664
    :cond_f7
    if-ne v3, v6, :cond_13

    const/16 v0, 0xa

    if-ne v4, v0, :cond_13

    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    if-ne v0, v7, :cond_13

    .line 665
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 666
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 667
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->seqs:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->clear()V

    .line 668
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->batch([B)V

    .line 669
    array-length v0, v0

    if-lez v0, :cond_119

    if-eqz v2, :cond_13

    .line 672
    :cond_119
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    new-array v1, v8, [B

    fill-array-data v1, :array_13c

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 673
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->next()I

    move-result v1

    goto/16 :goto_13

    .line 640
    nop

    :array_12a
    .array-data 1
        0x5t
        0x2t
        0x5t
        0x1t
    .end array-data

    .line 651
    :array_130
    .array-data 1
        0x2t
        0x1t
        0x8t
    .end array-data

    .line 661
    :array_136
    .array-data 1
        0x2t
        0x1t
        0x9t
    .end array-data

    .line 672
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

    .line 690
    array-length v1, p1

    add-int/lit8 v1, v1, -0x40

    .line 691
    if-gtz v1, :cond_8

    .line 704
    :cond_7
    return-void

    .line 694
    :cond_8
    rem-int/lit8 v2, v1, 0x30

    if-nez v2, :cond_56

    .line 695
    :cond_c
    :goto_c
    const/16 v1, 0x40

    :goto_e
    add-int/lit8 v2, v1, 0x30

    array-length v3, p1

    if-gt v2, v3, :cond_7

    .line 696
    invoke-static {p1, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->record([BI)Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;

    move-result-object v2

    .line 697
    iget v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->records:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->records:I

    .line 698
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

    .line 699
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

    .line 701
    :cond_52
    iput-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->best:Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Record;

    .line 695
    :cond_54
    add-int/2addr v1, v0

    goto :goto_e

    .line 694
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

    .line 707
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

    .line 679
    iget v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->user:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->user:I

    .line 680
    iget v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->user:I

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->users:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1f

    .line 681
    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    .line 682
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    const/4 v2, 0x5

    new-array v2, v2, [B

    fill-array-data v2, :array_24

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 686
    :goto_1e
    return v0

    .line 685
    :cond_1f
    const/4 v0, 0x4

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    .line 686
    const/4 v0, 0x2

    goto :goto_1e

    .line 682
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
    .line 608
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 609
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->phase:I

    .line 610
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 611
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    const/4 v1, 0x4

    new-array v1, v1, [B

    fill-array-data v1, :array_1c

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 612
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Pull;->out:Ljava/util/List;

    return-object v0

    .line 611
    nop

    :array_1c
    .array-data 1
        0x5t
        0x2t
        0x5t
        0x0t
    .end array-data
.end method
