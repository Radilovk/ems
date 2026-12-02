.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;
.super Ljava/lang/Object;
.source "BluetensGroove.java"


# static fields
.field public static final EARLY_MS:I = 0x28

.field public static final FULL:I = 0x0

.field public static final LEAD_MS:I = 0x104

.field public static final LIGHT:I = 0x1

.field static final PRESENT:F = 0.3f

.field public static final STEPS:I = 0x10


# instance fields
.field public barVariant:[B

.field public bars:I

.field public beatMs:F

.field public beats:[F

.field public count:I

.field public final hz:[I

.field public final kind:[I

.field public final level:[F

.field public final pulses:[I

.field public final pw:[I


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    const/16 v1, 0x10

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->kind:[I

    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->hz:[I

    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->pulses:[I

    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->pw:[I

    .line 45
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->level:[F

    .line 47
    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->barVariant:[B

    return-void
.end method

.method public static file(III)Ljava/lang/String;
    .registers 5

    .prologue
    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "X"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p0, :cond_24

    const-string v0, "A"

    :goto_f
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p1, :cond_27

    const-string v0, "F"

    :goto_17
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_24
    const-string v0, "B"

    goto :goto_f

    :cond_27
    const-string v0, "L"

    goto :goto_17
.end method

.method public static of(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;
    .registers 14

    .prologue
    const v11, 0x1d4c0

    const/4 v3, 0x0

    .line 51
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->beat:Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;

    .line 52
    if-eqz v2, :cond_16

    iget v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_16

    iget v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->bpm:F

    const/high16 v1, 0x42700000    # 60.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_18

    .line 53
    :cond_16
    const/4 v0, 0x0

    .line 85
    :goto_17
    return-object v0

    .line 55
    :cond_18
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;

    invoke-direct {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;-><init>()V

    .line 56
    iget-object v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    iput-object v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    .line 57
    iget v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    iput v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->count:I

    .line 58
    iget v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    add-int/lit8 v0, v0, -0x1

    new-array v4, v0, [F

    .line 59
    const/4 v0, 0x1

    :goto_2c
    iget v5, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->count:I

    if-ge v0, v5, :cond_42

    .line 60
    add-int/lit8 v5, v0, -0x1

    iget-object v6, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    aget v6, v6, v0

    iget-object v7, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;->beats:[F

    add-int/lit8 v8, v0, -0x1

    aget v7, v7, v8

    sub-float/2addr v6, v7

    aput v6, v4, v5

    .line 59
    add-int/lit8 v0, v0, 0x1

    goto :goto_2c

    .line 62
    :cond_42
    invoke-static {v4}, Ljava/util/Arrays;->sort([F)V

    .line 63
    array-length v0, v4

    div-int/lit8 v0, v0, 0x2

    aget v0, v4, v0

    iput v0, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beatMs:F

    .line 65
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 66
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->ms()I

    move-result v5

    move v2, v3

    .line 67
    :goto_56
    if-ge v2, v5, :cond_b3

    .line 68
    add-int v0, v2, v11

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;

    invoke-direct {v6, v3, v3, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;-><init>(III)V

    invoke-static {p0, v2, v0, p1, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->part(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;IIILcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    move-result-object v6

    .line 70
    iget-object v0, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_6d
    :goto_6d
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_af

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 71
    iget v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v9, 0x4

    if-eq v8, v9, :cond_6d

    iget v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    const/4 v9, 0x3

    if-eq v8, v9, :cond_6d

    .line 74
    new-instance v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    invoke-direct {v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;-><init>()V

    .line 75
    iget v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    add-int/2addr v9, v2

    iget v10, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->songStartMs:I

    sub-int/2addr v9, v10

    iget v10, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    invoke-static {v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->lead(I)I

    move-result v10

    add-int/2addr v9, v10

    iput v9, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    .line 76
    iget v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    iput v9, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    .line 77
    iget v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    iput v9, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    .line 78
    iget v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    iput v9, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    .line 79
    iget v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pw:I

    iput v9, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pw:I

    .line 80
    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    iput v0, v8, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    .line 81
    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6d

    .line 67
    :cond_af
    add-int v0, v2, v11

    move v2, v0

    goto :goto_56

    .line 84
    :cond_b3
    invoke-virtual {v1, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->fold(Ljava/util/List;)V

    move-object v0, v1

    .line 85
    goto/16 :goto_17
.end method


# virtual methods
.method public beatAfter(F)I
    .registers 5

    .prologue
    .line 293
    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->count:I

    if-ge v0, v1, :cond_17

    .line 294
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    aget v1, v1, v0

    const/high16 v2, 0x43820000    # 260.0f

    sub-float/2addr v1, v2

    const/high16 v2, 0x42200000    # 40.0f

    sub-float/2addr v1, v2

    cmpl-float v1, v1, p1

    if-ltz v1, :cond_14

    .line 298
    :goto_13
    return v0

    .line 293
    :cond_14
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 298
    :cond_17
    const/4 v0, -0x1

    goto :goto_13
.end method

.method public beatTime(F)F
    .registers 7

    .prologue
    .line 281
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_f

    .line 282
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beatMs:F

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    .line 288
    :goto_e
    return v0

    .line 284
    :cond_f
    float-to-int v0, p1

    .line 285
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->count:I

    add-int/lit8 v1, v1, -0x1

    if-lt v0, v1, :cond_2a

    .line 286
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->count:I

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->count:I

    add-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    sub-float v1, p1, v1

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beatMs:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    goto :goto_e

    .line 288
    :cond_2a
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    aget v1, v1, v0

    int-to-float v2, v0

    sub-float v2, p1, v2

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    add-int/lit8 v4, v0, 0x1

    aget v3, v3, v4

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    aget v0, v4, v0

    sub-float v0, v3, v0

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    goto :goto_e
.end method

.method public describe()Ljava/lang/String;
    .registers 11

    .prologue
    const/4 v9, 0x3

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 336
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move v3, v2

    .line 337
    :goto_9
    const/16 v0, 0x10

    if-ge v3, v0, :cond_3e

    .line 338
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->kind:[I

    aget v0, v0, v3

    if-gez v0, :cond_29

    const/16 v0, 0xb7

    :goto_15
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 339
    rem-int/lit8 v0, v3, 0x4

    if-ne v0, v9, :cond_25

    const/16 v0, 0xf

    if-ge v3, v0, :cond_25

    .line 340
    const/16 v0, 0x20

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 337
    :cond_25
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_9

    .line 338
    :cond_29
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->kind:[I

    aget v0, v0, v3

    if-nez v0, :cond_32

    const/16 v0, 0x411

    goto :goto_15

    :cond_32
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->kind:[I

    aget v0, v0, v3

    if-ne v0, v1, :cond_3b

    const/16 v0, 0x423

    goto :goto_15

    :cond_3b
    const/16 v0, 0x432

    goto :goto_15

    .line 344
    :cond_3e
    iget-object v6, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->barVariant:[B

    array-length v7, v6

    move v3, v2

    move v4, v2

    :goto_43
    if-ge v3, v7, :cond_51

    aget-byte v0, v6, v3

    .line 345
    if-ne v0, v1, :cond_4f

    move v0, v1

    :goto_4a
    add-int/2addr v4, v0

    .line 344
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_43

    :cond_4f
    move v0, v2

    .line 345
    goto :goto_4a

    .line 347
    :cond_51
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "%.1f BPM \u00b7 \u0442\u0430\u043a\u0442 %s \u00b7 \u0446\u0438\u043a\u044a\u043b %d \u0442\u0430\u043a\u0442\u0430 \u00b7 \u0442\u0438\u0445\u0438 %d/%d"

    const/4 v6, 0x5

    new-array v6, v6, [Ljava/lang/Object;

    const v7, 0x476a6000    # 60000.0f

    iget v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beatMs:F

    div-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    aput-object v7, v6, v2

    aput-object v5, v6, v1

    const/4 v1, 0x2

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->bars:I

    .line 348
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v6, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v6, v9

    const/4 v1, 0x4

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->barVariant:[B

    array-length v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v6, v1

    .line 347
    invoke-static {v0, v3, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method fold(Ljava/util/List;)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 119
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->count:I

    div-int/lit8 v3, v3, 0x4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 120
    const/16 v2, 0x10

    const/4 v3, 0x4

    filled-new-array {v2, v3}, [I

    move-result-object v2

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[F

    .line 121
    const/16 v3, 0x10

    const/4 v4, 0x4

    filled-new-array {v3, v4}, [I

    move-result-object v3

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    .line 122
    const/16 v4, 0x10

    const/4 v5, 0x4

    filled-new-array {v4, v5}, [I

    move-result-object v4

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[J

    .line 123
    const/16 v5, 0x10

    const/4 v6, 0x4

    filled-new-array {v5, v6}, [I

    move-result-object v5

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[I

    .line 124
    add-int/lit8 v6, v11, 0x1

    const/16 v7, 0x10

    filled-new-array {v6, v7}, [I

    move-result-object v6

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v6}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[Z

    .line 125
    add-int/lit8 v7, v11, 0x1

    new-array v12, v7, [F

    .line 126
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_5f
    :goto_5f
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_dc

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    .line 127
    iget v9, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    int-to-float v9, v9

    move-object/from16 v0, p0

    invoke-virtual {v0, v9}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->place(F)[I

    move-result-object v9

    .line 128
    if-eqz v9, :cond_5f

    const/4 v10, 0x0

    aget v10, v9, v10

    if-gt v10, v11, :cond_5f

    .line 131
    const/4 v10, 0x3

    const/4 v13, 0x0

    iget v14, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v13

    invoke-static {v10, v13}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 132
    const/4 v13, 0x1

    aget v13, v9, v13

    aget-object v13, v2, v13

    aget v14, v13, v10

    iget v15, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    add-float/2addr v14, v15

    aput v14, v13, v10

    .line 133
    const/4 v13, 0x1

    aget v13, v9, v13

    aget-object v13, v3, v13

    aget v14, v13, v10

    add-int/lit8 v14, v14, 0x1

    aput v14, v13, v10

    .line 134
    const/4 v13, 0x1

    aget v13, v9, v13

    aget-object v13, v4, v13

    aget-wide v14, v13, v10

    iget v0, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pw:I

    move/from16 v16, v0

    move/from16 v0, v16

    int-to-long v0, v0

    move-wide/from16 v16, v0

    add-long v14, v14, v16

    aput-wide v14, v13, v10

    .line 135
    const/4 v13, 0x1

    aget v13, v9, v13

    aget-object v13, v5, v13

    const/4 v14, 0x1

    aget v14, v9, v14

    aget-object v14, v5, v14

    aget v14, v14, v10

    iget v15, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    invoke-static {v14, v15}, Ljava/lang/Math;->max(II)I

    move-result v14

    aput v14, v13, v10

    .line 136
    const/4 v10, 0x0

    aget v10, v9, v10

    aget-object v10, v6, v10

    const/4 v13, 0x1

    aget v13, v9, v13

    const/4 v14, 0x1

    aput-boolean v14, v10, v13

    .line 137
    const/4 v10, 0x0

    aget v9, v9, v10

    aget v10, v12, v9

    iget v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    add-float/2addr v7, v10

    aput v7, v12, v9

    goto :goto_5f

    .line 139
    :cond_dc
    const/4 v7, 0x0

    move v10, v7

    :goto_de
    const/16 v7, 0x10

    if-ge v10, v7, :cond_177

    .line 140
    const/4 v9, 0x0

    .line 141
    const/4 v7, 0x0

    move v8, v7

    :goto_e5
    if-gt v8, v11, :cond_f5

    .line 142
    aget-object v7, v6, v8

    aget-boolean v7, v7, v10

    if-eqz v7, :cond_f3

    const/4 v7, 0x1

    :goto_ee
    add-int/2addr v9, v7

    .line 141
    add-int/lit8 v7, v8, 0x1

    move v8, v7

    goto :goto_e5

    .line 142
    :cond_f3
    const/4 v7, 0x0

    goto :goto_ee

    .line 144
    :cond_f5
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->kind:[I

    const/4 v8, -0x1

    aput v8, v7, v10

    .line 145
    int-to-float v7, v9

    const v8, 0x3e99999a    # 0.3f

    int-to-float v9, v11

    mul-float/2addr v8, v9

    cmpg-float v7, v7, v8

    if-gez v7, :cond_10a

    .line 139
    :cond_106
    :goto_106
    add-int/lit8 v7, v10, 0x1

    move v10, v7

    goto :goto_de

    .line 148
    :cond_10a
    const/4 v7, -0x1

    .line 149
    const/4 v8, 0x0

    :goto_10c
    const/4 v9, 0x3

    if-ge v8, v9, :cond_127

    .line 150
    aget-object v9, v3, v10

    aget v9, v9, v8

    if-lez v9, :cond_124

    if-ltz v7, :cond_123

    aget-object v9, v2, v10

    aget v9, v9, v8

    aget-object v13, v2, v10

    aget v13, v13, v7

    cmpl-float v9, v9, v13

    if-lez v9, :cond_124

    :cond_123
    move v7, v8

    .line 149
    :cond_124
    add-int/lit8 v8, v8, 0x1

    goto :goto_10c

    .line 154
    :cond_127
    if-ltz v7, :cond_106

    .line 157
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->kind:[I

    aput v7, v8, v10

    .line 158
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->hz:[I

    if-nez v7, :cond_16e

    const/16 v8, 0x32

    :goto_137
    aput v8, v9, v10

    .line 159
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->pulses:[I

    const/4 v9, 0x1

    aget-object v13, v5, v10

    aget v13, v13, v7

    invoke-static {v9, v13}, Ljava/lang/Math;->max(II)I

    move-result v9

    aput v9, v8, v10

    .line 160
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->pw:[I

    aget-object v9, v4, v10

    aget-wide v14, v9, v7

    aget-object v9, v3, v10

    aget v9, v9, v7

    int-to-long v0, v9

    move-wide/from16 v16, v0

    div-long v14, v14, v16

    long-to-int v9, v14

    aput v9, v8, v10

    .line 161
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->level:[F

    aget-object v9, v2, v10

    aget v9, v9, v7

    aget-object v13, v3, v10

    aget v7, v13, v7

    int-to-float v7, v7

    div-float v7, v9, v7

    aput v7, v8, v10

    goto :goto_106

    .line 158
    :cond_16e
    const/4 v8, 0x1

    if-ne v7, v8, :cond_174

    const/16 v8, 0x64

    goto :goto_137

    :cond_174
    const/16 v8, 0x3e8

    goto :goto_137

    .line 163
    :cond_177
    const/4 v4, 0x0

    .line 164
    const/4 v2, 0x0

    move v3, v2

    :goto_17a
    const/16 v2, 0x10

    if-ge v3, v2, :cond_18e

    .line 165
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->kind:[I

    aget v2, v2, v3

    if-ltz v2, :cond_18c

    const/4 v2, 0x1

    :goto_187
    or-int/2addr v4, v2

    .line 164
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_17a

    .line 165
    :cond_18c
    const/4 v2, 0x0

    goto :goto_187

    .line 167
    :cond_18e
    if-nez v4, :cond_1d5

    .line 168
    const/4 v2, 0x0

    move v3, v2

    :goto_192
    const/16 v2, 0x10

    if-ge v3, v2, :cond_1d5

    .line 169
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->kind:[I

    rem-int/lit8 v2, v3, 0x8

    if-nez v2, :cond_1cd

    const/4 v2, 0x0

    :goto_19f
    aput v2, v4, v3

    .line 170
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->hz:[I

    rem-int/lit8 v2, v3, 0x8

    if-nez v2, :cond_1cf

    const/16 v2, 0x32

    :goto_1ab
    aput v2, v4, v3

    .line 171
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->pulses:[I

    const/4 v4, 0x3

    aput v4, v2, v3

    .line 172
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->pw:[I

    rem-int/lit8 v2, v3, 0x8

    if-nez v2, :cond_1d2

    const/16 v2, 0xd2

    :goto_1be
    aput v2, v4, v3

    .line 173
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->level:[F

    const v4, 0x3f333333    # 0.7f

    aput v4, v2, v3

    .line 168
    add-int/lit8 v2, v3, 0x4

    move v3, v2

    goto :goto_192

    .line 169
    :cond_1cd
    const/4 v2, 0x1

    goto :goto_19f

    .line 170
    :cond_1cf
    const/16 v2, 0x64

    goto :goto_1ab

    .line 172
    :cond_1d2
    const/16 v2, 0xac

    goto :goto_1be

    .line 177
    :cond_1d5
    invoke-static {v12, v11}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v2

    .line 178
    invoke-static {v2}, Ljava/util/Arrays;->sort([F)V

    .line 179
    array-length v3, v2

    div-int/lit8 v3, v3, 0x2

    aget v4, v2, v3

    .line 180
    add-int/lit8 v2, v11, 0x1

    new-array v2, v2, [B

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->barVariant:[B

    .line 181
    const/4 v2, 0x0

    move v3, v2

    :goto_1eb
    if-gt v3, v11, :cond_205

    .line 182
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->barVariant:[B

    aget v2, v12, v3

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v6, v4

    cmpg-float v2, v2, v6

    if-gez v2, :cond_203

    const/4 v2, 0x1

    :goto_1fc
    int-to-byte v2, v2

    aput-byte v2, v5, v3

    .line 181
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_1eb

    .line 182
    :cond_203
    const/4 v2, 0x0

    goto :goto_1fc

    .line 185
    :cond_205
    const/4 v3, 0x0

    .line 186
    :goto_206
    if-gt v3, v11, :cond_241

    move v4, v3

    .line 188
    :goto_209
    add-int/lit8 v2, v4, 0x1

    if-gt v2, v11, :cond_221

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->barVariant:[B

    add-int/lit8 v5, v4, 0x1

    aget-byte v2, v2, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->barVariant:[B

    aget-byte v5, v5, v3

    if-ne v2, v5, :cond_221

    .line 189
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_209

    .line 191
    :cond_221
    sub-int v2, v4, v3

    add-int/lit8 v2, v2, 0x1

    const/4 v5, 0x4

    if-ge v2, v5, :cond_23e

    if-lez v3, :cond_23e

    move v2, v3

    .line 192
    :goto_22b
    if-gt v2, v4, :cond_23e

    .line 193
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->barVariant:[B

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->barVariant:[B

    add-int/lit8 v7, v3, -0x1

    aget-byte v6, v6, v7

    aput-byte v6, v5, v2

    .line 192
    add-int/lit8 v2, v2, 0x1

    goto :goto_22b

    .line 196
    :cond_23e
    add-int/lit8 v3, v4, 0x1

    .line 197
    goto :goto_206

    .line 199
    :cond_241
    const/high16 v2, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v3, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beatMs:F

    mul-float v5, v2, v3

    .line 200
    const v3, 0x4e6e6b28    # 1.0E9f

    .line 201
    const/4 v2, 0x1

    move v4, v2

    :goto_24e
    const/16 v2, 0x8

    if-gt v4, v2, :cond_271

    .line 202
    int-to-float v2, v4

    mul-float/2addr v2, v5

    .line 203
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    int-to-float v6, v4

    div-float/2addr v2, v6

    .line 204
    const v6, 0x3c23d70a    # 0.01f

    sub-float v6, v3, v6

    cmpg-float v6, v2, v6

    if-gez v6, :cond_272

    .line 206
    move-object/from16 v0, p0

    iput v4, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->bars:I

    .line 201
    :goto_26d
    add-int/lit8 v4, v4, 0x1

    move v3, v2

    goto :goto_24e

    .line 209
    :cond_271
    return-void

    :cond_272
    move v2, v3

    goto :goto_26d
.end method

.method public lok(II)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;
    .registers 15

    .prologue
    .line 237
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beatMs:F

    const/high16 v1, 0x40800000    # 4.0f

    div-float v1, v0, v1

    .line 238
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->bars:I

    mul-int/lit8 v2, v0, 0x10

    .line 239
    int-to-float v0, v2

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v8

    .line 241
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 242
    const/4 v0, 0x0

    :goto_16
    if-ge v0, v2, :cond_52

    .line 243
    mul-int/lit8 v3, p2, 0x4

    add-int/2addr v3, v0

    rem-int/lit8 v3, v3, 0x10

    .line 244
    invoke-virtual {p0, v3, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->step(II)[I

    move-result-object v3

    .line 245
    if-nez v3, :cond_26

    .line 242
    :goto_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    .line 248
    :cond_26
    int-to-float v4, v0

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-int/lit8 v4, v4, 0x28

    const/4 v5, 0x0

    aget v5, v3, v5

    invoke-static {v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->lead(I)I

    move-result v5

    sub-int/2addr v4, v5

    .line 249
    const/4 v5, 0x4

    new-array v5, v5, [I

    const/4 v6, 0x0

    aput v4, v5, v6

    const/4 v4, 0x1

    const/4 v6, 0x1

    aget v6, v3, v6

    aput v6, v5, v4

    const/4 v4, 0x2

    const/4 v6, 0x2

    aget v6, v3, v6

    aput v6, v5, v4

    const/4 v4, 0x3

    const/4 v6, 0x3

    aget v3, v3, v6

    aput v3, v5, v4

    invoke-interface {v9, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_23

    .line 251
    :cond_52
    new-instance v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

    invoke-direct {v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;-><init>()V

    .line 252
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 253
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8c

    .line 254
    const/4 v1, 0x1

    const/16 v2, 0x103

    const/16 v3, 0x14

    const/16 v4, 0x2710

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 255
    const/4 v0, 0x1

    const v1, 0x36ee80

    const/4 v2, 0x1

    invoke-static {v2, v8}, Ljava/lang/Math;->max(II)I

    move-result v2

    div-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v7, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 256
    const/4 v1, 0x1

    add-int/lit8 v2, v8, -0x1

    const/16 v3, 0x14

    const/16 v4, 0x2710

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    move-object v0, v7

    .line 270
    :goto_8b
    return-object v0

    .line 259
    :cond_8c
    const/4 v1, 0x0

    invoke-interface {v9, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    const/4 v2, 0x0

    aget v10, v1, v2

    .line 260
    const/4 v1, 0x1

    const/4 v2, 0x0

    add-int/lit16 v3, v10, 0x104

    add-int/lit8 v3, v3, -0x1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v3, 0x14

    const/16 v4, 0x2710

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 261
    const/4 v0, 0x1

    const v1, 0x36ee80

    const/4 v2, 0x1

    invoke-static {v2, v8}, Ljava/lang/Math;->max(II)I

    move-result v2

    div-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v7, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->section(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;

    move-result-object v0

    .line 262
    const/4 v1, 0x0

    move v6, v1

    :goto_bc
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v1

    if-ge v6, v1, :cond_111

    .line 263
    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, [I

    .line 264
    add-int/lit8 v1, v6, 0x1

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_10e

    add-int/lit8 v1, v6, 0x1

    invoke-interface {v9, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    const/4 v2, 0x0

    aget v1, v1, v2

    .line 265
    :goto_dc
    const/4 v2, 0x0

    aget v2, v4, v2

    sub-int v2, v1, v2

    .line 266
    const/16 v1, 0x3e8

    const/4 v3, 0x1

    aget v3, v4, v3

    div-int v3, v1, v3

    .line 267
    const/4 v1, 0x1

    const/4 v5, 0x2

    aget v5, v4, v5

    add-int/lit8 v11, v2, -0x2

    div-int/2addr v11, v3

    invoke-static {v5, v11}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 268
    const/4 v1, 0x1

    const/4 v11, 0x0

    mul-int/2addr v3, v5

    sub-int/2addr v2, v3

    invoke-static {v11, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, 0x3

    aget v3, v4, v3

    const/4 v11, 0x1

    aget v4, v4, v11

    mul-int/lit8 v4, v4, 0xa

    invoke-static/range {v0 .. v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;->block(Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Section;IIIII)Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok$Block;

    .line 262
    add-int/lit8 v1, v6, 0x1

    move v6, v1

    goto :goto_bc

    .line 264
    :cond_10e
    add-int v1, v10, v8

    goto :goto_dc

    :cond_111
    move-object v0, v7

    .line 270
    goto/16 :goto_8b
.end method

.method place(F)[I
    .registers 8

    .prologue
    const/4 v5, 0x1

    const/4 v3, 0x0

    .line 90
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    aget v0, v0, v3

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beatMs:F

    const/high16 v2, 0x41000000    # 8.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_1c

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->count:I

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_1e

    .line 91
    :cond_1c
    const/4 v0, 0x0

    .line 115
    :goto_1d
    return-object v0

    .line 93
    :cond_1e
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->count:I

    add-int/lit8 v0, v0, -0x1

    move v2, v3

    .line 94
    :goto_23
    sub-int v1, v0, v2

    if-le v1, v5, :cond_37

    .line 95
    add-int v1, v2, v0

    ushr-int/lit8 v1, v1, 0x1

    .line 96
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    aget v4, v4, v1

    cmpg-float v4, v4, p1

    if-gtz v4, :cond_35

    move v2, v1

    .line 97
    goto :goto_23

    :cond_35
    move v0, v1

    .line 99
    goto :goto_23

    .line 102
    :cond_37
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    aget v0, v0, v3

    cmpg-float v0, p1, v0

    if-gez v0, :cond_40

    move v2, v3

    .line 105
    :cond_40
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    add-int/lit8 v1, v2, 0x1

    aget v0, v0, v1

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    aget v1, v1, v2

    sub-float/2addr v0, v1

    .line 106
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beats:[F

    aget v1, v1, v2

    sub-float v1, p1, v1

    div-float v0, v1, v0

    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 108
    const/4 v1, 0x4

    if-lt v0, v1, :cond_60

    .line 110
    add-int/lit8 v2, v2, 0x1

    move v0, v3

    .line 112
    :cond_60
    if-gez v0, :cond_63

    move v0, v3

    .line 115
    :cond_63
    const/4 v1, 0x2

    new-array v1, v1, [I

    div-int/lit8 v4, v2, 0x4

    aput v4, v1, v3

    rem-int/lit8 v2, v2, 0x4

    mul-int/lit8 v2, v2, 0x4

    add-int/2addr v0, v2

    aput v0, v1, v5

    move-object v0, v1

    goto :goto_1d
.end method

.method public soundAt(IF)F
    .registers 5

    .prologue
    .line 275
    const/high16 v0, 0x43820000    # 260.0f

    sub-float v0, p2, v0

    const/high16 v1, 0x42200000    # 40.0f

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beatMs:F

    div-float/2addr v0, v1

    .line 276
    int-to-float v1, p1

    add-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beatTime(F)F

    move-result v0

    return v0
.end method

.method step(II)[I
    .registers 10

    .prologue
    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 217
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->kind:[I

    aget v1, v0, p1

    .line 218
    if-gez v1, :cond_d

    .line 219
    const/4 v0, 0x0

    .line 227
    :goto_c
    return-object v0

    .line 221
    :cond_d
    if-ne p2, v2, :cond_3c

    .line 222
    rem-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_15

    .line 223
    const/4 v0, 0x0

    goto :goto_c

    .line 225
    :cond_15
    new-array v0, v6, [I

    aput v1, v0, v3

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->hz:[I

    aget v1, v1, p1

    aput v1, v0, v2

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->pulses:[I

    aget v1, v1, p1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aput v1, v0, v4

    const/16 v1, 0x28

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->pw:[I

    aget v2, v2, p1

    mul-int/lit8 v2, v2, 0x6

    div-int/lit8 v2, v2, 0xa

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    aput v1, v0, v5

    goto :goto_c

    .line 227
    :cond_3c
    new-array v0, v6, [I

    aput v1, v0, v3

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->hz:[I

    aget v1, v1, p1

    aput v1, v0, v2

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->pulses:[I

    aget v1, v1, p1

    aput v1, v0, v4

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->pw:[I

    aget v1, v1, p1

    aput v1, v0, v5

    goto :goto_c
.end method

.method public variant(I)I
    .registers 3

    .prologue
    .line 212
    if-ltz p1, :cond_c

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->barVariant:[B

    array-length v0, v0

    if-ge p1, v0, :cond_c

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->barVariant:[B

    aget-byte v0, v0, p1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method public view(I)Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;
    .registers 13

    .prologue
    const/4 v10, 0x1

    const/4 v1, 0x0

    .line 303
    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;

    invoke-direct {v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;-><init>()V

    .line 304
    iput p1, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->musicMs:I

    move v0, v1

    .line 305
    :goto_a
    add-int/lit8 v2, v0, 0x1

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->count:I

    if-ge v2, v3, :cond_91

    .line 306
    div-int/lit8 v2, v0, 0x4

    invoke-virtual {p0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->variant(I)I

    move-result v5

    move v3, v1

    .line 307
    :goto_17
    const/4 v2, 0x4

    if-ge v3, v2, :cond_8d

    .line 308
    rem-int/lit8 v2, v0, 0x4

    mul-int/lit8 v2, v2, 0x4

    add-int/2addr v2, v3

    invoke-virtual {p0, v2, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->step(II)[I

    move-result-object v2

    .line 309
    if-nez v2, :cond_29

    .line 307
    :goto_25
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_17

    .line 312
    :cond_29
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    invoke-direct {v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;-><init>()V

    .line 313
    int-to-float v7, v0

    int-to-float v8, v3

    const/high16 v9, 0x40800000    # 4.0f

    div-float/2addr v8, v9

    add-float/2addr v7, v8

    invoke-virtual {p0, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->beatTime(F)F

    move-result v7

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    aget v8, v2, v1

    invoke-static {v8}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;->lead(I)I

    move-result v8

    sub-int/2addr v7, v8

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    .line 314
    aget v7, v2, v1

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    .line 315
    aget v7, v2, v10

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->hz:I

    .line 316
    const/4 v7, 0x2

    aget v7, v2, v7

    iput v7, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pulses:I

    .line 317
    const/4 v7, 0x3

    aget v2, v2, v7

    iput v2, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->pw:I

    .line 318
    rem-int/lit8 v2, v0, 0x4

    mul-int/lit8 v2, v2, 0x4

    add-int/2addr v2, v3

    .line 319
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensGroove;->level:[F

    aget v7, v7, v2

    if-ne v5, v10, :cond_78

    const v2, 0x3f19999a    # 0.6f

    :goto_65
    mul-float/2addr v2, v7

    iput v2, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->level:F

    .line 320
    iget-object v2, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 321
    iget v2, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    if-nez v2, :cond_7b

    .line 322
    iget v2, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->bass:I

    goto :goto_25

    .line 319
    :cond_78
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_65

    .line 323
    :cond_7b
    iget v2, v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->kind:I

    if-ne v2, v10, :cond_86

    .line 324
    iget v2, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->mid:I

    goto :goto_25

    .line 326
    :cond_86
    iget v2, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->high:I

    goto :goto_25

    .line 305
    :cond_8d
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_a

    .line 330
    :cond_91
    if-lez p1, :cond_a1

    iget-object v0, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xea60

    mul-long/2addr v0, v2

    int-to-long v2, p1

    div-long/2addr v0, v2

    long-to-int v1, v0

    :cond_a1
    iput v1, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->perMinute:I

    .line 331
    return-object v4
.end method
