.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;
.super Ljava/lang/Object;
.source "BluetensMetro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Lock"
.end annotation


# instance fields
.field public base:F

.field public error:F

.field have:Z

.field public locked:Z

.field public rawError:F

.field public speed:F


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    const/high16 v0, 0x3f800000    # 1.0f

    .line 259
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 260
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->speed:F

    .line 262
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->base:F

    return-void
.end method


# virtual methods
.method public reset()V
    .registers 2

    .prologue
    const/4 v0, 0x0

    .line 269
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->have:Z

    .line 270
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->locked:Z

    .line 271
    const/4 v0, 0x0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->error:F

    .line 272
    return-void
.end method

.method public update(JF[FJI)F
    .registers 15

    .prologue
    .line 282
    if-eqz p4, :cond_6

    array-length v0, p4

    const/4 v1, 0x2

    if-ge v0, v1, :cond_14

    .line 283
    :cond_6
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->reset()V

    .line 284
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->speed:F

    .line 285
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->base:F

    .line 286
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->speed:F

    .line 316
    :goto_13
    return v0

    .line 288
    :cond_14
    invoke-static {p4, p3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro;->before([FF)I

    move-result v0

    .line 289
    if-ltz v0, :cond_1f

    array-length v1, p4

    add-int/lit8 v1, v1, -0x1

    if-lt v0, v1, :cond_4e

    .line 290
    :cond_1f
    const/4 v1, 0x0

    array-length v2, p4

    add-int/lit8 v2, v2, -0x2

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 291
    add-int/lit8 v1, v0, 0x1

    aget v1, p4, v1

    aget v0, p4, v0

    sub-float v0, v1, v0

    int-to-float v1, p7

    div-float/2addr v0, v1

    const v1, 0x3f6147ae    # 0.88f

    const v2, 0x3f8f5c29    # 1.12f

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro;->clampf(FFF)F

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->base:F

    .line 292
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->base:F

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->speed:F

    .line 293
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->have:Z

    .line 294
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->locked:Z

    .line 295
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->speed:F

    goto :goto_13

    .line 297
    :cond_4e
    add-int/lit8 v1, v0, 0x1

    aget v1, p4, v1

    aget v2, p4, v0

    sub-float/2addr v1, v2

    .line 299
    const/4 v2, 0x0

    add-int/lit8 v3, v0, -0x4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    array-length v3, p4

    add-int/lit8 v3, v3, -0x1

    add-int/lit8 v4, v0, 0x4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 300
    aget v4, p4, v3

    aget v5, p4, v2

    sub-float/2addr v4, v5

    sub-int v2, v3, v2

    int-to-float v2, v2

    div-float v2, v4, v2

    int-to-float v3, p7

    div-float/2addr v2, v3

    const v3, 0x3f6147ae    # 0.88f

    const v4, 0x3f8f5c29    # 1.12f

    invoke-static {v2, v3, v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro;->clampf(FFF)F

    move-result v2

    iput v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->base:F

    .line 302
    aget v2, p4, v0

    sub-float v2, p3, v2

    div-float v1, v2, v1

    .line 303
    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_da

    long-to-float v1, p1

    aget v0, p4, v0

    sub-float v0, p3, v0

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->speed:F

    div-float/2addr v0, v2

    sub-float v0, v1, v0

    .line 304
    :goto_93
    long-to-float v1, p5

    sub-float/2addr v0, v1

    int-to-float v1, p7

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro;->wrap(FF)F

    move-result v0

    .line 305
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->rawError:F

    .line 306
    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->have:Z

    if-nez v1, :cond_e5

    .line 307
    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->error:F

    .line 308
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->have:Z

    .line 313
    :goto_a5
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->error:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x41c80000    # 25.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_fb

    const/4 v0, 0x1

    :goto_b2
    iput-boolean v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->locked:Z

    .line 314
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->error:F

    const v1, 0x44bb8000    # 1500.0f

    div-float/2addr v0, v1

    const v1, -0x42b33333    # -0.05f

    const v2, 0x3d4ccccd    # 0.05f

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro;->clampf(FFF)F

    move-result v0

    .line 315
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->base:F

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v0, v2

    mul-float/2addr v0, v1

    const v1, 0x3f6147ae    # 0.88f

    const v2, 0x3f8f5c29    # 1.12f

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro;->clampf(FFF)F

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->speed:F

    .line 316
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->speed:F

    goto/16 :goto_13

    .line 303
    :cond_da
    long-to-float v1, p1

    add-int/lit8 v0, v0, 0x1

    aget v0, p4, v0

    sub-float/2addr v0, p3

    iget v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->speed:F

    div-float/2addr v0, v2

    add-float/2addr v0, v1

    goto :goto_93

    .line 310
    :cond_e5
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->error:F

    sub-float/2addr v0, v1

    int-to-float v1, p7

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro;->wrap(FF)F

    move-result v0

    .line 311
    iget v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->error:F

    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    int-to-float v1, p7

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro;->wrap(FF)F

    move-result v0

    iput v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMetro$Lock;->error:F

    goto :goto_a5

    .line 313
    :cond_fb
    const/4 v0, 0x0

    goto :goto_b2
.end method
