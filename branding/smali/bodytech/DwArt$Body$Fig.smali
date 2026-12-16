.class final Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;
.super Ljava/lang/Object;
.source "DwArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwArt$Body;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Fig"
.end annotation


# instance fields
.field art:Landroid/graphics/Bitmap;

.field artS:Landroid/graphics/Bitmap;

.field final box:[Landroid/graphics/Rect;

.field final cx:[F

.field final cy:[F

.field final gbox:[Landroid/graphics/Rect;

.field final glow:[Landroid/graphics/Bitmap;

.field final glowS:[Landroid/graphics/Bitmap;

.field map:[B

.field final mask:[Landroid/graphics/Bitmap;

.field final maskS:[Landroid/graphics/Bitmap;

.field mh:I

.field mw:I

.field final shade:[Landroid/graphics/Bitmap;

.field final shadeS:[Landroid/graphics/Bitmap;

.field final sheen:[Landroid/graphics/Bitmap;

.field final sheenS:[Landroid/graphics/Bitmap;

.field sk:I


# direct methods
.method constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x3

    .line 408
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 414
    new-array v0, v1, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->mask:[Landroid/graphics/Bitmap;

    .line 415
    new-array v0, v1, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->glow:[Landroid/graphics/Bitmap;

    .line 416
    new-array v0, v1, [Landroid/graphics/Rect;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->box:[Landroid/graphics/Rect;

    .line 421
    new-array v0, v1, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shade:[Landroid/graphics/Bitmap;

    .line 422
    new-array v0, v1, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheen:[Landroid/graphics/Bitmap;

    .line 423
    new-array v0, v1, [Landroid/graphics/Rect;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->gbox:[Landroid/graphics/Rect;

    .line 431
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sk:I

    .line 433
    new-array v0, v1, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->maskS:[Landroid/graphics/Bitmap;

    new-array v0, v1, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->glowS:[Landroid/graphics/Bitmap;

    .line 434
    new-array v0, v1, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->shadeS:[Landroid/graphics/Bitmap;

    new-array v0, v1, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->sheenS:[Landroid/graphics/Bitmap;

    .line 435
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->cx:[F

    .line 436
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Fig;->cy:[F

    return-void
.end method
