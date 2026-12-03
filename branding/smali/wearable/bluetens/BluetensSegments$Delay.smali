.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;
.super Ljava/lang/Object;
.source "BluetensSegments.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Delay"
.end annotation


# static fields
.field static final MAX_MS:I = 0x190

.field static final MIN_PROBES:I = 0xc

.field static final WINDOW:I = 0x28


# instance fields
.field head:I

.field public ms:I

.field public n:I

.field final passed:[Z

.field public probes:I

.field public seed:I

.field public usable:Z

.field public wrong:I

.field final x:[I


# direct methods
.method public constructor <init>()V
    .registers 4

    .prologue
    const/16 v2, 0x28

    const/4 v1, -0x1

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->x:[I

    .line 121
    new-array v0, v2, [Z

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->passed:[Z

    .line 125
    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->ms:I

    .line 129
    iput v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->seed:I

    return-void
.end method


# virtual methods
.method public add(IZ)V
    .registers 5

    .prologue
    .line 133
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->x:[I

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->head:I

    aput p1, v0, v1

    .line 134
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->passed:[Z

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->head:I

    aput-boolean p2, v0, v1

    .line 135
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->head:I

    add-int/lit8 v0, v0, 0x1

    rem-int/lit8 v0, v0, 0x28

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->head:I

    .line 136
    const/16 v0, 0x28

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->n:I

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->n:I

    .line 137
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->probes:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->probes:I

    .line 138
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->solve()V

    .line 139
    return-void
.end method

.method public centre(I)I
    .registers 3

    .prologue
    .line 190
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->n:I

    if-lez v0, :cond_7

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->ms:I

    :goto_6
    return v0

    :cond_7
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->plan(I)I

    move-result v0

    goto :goto_6
.end method

.method public plan(I)I
    .registers 3

    .prologue
    .line 185
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->usable:Z

    if-eqz v0, :cond_7

    iget p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->ms:I

    :cond_6
    :goto_6
    return p1

    :cond_7
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->seed:I

    if-ltz v0, :cond_6

    iget p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->seed:I

    goto :goto_6
.end method

.method public probeOffset()I
    .registers 4

    .prologue
    .line 195
    const/16 v0, 0xa

    new-array v0, v0, [I

    fill-array-data v0, :array_18

    .line 196
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->probes:I

    array-length v2, v0

    rem-int/2addr v1, v2

    aget v0, v0, v1

    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->probes:I

    mul-int/lit8 v1, v1, 0x7

    rem-int/lit8 v1, v1, 0x9

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x4

    return v0

    .line 195
    nop

    :array_18
    .array-data 4
        -0x2d
        0x14
        -0xf
        0x12c
        0x2d
        0x0
        -0x1e
        -0x12c
        0x1e
        -0x5
    .end array-data
.end method

.method solve()V
    .registers 14

    .prologue
    const v4, 0x7fffffff

    const/4 v9, 0x1

    const/4 v1, 0x0

    .line 142
    const/high16 v2, -0x80000000

    move v0, v1

    move v3, v4

    .line 143
    :goto_9
    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->n:I

    if-ge v0, v5, :cond_20

    .line 144
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->x:[I

    aget v5, v5, v0

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 145
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->x:[I

    aget v5, v5, v0

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 143
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 148
    :cond_20
    add-int/lit8 v5, v3, -0x3c

    move v6, v1

    move v7, v1

    move v8, v4

    :goto_25
    add-int/lit8 v0, v2, 0x3c

    if-gt v5, v0, :cond_5b

    move v0, v1

    move v3, v1

    .line 150
    :goto_2b
    iget v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->n:I

    if-ge v0, v4, :cond_47

    .line 151
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->passed:[Z

    aget-boolean v4, v4, v0

    if-eqz v4, :cond_40

    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->x:[I

    aget v4, v4, v0

    if-le v5, v4, :cond_3d

    .line 152
    :goto_3b
    add-int/lit8 v3, v3, 0x1

    .line 150
    :cond_3d
    add-int/lit8 v0, v0, 0x1

    goto :goto_2b

    .line 151
    :cond_40
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->x:[I

    aget v4, v4, v0

    if-gt v5, v4, :cond_3d

    goto :goto_3b

    .line 155
    :cond_47
    if-ge v3, v8, :cond_51

    move v0, v5

    move v4, v5

    .line 148
    :goto_4b
    add-int/lit8 v5, v5, 0x2

    move v6, v0

    move v7, v4

    move v8, v3

    goto :goto_25

    .line 159
    :cond_51
    if-ne v3, v8, :cond_e2

    add-int/lit8 v0, v5, -0x2

    if-ne v6, v0, :cond_e2

    move v0, v5

    move v4, v7

    move v3, v8

    .line 160
    goto :goto_4b

    .line 163
    :cond_5b
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->n:I

    if-lez v0, :cond_79

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->passed:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_79

    move v0, v9

    :goto_66
    move v2, v1

    move v3, v1

    move v4, v1

    .line 164
    :goto_69
    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->n:I

    if-ge v2, v5, :cond_7d

    .line 166
    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->passed:[Z

    aget-boolean v3, v3, v2

    if-eq v3, v0, :cond_7b

    move v3, v9

    :goto_74
    or-int/2addr v4, v3

    .line 164
    add-int/lit8 v2, v2, 0x1

    move v3, v9

    goto :goto_69

    :cond_79
    move v0, v1

    .line 163
    goto :goto_66

    :cond_7b
    move v3, v1

    .line 166
    goto :goto_74

    .line 168
    :cond_7d
    add-int v0, v7, v6

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->ms:I

    .line 169
    iput v8, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->wrong:I

    move v0, v1

    move v2, v1

    move v5, v1

    .line 173
    :goto_88
    iget v10, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->n:I

    if-ge v0, v10, :cond_b6

    .line 174
    iget-object v10, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->x:[I

    aget v10, v10, v0

    iget v11, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->ms:I

    sub-int/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    const/16 v11, 0x96

    if-lt v10, v11, :cond_af

    .line 175
    add-int/lit8 v10, v5, 0x1

    .line 176
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->passed:[Z

    aget-boolean v11, v5, v0

    iget v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->ms:I

    iget-object v12, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->x:[I

    aget v12, v12, v0

    if-gt v5, v12, :cond_b2

    move v5, v9

    :goto_aa
    if-ne v11, v5, :cond_b4

    move v5, v1

    :goto_ad
    add-int/2addr v2, v5

    move v5, v10

    .line 173
    :cond_af
    add-int/lit8 v0, v0, 0x1

    goto :goto_88

    :cond_b2
    move v5, v1

    .line 176
    goto :goto_aa

    :cond_b4
    move v5, v9

    goto :goto_ad

    .line 179
    :cond_b6
    if-eqz v3, :cond_e0

    if-eqz v4, :cond_e0

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->n:I

    const/16 v3, 0xc

    if-lt v0, v3, :cond_e0

    mul-int/lit8 v0, v8, 0x64

    iget v3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->n:I

    mul-int/lit8 v3, v3, 0x19

    if-gt v0, v3, :cond_e0

    sub-int v0, v6, v7

    const/16 v3, 0x50

    if-gt v0, v3, :cond_e0

    const/4 v0, 0x2

    if-lt v5, v0, :cond_e0

    if-nez v2, :cond_e0

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->ms:I

    if-ltz v0, :cond_e0

    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->ms:I

    const/16 v2, 0x190

    if-gt v0, v2, :cond_e0

    :goto_dd
    iput-boolean v9, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensSegments$Delay;->usable:Z

    .line 181
    return-void

    :cond_e0
    move v9, v1

    .line 179
    goto :goto_dd

    :cond_e2
    move v0, v6

    move v4, v7

    move v3, v8

    goto/16 :goto_4b
.end method
