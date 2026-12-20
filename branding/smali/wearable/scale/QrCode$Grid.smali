.class final Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;
.super Ljava/lang/Object;
.source "QrCode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/QrCode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Grid"
.end annotation


# instance fields
.field final dark:[[Z

.field final fixed:[[Z

.field final size:I

.field final ver:I


# direct methods
.method constructor <init>(I)V
    .registers 4

    .prologue
    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 149
    iput p1, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->ver:I

    .line 150
    mul-int/lit8 v0, p1, 0x4

    add-int/lit8 v0, v0, 0x11

    iput v0, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    .line 151
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    iget v1, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Z

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    .line 152
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    iget v1, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Z

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->fixed:[[Z

    .line 153
    return-void
.end method

.method static bit(II)Z
    .registers 3

    .prologue
    .line 229
    ushr-int v0, p0, p1

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method


# virtual methods
.method align()[I
    .registers 7

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 208
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->ver:I

    if-ne v0, v5, :cond_9

    .line 209
    new-array v0, v4, [I

    .line 217
    :cond_8
    return-object v0

    .line 211
    :cond_9
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->ver:I

    div-int/lit8 v0, v0, 0x7

    add-int/lit8 v1, v0, 0x2

    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->ver:I

    mul-int/lit8 v0, v0, 0x4

    mul-int/lit8 v2, v1, 0x2

    add-int/2addr v0, v2

    add-int/lit8 v0, v0, 0x1

    mul-int/lit8 v2, v1, 0x2

    add-int/lit8 v2, v2, -0x2

    div-int/2addr v0, v2

    mul-int/lit8 v3, v0, 0x2

    .line 212
    new-array v0, v1, [I

    .line 213
    const/4 v2, 0x6

    aput v2, v0, v4

    .line 214
    add-int/lit8 v2, v1, -0x1

    iget v1, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    add-int/lit8 v1, v1, -0x7

    :goto_2a
    if-lt v2, v5, :cond_8

    .line 215
    aput v1, v0, v2

    .line 214
    add-int/lit8 v2, v2, -0x1

    sub-int/2addr v1, v3

    goto :goto_2a
.end method

.method alignAt(II)V
    .registers 12

    .prologue
    const/4 v8, 0x2

    const/4 v1, 0x1

    const/4 v3, -0x2

    .line 221
    move v4, v3

    :goto_4
    if-gt v4, v8, :cond_29

    move v2, v3

    .line 222
    :goto_7
    if-gt v2, v8, :cond_25

    .line 223
    add-int v5, p1, v2

    add-int v6, p2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v7

    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-eq v0, v1, :cond_23

    move v0, v1

    :goto_1c
    invoke-virtual {p0, v5, v6, v0}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->set(IIZ)V

    .line 222
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_7

    .line 223
    :cond_23
    const/4 v0, 0x0

    goto :goto_1c

    .line 221
    :cond_25
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_4

    .line 226
    :cond_29
    return-void
.end method

.method build([B)[[Z
    .registers 9

    .prologue
    const/4 v5, 0x6

    const/4 v3, 0x1

    const/4 v4, 0x3

    const/4 v1, 0x0

    .line 161
    move v0, v1

    :goto_5
    iget v2, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    if-ge v0, v2, :cond_20

    .line 162
    rem-int/lit8 v2, v0, 0x2

    if-nez v2, :cond_1c

    move v2, v3

    :goto_e
    invoke-virtual {p0, v5, v0, v2}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->set(IIZ)V

    .line 163
    rem-int/lit8 v2, v0, 0x2

    if-nez v2, :cond_1e

    move v2, v3

    :goto_16
    invoke-virtual {p0, v0, v5, v2}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->set(IIZ)V

    .line 161
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_1c
    move v2, v1

    .line 162
    goto :goto_e

    :cond_1e
    move v2, v1

    .line 163
    goto :goto_16

    .line 165
    :cond_20
    invoke-virtual {p0, v4, v4}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->finder(II)V

    .line 166
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    add-int/lit8 v0, v0, -0x4

    invoke-virtual {p0, v0, v4}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->finder(II)V

    .line 167
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    add-int/lit8 v0, v0, -0x4

    invoke-virtual {p0, v4, v0}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->finder(II)V

    .line 168
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->align()[I

    move-result-object v3

    .line 169
    array-length v4, v3

    move v2, v1

    .line 170
    :goto_37
    if-ge v2, v4, :cond_5a

    move v0, v1

    .line 171
    :goto_3a
    if-ge v0, v4, :cond_56

    .line 172
    if-nez v2, :cond_40

    if-eqz v0, :cond_53

    :cond_40
    if-nez v2, :cond_46

    add-int/lit8 v5, v4, -0x1

    if-eq v0, v5, :cond_53

    :cond_46
    add-int/lit8 v5, v4, -0x1

    if-ne v2, v5, :cond_4c

    if-eqz v0, :cond_53

    .line 173
    :cond_4c
    aget v5, v3, v2

    aget v6, v3, v0

    invoke-virtual {p0, v5, v6}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->alignAt(II)V

    .line 171
    :cond_53
    add-int/lit8 v0, v0, 0x1

    goto :goto_3a

    .line 170
    :cond_56
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_37

    .line 177
    :cond_5a
    invoke-virtual {p0, v1}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->format(I)V

    .line 178
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->version()V

    .line 179
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->codewords([B)V

    .line 180
    const v2, 0x7fffffff

    move v3, v1

    move v4, v1

    .line 181
    :goto_68
    const/16 v0, 0x8

    if-ge v3, v0, :cond_81

    .line 182
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->mask(I)V

    .line 183
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->format(I)V

    .line 184
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->penalty()I

    move-result v0

    .line 185
    if-ge v0, v2, :cond_8a

    move v1, v3

    .line 189
    :goto_79
    invoke-virtual {p0, v3}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->mask(I)V

    .line 181
    add-int/lit8 v3, v3, 0x1

    move v2, v0

    move v4, v1

    goto :goto_68

    .line 191
    :cond_81
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->mask(I)V

    .line 192
    invoke-virtual {p0, v4}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->format(I)V

    .line 193
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    return-object v0

    :cond_8a
    move v0, v2

    move v1, v4

    goto :goto_79
.end method

.method codewords([B)V
    .registers 12

    .prologue
    const/4 v5, 0x1

    const/4 v2, 0x0

    .line 274
    .line 275
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    add-int/lit8 v0, v0, -0x1

    move v3, v2

    :goto_7
    if-lt v0, v5, :cond_55

    .line 276
    const/4 v1, 0x6

    if-ne v0, v1, :cond_d

    .line 277
    const/4 v0, 0x5

    :cond_d
    move v1, v2

    .line 279
    :goto_e
    iget v4, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    if-ge v1, v4, :cond_52

    move v6, v2

    .line 280
    :goto_13
    const/4 v4, 0x2

    if-ge v6, v4, :cond_4f

    .line 281
    sub-int v7, v0, v6

    .line 282
    add-int/lit8 v4, v0, 0x1

    and-int/lit8 v4, v4, 0x2

    if-nez v4, :cond_4b

    move v4, v5

    .line 283
    :goto_1f
    if-eqz v4, :cond_4d

    iget v4, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    add-int/lit8 v4, v4, -0x1

    sub-int/2addr v4, v1

    .line 284
    :goto_26
    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->fixed:[[Z

    aget-object v8, v8, v4

    aget-boolean v8, v8, v7

    if-nez v8, :cond_47

    array-length v8, p1

    mul-int/lit8 v8, v8, 0x8

    if-ge v3, v8, :cond_47

    .line 285
    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    aget-object v4, v8, v4

    ushr-int/lit8 v8, v3, 0x3

    aget-byte v8, p1, v8

    and-int/lit8 v9, v3, 0x7

    rsub-int/lit8 v9, v9, 0x7

    invoke-static {v8, v9}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->bit(II)Z

    move-result v8

    aput-boolean v8, v4, v7

    .line 286
    add-int/lit8 v3, v3, 0x1

    .line 280
    :cond_47
    add-int/lit8 v4, v6, 0x1

    move v6, v4

    goto :goto_13

    :cond_4b
    move v4, v2

    .line 282
    goto :goto_1f

    :cond_4d
    move v4, v1

    .line 283
    goto :goto_26

    .line 279
    :cond_4f
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 275
    :cond_52
    add-int/lit8 v0, v0, -0x2

    goto :goto_7

    .line 291
    :cond_55
    return-void
.end method

.method finder(II)V
    .registers 11

    .prologue
    const/4 v2, -0x4

    const/4 v7, 0x4

    .line 197
    move v3, v2

    :goto_3
    if-gt v3, v7, :cond_37

    move v1, v2

    .line 198
    :goto_6
    if-gt v1, v7, :cond_33

    .line 199
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v4

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int v4, p1, v1

    add-int v5, p2, v3

    .line 200
    if-ltz v4, :cond_2d

    iget v6, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    if-ge v4, v6, :cond_2d

    if-ltz v5, :cond_2d

    iget v6, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    if-ge v5, v6, :cond_2d

    .line 201
    const/4 v6, 0x2

    if-eq v0, v6, :cond_31

    if-eq v0, v7, :cond_31

    const/4 v0, 0x1

    :goto_2a
    invoke-virtual {p0, v4, v5, v0}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->set(IIZ)V

    .line 198
    :cond_2d
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_6

    .line 201
    :cond_31
    const/4 v0, 0x0

    goto :goto_2a

    .line 197
    :cond_33
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_3

    .line 205
    :cond_37
    return-void
.end method

.method format(I)V
    .registers 10

    .prologue
    const/16 v7, 0xf

    const/4 v6, 0x7

    const/4 v0, 0x0

    const/16 v1, 0x8

    .line 233
    or-int/lit8 v4, p1, 0x0

    move v2, v0

    move v3, v4

    .line 234
    :goto_a
    const/16 v5, 0xa

    if-ge v2, v5, :cond_18

    .line 235
    shl-int/lit8 v5, v3, 0x1

    ushr-int/lit8 v3, v3, 0x9

    mul-int/lit16 v3, v3, 0x537

    xor-int/2addr v3, v5

    .line 234
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 237
    :cond_18
    shl-int/lit8 v2, v4, 0xa

    or-int/2addr v2, v3

    xor-int/lit16 v3, v2, 0x5412

    move v2, v0

    .line 238
    :goto_1e
    const/4 v4, 0x5

    if-gt v2, v4, :cond_2b

    .line 239
    invoke-static {v3, v2}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->bit(II)Z

    move-result v4

    invoke-virtual {p0, v1, v2, v4}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->set(IIZ)V

    .line 238
    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    .line 241
    :cond_2b
    const/4 v2, 0x6

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->bit(II)Z

    move-result v2

    invoke-virtual {p0, v1, v6, v2}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->set(IIZ)V

    .line 242
    invoke-static {v3, v6}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->bit(II)Z

    move-result v2

    invoke-virtual {p0, v1, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->set(IIZ)V

    .line 243
    invoke-static {v3, v1}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->bit(II)Z

    move-result v2

    invoke-virtual {p0, v6, v1, v2}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->set(IIZ)V

    .line 244
    const/16 v2, 0x9

    :goto_43
    if-ge v2, v7, :cond_51

    .line 245
    rsub-int/lit8 v4, v2, 0xe

    invoke-static {v3, v2}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->bit(II)Z

    move-result v5

    invoke-virtual {p0, v4, v1, v5}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->set(IIZ)V

    .line 244
    add-int/lit8 v2, v2, 0x1

    goto :goto_43

    .line 247
    :cond_51
    :goto_51
    if-ge v0, v1, :cond_62

    .line 248
    iget v2, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    add-int/lit8 v2, v2, -0x1

    sub-int/2addr v2, v0

    invoke-static {v3, v0}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->bit(II)Z

    move-result v4

    invoke-virtual {p0, v2, v1, v4}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->set(IIZ)V

    .line 247
    add-int/lit8 v0, v0, 0x1

    goto :goto_51

    :cond_62
    move v0, v1

    .line 250
    :goto_63
    if-ge v0, v7, :cond_74

    .line 251
    iget v2, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    add-int/lit8 v2, v2, -0xf

    add-int/2addr v2, v0

    invoke-static {v3, v0}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->bit(II)Z

    move-result v4

    invoke-virtual {p0, v1, v2, v4}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->set(IIZ)V

    .line 250
    add-int/lit8 v0, v0, 0x1

    goto :goto_63

    .line 253
    :cond_74
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    add-int/lit8 v0, v0, -0x8

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v0, v2}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->set(IIZ)V

    .line 254
    return-void
.end method

.method mask(I)V
    .registers 8

    .prologue
    const/4 v4, 0x1

    const/4 v1, 0x0

    .line 294
    move v0, v1

    :goto_3
    iget v2, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    if-ge v0, v2, :cond_92

    move v2, v1

    .line 295
    :goto_8
    iget v3, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    if-ge v2, v3, :cond_8e

    .line 297
    packed-switch p1, :pswitch_data_94

    .line 305
    add-int v3, v2, v0

    rem-int/lit8 v3, v3, 0x2

    mul-int v5, v2, v0

    rem-int/lit8 v5, v5, 0x3

    add-int/2addr v3, v5

    rem-int/lit8 v3, v3, 0x2

    if-nez v3, :cond_8a

    move v3, v4

    .line 307
    :goto_1d
    if-eqz v3, :cond_36

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->fixed:[[Z

    aget-object v3, v3, v0

    aget-boolean v3, v3, v2

    if-nez v3, :cond_36

    .line 308
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    aget-object v5, v3, v0

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    aget-object v3, v3, v0

    aget-boolean v3, v3, v2

    if-nez v3, :cond_8c

    move v3, v4

    :goto_34
    aput-boolean v3, v5, v2

    .line 295
    :cond_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 298
    :pswitch_39
    add-int v3, v2, v0

    rem-int/lit8 v3, v3, 0x2

    if-nez v3, :cond_41

    move v3, v4

    goto :goto_1d

    :cond_41
    move v3, v1

    goto :goto_1d

    .line 299
    :pswitch_43
    rem-int/lit8 v3, v0, 0x2

    if-nez v3, :cond_49

    move v3, v4

    goto :goto_1d

    :cond_49
    move v3, v1

    goto :goto_1d

    .line 300
    :pswitch_4b
    rem-int/lit8 v3, v2, 0x3

    if-nez v3, :cond_51

    move v3, v4

    goto :goto_1d

    :cond_51
    move v3, v1

    goto :goto_1d

    .line 301
    :pswitch_53
    add-int v3, v2, v0

    rem-int/lit8 v3, v3, 0x3

    if-nez v3, :cond_5b

    move v3, v4

    goto :goto_1d

    :cond_5b
    move v3, v1

    goto :goto_1d

    .line 302
    :pswitch_5d
    div-int/lit8 v3, v2, 0x3

    div-int/lit8 v5, v0, 0x2

    add-int/2addr v3, v5

    rem-int/lit8 v3, v3, 0x2

    if-nez v3, :cond_68

    move v3, v4

    goto :goto_1d

    :cond_68
    move v3, v1

    goto :goto_1d

    .line 303
    :pswitch_6a
    mul-int v3, v2, v0

    rem-int/lit8 v3, v3, 0x2

    mul-int v5, v2, v0

    rem-int/lit8 v5, v5, 0x3

    add-int/2addr v3, v5

    if-nez v3, :cond_77

    move v3, v4

    goto :goto_1d

    :cond_77
    move v3, v1

    goto :goto_1d

    .line 304
    :pswitch_79
    mul-int v3, v2, v0

    rem-int/lit8 v3, v3, 0x2

    mul-int v5, v2, v0

    rem-int/lit8 v5, v5, 0x3

    add-int/2addr v3, v5

    rem-int/lit8 v3, v3, 0x2

    if-nez v3, :cond_88

    move v3, v4

    goto :goto_1d

    :cond_88
    move v3, v1

    goto :goto_1d

    :cond_8a
    move v3, v1

    .line 305
    goto :goto_1d

    :cond_8c
    move v3, v1

    .line 308
    goto :goto_34

    .line 294
    :cond_8e
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_3

    .line 312
    :cond_92
    return-void

    .line 297
    nop

    :pswitch_data_94
    .packed-switch 0x0
        :pswitch_39
        :pswitch_43
        :pswitch_4b
        :pswitch_53
        :pswitch_5d
        :pswitch_6a
        :pswitch_79
    .end packed-switch
.end method

.method penalty()I
    .registers 13

    .prologue
    const/4 v11, 0x5

    const/4 v6, 0x1

    const/4 v1, 0x0

    .line 316
    move v0, v1

    move v2, v1

    move v3, v1

    .line 317
    :goto_6
    iget v4, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    if-ge v0, v4, :cond_96

    move v4, v1

    move v5, v6

    move v7, v6

    .line 319
    :goto_d
    iget v8, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    if-ge v4, v8, :cond_92

    .line 320
    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    aget-object v8, v8, v0

    aget-boolean v8, v8, v4

    if-eqz v8, :cond_1b

    .line 321
    add-int/lit8 v2, v2, 0x1

    .line 323
    :cond_1b
    if-lez v4, :cond_49

    .line 324
    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    aget-object v8, v8, v0

    aget-boolean v8, v8, v4

    iget-object v9, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    aget-object v9, v9, v0

    add-int/lit8 v10, v4, -0x1

    aget-boolean v9, v9, v10

    if-ne v8, v9, :cond_89

    .line 325
    add-int/lit8 v7, v7, 0x1

    .line 326
    if-ne v7, v11, :cond_84

    add-int/lit8 v3, v3, 0x3

    .line 330
    :cond_33
    :goto_33
    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    aget-object v8, v8, v4

    aget-boolean v8, v8, v0

    iget-object v9, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    add-int/lit8 v10, v4, -0x1

    aget-object v9, v9, v10

    aget-boolean v9, v9, v0

    if-ne v8, v9, :cond_90

    .line 331
    add-int/lit8 v5, v5, 0x1

    .line 332
    if-ne v5, v11, :cond_8b

    add-int/lit8 v3, v3, 0x3

    .line 337
    :cond_49
    :goto_49
    if-lez v4, :cond_81

    if-lez v0, :cond_81

    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    aget-object v8, v8, v0

    aget-boolean v8, v8, v4

    iget-object v9, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    add-int/lit8 v10, v0, -0x1

    aget-object v9, v9, v10

    aget-boolean v9, v9, v4

    if-ne v8, v9, :cond_81

    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    aget-object v8, v8, v0

    aget-boolean v8, v8, v4

    iget-object v9, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    aget-object v9, v9, v0

    add-int/lit8 v10, v4, -0x1

    aget-boolean v9, v9, v10

    if-ne v8, v9, :cond_81

    iget-object v8, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    aget-object v8, v8, v0

    aget-boolean v8, v8, v4

    iget-object v9, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    add-int/lit8 v10, v0, -0x1

    aget-object v9, v9, v10

    add-int/lit8 v10, v4, -0x1

    aget-boolean v9, v9, v10

    if-ne v8, v9, :cond_81

    .line 339
    add-int/lit8 v3, v3, 0x3

    .line 319
    :cond_81
    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    .line 326
    :cond_84
    if-le v7, v11, :cond_33

    add-int/lit8 v3, v3, 0x1

    goto :goto_33

    :cond_89
    move v7, v6

    .line 328
    goto :goto_33

    .line 332
    :cond_8b
    if-le v5, v11, :cond_49

    add-int/lit8 v3, v3, 0x1

    goto :goto_49

    :cond_90
    move v5, v6

    .line 334
    goto :goto_49

    .line 317
    :cond_92
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_6

    .line 343
    :cond_96
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    iget v4, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    mul-int/2addr v0, v4

    mul-int/lit8 v2, v2, 0x14

    mul-int/lit8 v4, v0, 0xa

    sub-int/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    add-int/2addr v2, v0

    add-int/lit8 v2, v2, -0x1

    div-int v0, v2, v0

    add-int/lit8 v0, v0, -0x1

    .line 344
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    add-int/2addr v0, v3

    return v0
.end method

.method set(IIZ)V
    .registers 6

    .prologue
    .line 156
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->dark:[[Z

    aget-object v0, v0, p2

    aput-boolean p3, v0, p1

    .line 157
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->fixed:[[Z

    aget-object v0, v0, p2

    const/4 v1, 0x1

    aput-boolean v1, v0, p1

    .line 158
    return-void
.end method

.method version()V
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 257
    iget v1, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->ver:I

    const/4 v2, 0x7

    if-ge v1, v2, :cond_7

    .line 271
    :cond_6
    return-void

    .line 260
    :cond_7
    iget v2, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->ver:I

    move v1, v0

    .line 261
    :goto_a
    const/16 v3, 0xc

    if-ge v1, v3, :cond_18

    .line 262
    shl-int/lit8 v3, v2, 0x1

    ushr-int/lit8 v2, v2, 0xb

    mul-int/lit16 v2, v2, 0x1f25

    xor-int/2addr v2, v3

    .line 261
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 264
    :cond_18
    iget v1, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->ver:I

    shl-int/lit8 v1, v1, 0xc

    or-int/2addr v1, v2

    .line 265
    :goto_1d
    const/16 v2, 0x12

    if-ge v0, v2, :cond_6

    .line 266
    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->bit(II)Z

    move-result v2

    .line 267
    iget v3, p0, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->size:I

    add-int/lit8 v3, v3, -0xb

    rem-int/lit8 v4, v0, 0x3

    add-int/2addr v3, v4

    div-int/lit8 v4, v0, 0x3

    .line 268
    invoke-virtual {p0, v3, v4, v2}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->set(IIZ)V

    .line 269
    invoke-virtual {p0, v4, v3, v2}, Lcom/isaigu/gymapp/wearable/scale/QrCode$Grid;->set(IIZ)V

    .line 265
    add-int/lit8 v0, v0, 0x1

    goto :goto_1d
.end method
