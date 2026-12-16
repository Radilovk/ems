.class final Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;
.super Ljava/lang/Object;
.source "AutoViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Fig"
.end annotation


# instance fields
.field art:Landroid/graphics/Bitmap;

.field artKey:I

.field artS:Landroid/graphics/Bitmap;

.field ax:[F

.field ay:[F

.field cov:[B

.field glow:Landroid/graphics/Bitmap;

.field glum:[B

.field idx:[I

.field map:[B

.field mw:I

.field over:Landroid/graphics/Bitmap;

.field px:[I

.field shade:[B

.field zone:[B


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 403
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 420
    const/4 v0, -0x1

    iput v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Fig;->artKey:I

    return-void
.end method
