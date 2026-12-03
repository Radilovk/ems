.class public final Lcom/isaigu/gymapp/wearable/face/MaskMap;
.super Ljava/lang/Object;
.source "MaskMap.java"


# static fields
.field public static final N:I = 0x10

.field public static final NO_PIN:I = -0x1

.field public static final PLUG_MICRO:I = 0x1

.field public static final PLUG_USBC:I


# instance fields
.field private cand:I

.field private cur:I

.field private final events:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final first:[I

.field private final net:[I

.field private nets:I

.field private order:[I

.field private final pin:[I

.field private pinNet:I

.field private plug:I

.field private tests:I


# direct methods
.method public constructor <init>()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    const/16 v1, 0x10

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput v2, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->plug:I

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->events:Ljava/util/List;

    .line 29
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    .line 30
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->first:[I

    .line 33
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->order:[I

    .line 36
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pin:[I

    .line 40
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->replay()V

    .line 41
    return-void
.end method

.method private apply(I)V
    .registers 6

    .prologue
    .line 126
    const/16 v0, 0x63

    if-lt p1, v0, :cond_19

    .line 127
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pinAsk()I

    move-result v0

    if-ltz v0, :cond_18

    .line 128
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pin:[I

    iget v1, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pinNet:I

    add-int/lit8 v2, p1, -0x64

    aput v2, v0, v1

    .line 129
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pinNet:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pinNet:I

    .line 149
    :cond_18
    :goto_18
    return-void

    .line 133
    :cond_19
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    const/16 v1, 0x10

    if-ge v0, v1, :cond_18

    .line 136
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->tests:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->tests:I

    .line 137
    const/4 v0, 0x1

    if-ne p1, v0, :cond_38

    .line 138
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    iget v1, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->order:[I

    iget v3, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cand:I

    aget v2, v2, v3

    aput v2, v0, v1

    .line 139
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->next()V

    goto :goto_18

    .line 142
    :cond_38
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cand:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cand:I

    .line 143
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cand:I

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->order:[I

    array-length v1, v1

    if-lt v0, v1, :cond_18

    .line 144
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    iget v1, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    iget v2, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->nets:I

    aput v2, v0, v1

    .line 145
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->first:[I

    iget v1, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->nets:I

    iget v2, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    aput v2, v0, v1

    .line 146
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->nets:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->nets:I

    .line 147
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->next()V

    goto :goto_18
.end method

.method public static load(Ljava/lang/String;)Lcom/isaigu/gymapp/wearable/face/MaskMap;
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 374
    new-instance v0, Lcom/isaigu/gymapp/wearable/face/MaskMap;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;-><init>()V

    .line 375
    if-nez p0, :cond_9

    .line 393
    :cond_8
    :goto_8
    return-object v0

    .line 379
    :cond_9
    :try_start_9
    const-string v2, ";"

    const/4 v3, -0x1

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    .line 380
    array-length v3, v2

    const/4 v4, 0x3

    if-lt v3, v4, :cond_8

    const-string v3, "1"

    const/4 v4, 0x0

    aget-object v4, v2, v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 383
    const/4 v3, 0x1

    aget-object v3, v2, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->setPlug(I)V

    .line 384
    const/4 v3, 0x2

    aget-object v3, v2, v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_54

    .line 385
    const/4 v3, 0x2

    aget-object v2, v2, v3

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    :goto_3c
    if-ge v1, v3, :cond_54

    aget-object v4, v2, v1

    .line 386
    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->events:Ljava/util/List;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 385
    add-int/lit8 v1, v1, 0x1

    goto :goto_3c

    .line 389
    :cond_54
    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->replay()V
    :try_end_57
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_57} :catch_58

    goto :goto_8

    .line 390
    :catch_58
    move-exception v0

    .line 391
    new-instance v0, Lcom/isaigu/gymapp/wearable/face/MaskMap;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;-><init>()V

    goto :goto_8
.end method

.method private next()V
    .registers 2

    .prologue
    .line 152
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    .line 153
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->order()V

    .line 154
    return-void
.end method

.method private order()V
    .registers 11

    .prologue
    const/16 v9, 0x8

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 161
    iput v2, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cand:I

    .line 162
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    const/16 v3, 0x10

    if-lt v0, v3, :cond_11

    .line 163
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->order:[I

    .line 187
    :goto_10
    return-void

    .line 166
    :cond_11
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->nets:I

    new-array v7, v0, [I

    .line 167
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->nets:I

    new-array v8, v0, [Z

    .line 169
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    if-ge v0, v9, :cond_45

    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    add-int/lit8 v0, v0, 0x8

    .line 170
    :goto_21
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    aget v3, v3, v0

    if-ltz v3, :cond_75

    .line 171
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    aget v3, v3, v0

    aput v3, v7, v2

    .line 172
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    aget v0, v3, v0

    aput-boolean v1, v8, v0

    move v0, v1

    :goto_34
    move v6, v2

    move v3, v0

    .line 174
    :goto_36
    const/4 v0, 0x2

    if-ge v6, v0, :cond_72

    move v0, v2

    .line 175
    :goto_3a
    iget v4, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->nets:I

    if-ge v0, v4, :cond_6e

    .line 176
    aget-boolean v4, v8, v0

    if-eqz v4, :cond_4a

    .line 175
    :cond_42
    :goto_42
    add-int/lit8 v0, v0, 0x1

    goto :goto_3a

    .line 169
    :cond_45
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    add-int/lit8 v0, v0, -0x8

    goto :goto_21

    .line 179
    :cond_4a
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->first:[I

    aget v4, v4, v0

    if-ge v4, v9, :cond_66

    move v4, v1

    :goto_51
    iget v5, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    if-ge v5, v9, :cond_68

    move v5, v1

    :goto_56
    if-ne v4, v5, :cond_6a

    move v5, v1

    .line 180
    :goto_59
    if-nez v6, :cond_6c

    move v4, v1

    :goto_5c
    if-ne v4, v5, :cond_42

    .line 181
    add-int/lit8 v4, v3, 0x1

    aput v0, v7, v3

    .line 182
    aput-boolean v1, v8, v0

    move v3, v4

    goto :goto_42

    :cond_66
    move v4, v2

    .line 179
    goto :goto_51

    :cond_68
    move v5, v2

    goto :goto_56

    :cond_6a
    move v5, v2

    goto :goto_59

    :cond_6c
    move v4, v2

    .line 180
    goto :goto_5c

    .line 174
    :cond_6e
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_36

    .line 186
    :cond_72
    iput-object v7, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->order:[I

    goto :goto_10

    :cond_75
    move v0, v2

    goto :goto_34
.end method

.method private replay()V
    .registers 7

    .prologue
    const/4 v5, 0x1

    const/4 v4, -0x1

    const/4 v1, 0x0

    .line 108
    move v0, v1

    :goto_4
    const/16 v2, 0x10

    if-ge v0, v2, :cond_18

    .line 109
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    aput v4, v2, v0

    .line 110
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->first:[I

    aput v4, v2, v0

    .line 111
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pin:[I

    const/4 v3, -0x2

    aput v3, v2, v0

    .line 108
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 113
    :cond_18
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    aput v1, v0, v1

    .line 114
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->first:[I

    aput v1, v0, v1

    .line 115
    iput v5, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->nets:I

    .line 116
    iput v5, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    .line 117
    iput v1, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->tests:I

    .line 118
    iput v1, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pinNet:I

    .line 119
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->order()V

    .line 120
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->events:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_31
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 121
    invoke-direct {p0, v0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->apply(I)V

    goto :goto_31

    .line 123
    :cond_45
    return-void
.end method

.method public static where(IZ)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 290
    const/16 v0, 0x8

    if-ge p0, v0, :cond_27

    move v0, v1

    .line 291
    :goto_7
    invoke-static {p0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->zoneOf(I)I

    move-result v3

    .line 292
    if-nez p1, :cond_2c

    .line 293
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_29

    const-string v0, "left "

    :goto_16
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->zoneName(IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 296
    :goto_26
    return-object v0

    :cond_27
    move v0, v2

    .line 290
    goto :goto_7

    .line 293
    :cond_29
    const-string v0, "right "

    goto :goto_16

    .line 295
    :cond_2c
    if-nez v3, :cond_51

    if-eqz v0, :cond_4e

    const-string v0, "\u043b\u044f\u0432\u043e"

    .line 296
    :goto_32
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v3, v1}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->zoneName(IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_26

    .line 295
    :cond_4e
    const-string v0, "\u0434\u044f\u0441\u043d\u043e"

    goto :goto_32

    :cond_51
    if-ne v3, v1, :cond_5b

    if-eqz v0, :cond_58

    const-string v0, "\u043b\u044f\u0432\u0430"

    goto :goto_32

    :cond_58
    const-string v0, "\u0434\u044f\u0441\u043d\u0430"

    goto :goto_32

    :cond_5b
    if-eqz v0, :cond_60

    const-string v0, "\u043b\u044f\u0432"

    goto :goto_32

    :cond_60
    const-string v0, "\u0434\u0435\u0441\u0435\u043d"

    goto :goto_32
.end method

.method public static zoneName(IZ)Ljava/lang/String;
    .registers 3

    .prologue
    .line 300
    packed-switch p0, :pswitch_data_24

    .line 304
    if-eqz p1, :cond_20

    const-string v0, "\u044a\u0433\u044a\u043b \u043d\u0430 \u0443\u0441\u0442\u0430\u0442\u0430"

    :goto_7
    return-object v0

    .line 301
    :pswitch_8
    if-eqz p1, :cond_d

    const-string v0, "\u043e\u043a\u043e"

    goto :goto_7

    :cond_d
    const-string v0, "eye"

    goto :goto_7

    .line 302
    :pswitch_10
    if-eqz p1, :cond_15

    const-string v0, "\u0441\u043a\u0443\u043b\u0430"

    goto :goto_7

    :cond_15
    const-string v0, "cheekbone"

    goto :goto_7

    .line 303
    :pswitch_18
    if-eqz p1, :cond_1d

    const-string v0, "\u0434\u044a\u0432\u043a\u0430\u0442\u0435\u043b\u0435\u043d \u043c\u0443\u0441\u043a\u0443\u043b"

    goto :goto_7

    :cond_1d
    const-string v0, "masseter"

    goto :goto_7

    .line 304
    :cond_20
    const-string v0, "mouth corner"

    goto :goto_7

    .line 300
    nop

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_8
        :pswitch_10
        :pswitch_18
    .end packed-switch
.end method

.method public static zoneOf(I)I
    .registers 3

    .prologue
    .line 229
    sget-object v0, Lcom/isaigu/gymapp/wearable/face/FaceArt;->MASK_EMS_ZONE:[I

    rem-int/lit8 v1, p0, 0x8

    aget v0, v0, v1

    return v0
.end method


# virtual methods
.method public answer(Z)V
    .registers 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 64
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    const/16 v3, 0x10

    if-ge v0, v3, :cond_19

    .line 65
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->events:Ljava/util/List;

    if-eqz p1, :cond_1a

    move v0, v1

    :goto_d
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 66
    if-eqz p1, :cond_1c

    :goto_16
    invoke-direct {p0, v1}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->apply(I)V

    .line 68
    :cond_19
    return-void

    :cond_1a
    move v0, v2

    .line 65
    goto :goto_d

    :cond_1c
    move v1, v2

    .line 66
    goto :goto_16
.end method

.method public channelZones([IZ)Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v1, 0x0

    .line 274
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move v0, v1

    .line 275
    :goto_7
    const/16 v3, 0x10

    if-ge v0, v3, :cond_45

    .line 276
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    aget v3, v3, v0

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    add-int/lit8 v5, v0, 0x1

    aget v4, v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 277
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    aget v4, v4, v0

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    add-int/lit8 v6, v0, 0x1

    aget v5, v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 278
    aget v5, p1, v1

    if-ne v3, v5, :cond_42

    const/4 v3, 0x1

    aget v3, p1, v3

    if-ne v4, v3, :cond_42

    .line 279
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_3b

    .line 280
    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 282
    :cond_3b
    invoke-static {v0, p2}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->where(IZ)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    :cond_42
    add-int/lit8 v0, v0, 0x2

    goto :goto_7

    .line 285
    :cond_45
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public channels()Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<[I>;"
        }
    .end annotation

    .prologue
    const/16 v10, 0x10

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 249
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 250
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    if-ge v0, v10, :cond_f

    move-object v0, v4

    .line 269
    :goto_e
    return-object v0

    :cond_f
    move v5, v2

    .line 253
    :goto_10
    if-ge v5, v10, :cond_56

    .line 254
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    aget v0, v0, v5

    .line 255
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    add-int/lit8 v6, v5, 0x1

    aget v1, v1, v6

    .line 256
    if-ne v0, v1, :cond_22

    .line 253
    :cond_1e
    :goto_1e
    add-int/lit8 v0, v5, 0x2

    move v5, v0

    goto :goto_10

    .line 259
    :cond_22
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 260
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 262
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v1, v2

    :goto_2f
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 263
    aget v9, v0, v2

    if-ne v9, v6, :cond_47

    aget v0, v0, v3

    if-ne v0, v7, :cond_47

    move v0, v3

    :goto_44
    or-int/2addr v0, v1

    move v1, v0

    .line 264
    goto :goto_2f

    :cond_47
    move v0, v2

    .line 263
    goto :goto_44

    .line 265
    :cond_49
    if-nez v1, :cond_1e

    .line 266
    const/4 v0, 0x2

    new-array v0, v0, [I

    aput v6, v0, v2

    aput v7, v0, v3

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    :cond_56
    move-object v0, v4

    .line 269
    goto :goto_e
.end method

.method public done()Z
    .registers 3

    .prologue
    .line 59
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_e

    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pinNet:I

    iget v1, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->nets:I

    if-lt v0, v1, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method public known()I
    .registers 3

    .prologue
    .line 211
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    const/16 v1, 0x10

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method public netOf(I)I
    .registers 3

    .prologue
    .line 197
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    aget v0, v0, p1

    return v0
.end method

.method public nets()I
    .registers 2

    .prologue
    .line 192
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->nets:I

    return v0
.end method

.method public pair()[I
    .registers 6

    .prologue
    .line 47
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_8

    .line 48
    const/4 v0, 0x0

    .line 50
    :goto_7
    return-object v0

    :cond_8
    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x0

    iget v2, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    aput v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->first:[I

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->order:[I

    iget v4, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cand:I

    aget v3, v3, v4

    aget v2, v2, v3

    aput v2, v0, v1

    goto :goto_7
.end method

.method public pin(I)V
    .registers 4

    .prologue
    .line 72
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pinAsk()I

    move-result v0

    if-ltz v0, :cond_16

    .line 73
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->events:Ljava/util/List;

    add-int/lit8 v1, p1, 0x64

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    add-int/lit8 v0, p1, 0x64

    invoke-direct {p0, v0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->apply(I)V

    .line 76
    :cond_16
    return-void
.end method

.method public pinAsk()I
    .registers 3

    .prologue
    .line 55
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_f

    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pinNet:I

    iget v1, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->nets:I

    if-ge v0, v1, :cond_f

    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pinNet:I

    :goto_e
    return v0

    :cond_f
    const/4 v0, -0x1

    goto :goto_e
.end method

.method public pinOf(I)I
    .registers 3

    .prologue
    .line 202
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pin:[I

    aget v0, v0, p1

    return v0
.end method

.method public pins()[Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 216
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->plug:I

    if-ne v0, v3, :cond_21

    .line 217
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "VBUS"

    aput-object v2, v0, v1

    const-string v1, "D\u2212"

    aput-object v1, v0, v3

    const/4 v1, 0x2

    const-string v2, "D+"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "ID"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "GND"

    aput-object v2, v0, v1

    .line 224
    :cond_20
    return-object v0

    .line 219
    :cond_21
    const/16 v0, 0x18

    new-array v0, v0, [Ljava/lang/String;

    .line 220
    :goto_25
    const/16 v2, 0xc

    if-ge v1, v2, :cond_20

    .line 221
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "A"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 222
    add-int/lit8 v2, v1, 0xc

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "B"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    .line 220
    add-int/lit8 v1, v1, 0x1

    goto :goto_25
.end method

.method public plan(Z)Ljava/lang/String;
    .registers 7

    .prologue
    .line 316
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->channels()Ljava/util/List;

    move-result-object v0

    .line 317
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    .line 318
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->cur:I

    const/16 v1, 0x10

    if-ge v0, v1, :cond_11

    .line 319
    const-string v0, ""

    .line 332
    :goto_10
    return-object v0

    .line 321
    :cond_11
    if-nez v2, :cond_1b

    .line 322
    if-eqz p1, :cond_18

    const-string v0, "\u041d\u044f\u043c\u0430 \u0434\u0432\u043e\u0439\u043a\u0430 \u043a\u043e\u043d\u0442\u0430\u043a\u0442\u0438 \u043d\u0430 \u043e\u0442\u0434\u0435\u043b\u043d\u0438 \u043b\u0438\u043d\u0438\u0438 \u2014 \u043f\u0440\u043e\u0432\u0435\u0440\u0438 \u0441\u043e\u043d\u0434\u0438\u0442\u0435 \u0438 \u043c\u0438\u043d\u0438 \u043a\u0430\u0440\u0442\u0430\u0442\u0430 \u043e\u0442\u043d\u043e\u0432\u043e."

    goto :goto_10

    .line 323
    :cond_18
    const-string v0, "No pair of contacts on separate lines \u2014 check the probes and map again."

    goto :goto_10

    .line 325
    :cond_1b
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->sidesJoined()Z

    move-result v0

    if-eqz v0, :cond_63

    .line 326
    if-eqz p1, :cond_5f

    const-string v0, "\u0414\u0432\u0435\u0442\u0435 \u0441\u0442\u0440\u0430\u043d\u0438 \u0441\u0430 \u043d\u0430 \u043e\u0431\u0449\u0438 \u043b\u0438\u043d\u0438\u0438 \u2014 \u0432\u044a\u0440\u0432\u044f\u0442 \u0437\u0430\u0435\u0434\u043d\u043e."

    move-object v1, v0

    .line 328
    :goto_26
    const/4 v0, 0x3

    if-gt v2, v0, :cond_8a

    .line 329
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_70

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0415\u0442\u0430\u043f B: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v0, 0x1

    if-ne v2, v0, :cond_6d

    const-string v0, " Bluetens"

    :goto_44
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u043f\u0440\u0435\u0437 \u043f\u0440\u0435\u0445\u043e\u0434\u043d\u0438\u043a\u0430, \u043f\u043e \u0435\u0434\u0438\u043d \u043d\u0430 \u043a\u0430\u043d\u0430\u043b. "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 330
    :goto_52
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_10

    .line 326
    :cond_5f
    const-string v0, "Both sides share lines \u2014 they run together."

    move-object v1, v0

    goto :goto_26

    .line 327
    :cond_63
    if-eqz p1, :cond_69

    const-string v0, "\u041b\u044f\u0432\u0430\u0442\u0430 \u0438 \u0434\u044f\u0441\u043d\u0430\u0442\u0430 \u0441\u0442\u0440\u0430\u043d\u0430 \u0441\u0430 \u043e\u0442\u0434\u0435\u043b\u043d\u0438 \u2014 \u0441\u0438\u043b\u0430\u0442\u0430 \u0441\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u0432\u0430 \u0437\u0430 \u0432\u0441\u044f\u043a\u0430."

    move-object v1, v0

    goto :goto_26

    :cond_69
    const-string v0, "Left and right are separate \u2014 each side its own strength."

    move-object v1, v0

    goto :goto_26

    .line 329
    :cond_6d
    const-string v0, " Bluetens-\u0430"

    goto :goto_44

    .line 330
    :cond_70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stage B: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " Bluetens through the adapter, one per channel. "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_52

    .line 332
    :cond_8a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_b8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0415\u0442\u0430\u043f C: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u043a\u0430\u043d\u0430\u043b\u0430 \u2014 \u0431\u0443\u043a\u0441\u0430\u0442\u0430 \u0437\u0430 \u043b\u0438\u0446\u0435 \u043d\u0430 \u043a\u043e\u0441\u0442\u044e\u043c\u0430 XEMS (\u0434\u043e 10). Bluetens \u0441\u0442\u0438\u0433\u0430\u0442 \u0437\u0430 3 \u043e\u0442 \u0442\u044f\u0445. "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 333
    :goto_aa
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_10

    :cond_b8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stage C: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " channels \u2014 the XEMS suit\'s face connector (up to 10). Bluetens cover 3 of them. "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_aa
.end method

.method public plug()I
    .registers 2

    .prologue
    .line 98
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->plug:I

    return v0
.end method

.method public report(Z)Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v4, 0x1

    const/4 v1, 0x0

    .line 338
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 339
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pins()[Ljava/lang/String;

    move-result-object v6

    move v0, v1

    .line 340
    :goto_c
    iget v2, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->nets:I

    if-ge v0, v2, :cond_70

    .line 341
    if-eqz p1, :cond_40

    const-string v2, "\u041b\u0438\u043d\u0438\u044f "

    :goto_14
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v3, v1

    move v2, v4

    .line 343
    :goto_25
    const/16 v7, 0x10

    if-ge v3, v7, :cond_46

    .line 344
    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    aget v7, v7, v3

    if-ne v7, v0, :cond_3d

    .line 345
    if-eqz v2, :cond_43

    const-string v2, ""

    :goto_33
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v7, v3, 0x1

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move v2, v1

    .line 343
    :cond_3d
    add-int/lit8 v3, v3, 0x1

    goto :goto_25

    .line 341
    :cond_40
    const-string v2, "Line "

    goto :goto_14

    .line 345
    :cond_43
    const-string v2, ", "

    goto :goto_33

    .line 349
    :cond_46
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->pin:[I

    aget v2, v2, v0

    .line 350
    const-string v3, "  \u2192  "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-ltz v2, :cond_62

    array-length v7, v6

    if-ge v2, v7, :cond_62

    aget-object v2, v6, v2

    :goto_57
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 351
    const/16 v2, 0xa

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 340
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    .line 350
    :cond_62
    const/4 v7, -0x1

    if-ne v2, v7, :cond_6d

    if-eqz p1, :cond_6a

    const-string v2, "\u0431\u0435\u0437 \u043f\u0438\u043d"

    goto :goto_57

    :cond_6a
    const-string v2, "no pin"

    goto :goto_57

    :cond_6d
    const-string v2, "?"

    goto :goto_57

    .line 353
    :cond_70
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->channels()Ljava/util/List;

    move-result-object v3

    move v2, v1

    .line 354
    :goto_75
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_dc

    .line 355
    if-eqz p1, :cond_d6

    const-string v0, "\u041a\u0430\u043d\u0430\u043b "

    :goto_7f
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v6, v2, 0x1

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ": "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 356
    if-eqz p1, :cond_d9

    const-string v0, "\u043b\u0438\u043d\u0438\u044f "

    :goto_93
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    aget v0, v0, v1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " \u2194 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    aget v0, v0, v4

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "  ("

    .line 357
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    invoke-virtual {p0, v0, p1}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->channelZones([IZ)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ")\n"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 354
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_75

    .line 355
    :cond_d6
    const-string v0, "Channel "

    goto :goto_7f

    .line 356
    :cond_d9
    const-string v0, "line "

    goto :goto_93

    .line 359
    :cond_dc
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public reset()V
    .registers 2

    .prologue
    .line 89
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->events:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 90
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->replay()V

    .line 91
    return-void
.end method

.method public save()Ljava/lang/String;
    .registers 5

    .prologue
    .line 366
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "1;"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->plug:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x3b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 367
    const/4 v0, 0x0

    :goto_14
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->events:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_33

    .line 368
    if-nez v0, :cond_30

    const-string v1, ""

    :goto_20
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->events:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 367
    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    .line 368
    :cond_30
    const-string v1, ","

    goto :goto_20

    .line 370
    :cond_33
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setPlug(I)V
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 94
    if-ne p1, v0, :cond_6

    :goto_3
    iput v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->plug:I

    .line 95
    return-void

    .line 94
    :cond_6
    const/4 v0, 0x0

    goto :goto_3
.end method

.method public sidesJoined()Z
    .registers 7

    .prologue
    const/16 v2, 0x8

    const/4 v0, 0x0

    .line 234
    move v3, v0

    :goto_4
    if-ge v3, v2, :cond_1c

    move v1, v2

    .line 235
    :goto_7
    const/16 v4, 0x10

    if-ge v1, v4, :cond_20

    .line 236
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    aget v4, v4, v3

    if-ltz v4, :cond_1d

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    aget v4, v4, v3

    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->net:[I

    aget v5, v5, v1

    if-ne v4, v5, :cond_1d

    .line 237
    const/4 v0, 0x1

    .line 241
    :cond_1c
    return v0

    .line 235
    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 234
    :cond_20
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_4
.end method

.method public stage()I
    .registers 3

    .prologue
    .line 310
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->channels()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 311
    if-nez v0, :cond_c

    const/4 v0, 0x0

    :goto_b
    return v0

    :cond_c
    const/4 v1, 0x3

    if-gt v0, v1, :cond_11

    const/4 v0, 0x1

    goto :goto_b

    :cond_11
    const/4 v0, 0x2

    goto :goto_b
.end method

.method public started()Z
    .registers 2

    .prologue
    .line 102
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->events:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method public tests()I
    .registers 2

    .prologue
    .line 206
    iget v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->tests:I

    return v0
.end method

.method public undo()Z
    .registers 3

    .prologue
    .line 80
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->events:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 81
    const/4 v0, 0x0

    .line 85
    :goto_9
    return v0

    .line 83
    :cond_a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->events:Ljava/util/List;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/MaskMap;->events:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 84
    invoke-direct {p0}, Lcom/isaigu/gymapp/wearable/face/MaskMap;->replay()V

    .line 85
    const/4 v0, 0x1

    goto :goto_9
.end method
