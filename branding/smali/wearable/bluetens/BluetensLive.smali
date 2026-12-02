.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive;
.super Ljava/lang/Object;
.source "BluetensLive.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;
    }
.end annotation


# static fields
.field static final HOLD_HIGH_MS:I = 0x28

.field static final HOLD_STRONG_MS:I = 0x50

.field public static final KINDS:[Ljava/lang/String;

.field public static final K_BASS:I = 0x0

.field public static final K_HIGH:I = 0x2

.field public static final K_MELODY:I = 0x3

.field public static final K_MID:I = 0x1

.field public static final QUIET:I = 0x28

.field public static final STEP_MS:I = 0x14

.field public static final STRONG:I = 0x3c


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 22
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "XKB"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "XKM"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "XKH"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "XKL"

    aput-object v2, v0, v1

    sput-object v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive;->KINDS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static drive(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;
    .registers 13

    .prologue
    .line 60
    const/4 v0, 0x1

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    add-int/lit8 v1, v1, 0x14

    add-int/lit8 v1, v1, -0x1

    div-int/lit8 v1, v1, 0x14

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 61
    new-array v6, v5, [I

    .line 62
    new-array v7, v5, [I

    .line 63
    const/4 v0, 0x0

    :goto_12
    if-ge v0, v5, :cond_1a

    .line 64
    const/4 v1, -0x1

    aput v1, v7, v0

    .line 63
    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    .line 67
    :cond_1a
    const/4 v0, 0x0

    move v4, v0

    :goto_1c
    const/4 v0, 0x2

    if-ge v4, v0, :cond_bc

    .line 68
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_25
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b7

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 69
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v2, 0x4

    if-eq v1, v2, :cond_25

    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_84

    const/4 v1, 0x1

    move v2, v1

    :goto_3d
    if-nez v4, :cond_87

    const/4 v1, 0x1

    :goto_40
    if-ne v2, v1, :cond_25

    .line 72
    iget v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    sub-int/2addr v1, v2

    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    invoke-static {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->lead(I)I

    move-result v2

    add-int/2addr v1, v2

    .line 73
    div-int/lit8 v9, v1, 0x14

    .line 74
    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 76
    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    if-nez v2, :cond_89

    .line 77
    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 78
    const/4 v1, 0x0

    .line 79
    const/16 v0, 0x50

    .line 96
    :goto_6b
    const/4 v3, 0x0

    invoke-static {v3, v9}, Ljava/lang/Math;->max(II)I

    move-result v3

    :goto_70
    div-int/lit8 v10, v0, 0x14

    add-int/2addr v10, v9

    invoke-static {v5, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    if-ge v3, v10, :cond_25

    .line 97
    aget v10, v6, v3

    if-le v2, v10, :cond_81

    .line 98
    aput v2, v6, v3

    .line 99
    aput v1, v7, v3

    .line 96
    :cond_81
    add-int/lit8 v3, v3, 0x1

    goto :goto_70

    .line 69
    :cond_84
    const/4 v1, 0x0

    move v2, v1

    goto :goto_3d

    :cond_87
    const/4 v1, 0x0

    goto :goto_40

    .line 80
    :cond_89
    iget v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_99

    .line 81
    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 82
    const/4 v1, 0x1

    .line 83
    const/16 v0, 0x50

    goto :goto_6b

    .line 84
    :cond_99
    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_a9

    .line 85
    const/high16 v0, 0x428c0000    # 70.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 86
    const/4 v1, 0x2

    .line 87
    const/16 v0, 0x28

    goto :goto_6b

    .line 89
    :cond_a9
    const/4 v0, 0x1

    if-ne p1, v0, :cond_25

    .line 92
    const/high16 v0, 0x420c0000    # 35.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 93
    const/4 v1, 0x3

    .line 94
    const/16 v0, 0x64

    goto :goto_6b

    .line 67
    :cond_b7
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto/16 :goto_1c

    .line 105
    :cond_bc
    const/16 v2, 0x32

    .line 106
    const/16 v3, 0x14

    .line 107
    const/4 v0, 0x0

    .line 108
    const/4 v1, 0x0

    :goto_c2
    if-ge v1, v5, :cond_e2

    .line 109
    if-lt v1, v2, :cond_d0

    sub-int v4, v1, v2

    aget v4, v6, v4

    const/16 v8, 0x3c

    if-lt v4, v8, :cond_d0

    .line 110
    add-int/lit8 v0, v0, -0x1

    .line 112
    :cond_d0
    aget v4, v6, v1

    const/16 v8, 0x3c

    if-lt v4, v8, :cond_dc

    .line 113
    if-lt v0, v3, :cond_df

    .line 114
    const/16 v4, 0x28

    aput v4, v6, v1

    .line 108
    :cond_dc
    :goto_dc
    add-int/lit8 v1, v1, 0x1

    goto :goto_c2

    .line 116
    :cond_df
    add-int/lit8 v0, v0, 0x1

    goto :goto_dc

    .line 120
    :cond_e2
    new-instance v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;

    invoke-direct {v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;-><init>()V

    .line 121
    iput v5, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;->n:I

    .line 122
    new-array v0, v5, [B

    iput-object v0, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;->level:[B

    .line 123
    new-array v0, v5, [B

    iput-object v0, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;->kind:[B

    .line 124
    const/4 v0, 0x0

    .line 125
    const/4 v1, 0x0

    move v2, v1

    :goto_f4
    if-ge v2, v5, :cond_114

    .line 126
    iget-object v1, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;->level:[B

    aget v4, v6, v2

    int-to-byte v4, v4

    aput-byte v4, v1, v2

    .line 127
    aget v1, v7, v2

    if-ltz v1, :cond_103

    .line 128
    aget v0, v7, v2

    .line 130
    :cond_103
    iget-object v4, v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;->kind:[B

    aget v1, v7, v2

    if-ltz v1, :cond_112

    aget v1, v7, v2

    :goto_10b
    int-to-byte v1, v1

    aput-byte v1, v4, v2

    .line 125
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_f4

    :cond_112
    move v1, v0

    .line 130
    goto :goto_10b

    .line 132
    :cond_114
    return-object v3
.end method

.method public static level(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;I)I
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 136
    if-eqz p0, :cond_5

    if-gez p1, :cond_6

    .line 140
    :cond_5
    :goto_5
    return v0

    .line 139
    :cond_6
    div-int/lit8 v1, p1, 0x14

    .line 140
    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;->n:I

    if-ge v1, v2, :cond_5

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;->level:[B

    aget-byte v0, v0, v1

    goto :goto_5
.end method

.method public static nextHit(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;II)[I
    .registers 13

    .prologue
    const/16 v9, 0x3c

    const/4 v8, 0x1

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v6, 0x2

    .line 148
    if-nez p0, :cond_9

    .line 166
    :cond_8
    :goto_8
    return-object v2

    .line 151
    :cond_9
    div-int/lit8 v0, p1, 0x14

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 152
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;->n:I

    if-ge v1, v0, :cond_19

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;->level:[B

    aget-byte v0, v0, v1

    if-ge v0, v9, :cond_8

    .line 155
    :cond_19
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;->n:I

    div-int/lit8 v3, p2, 0x14

    add-int/2addr v3, v1

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 156
    const/4 v0, -0x1

    .line 158
    add-int/lit8 v1, v1, 0x1

    :goto_25
    if-ge v1, v3, :cond_55

    .line 159
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;->level:[B

    aget-byte v4, v4, v1

    if-lt v4, v9, :cond_41

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;->kind:[B

    aget-byte v4, v4, v1

    if-eq v4, v6, :cond_41

    .line 160
    new-array v0, v6, [I

    mul-int/lit8 v2, v1, 0x14

    aput v2, v0, v7

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;->kind:[B

    aget-byte v1, v2, v1

    aput v1, v0, v8

    move-object v2, v0

    goto :goto_8

    .line 162
    :cond_41
    if-gez v0, :cond_52

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;->level:[B

    aget-byte v4, v4, v1

    const/16 v5, 0x28

    if-lt v4, v5, :cond_52

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLive$Drive;->kind:[B

    aget-byte v4, v4, v1

    if-ne v4, v6, :cond_52

    move v0, v1

    .line 158
    :cond_52
    add-int/lit8 v1, v1, 0x1

    goto :goto_25

    .line 166
    :cond_55
    if-ltz v0, :cond_62

    new-array v1, v6, [I

    mul-int/lit8 v0, v0, 0x14

    aput v0, v1, v7

    aput v6, v1, v8

    move-object v0, v1

    :goto_60
    move-object v2, v0

    goto :goto_8

    :cond_62
    move-object v0, v2

    goto :goto_60
.end method

.method public static program(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;
    .registers 13

    .prologue
    const/16 v4, 0x2710

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 33
    new-instance v11, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    invoke-direct {v11}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;-><init>()V

    .line 34
    const/16 v0, 0xe10

    invoke-virtual {v11, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 35
    packed-switch p0, :pswitch_data_3e

    .line 46
    const/16 v6, 0x8

    const/16 v7, 0x7c

    const/16 v8, 0xb4

    move-object v5, v0

    move v9, v4

    move v10, v1

    invoke-static/range {v5 .. v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 49
    :goto_1e
    return-object v11

    .line 37
    :pswitch_1f
    const/16 v3, 0xfa

    const/16 v4, 0x1f4

    const/16 v5, 0x32

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    goto :goto_1e

    .line 40
    :pswitch_29
    const/16 v3, 0xc8

    const/16 v4, 0x3e8

    const/16 v5, 0x64

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    goto :goto_1e

    .line 43
    :pswitch_33
    const/16 v1, 0x19

    const/16 v2, 0x23

    const/16 v3, 0x96

    const/4 v5, 0x5

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    goto :goto_1e

    .line 35
    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_1f
        :pswitch_29
        :pswitch_33
    .end packed-switch
.end method

.method public static strength(II)I
    .registers 6

    .prologue
    const/4 v0, 0x1

    .line 171
    if-lez p0, :cond_5

    if-gt p1, v0, :cond_6

    .line 174
    :cond_5
    :goto_5
    return v0

    :cond_6
    const/16 v1, 0x3c

    mul-int v2, p1, p0

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_5
.end method
