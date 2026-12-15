.class public final Lcom/isaigu/gymapp/bodytech/DwModel$Program;
.super Ljava/lang/Object;
.source "DwModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Program"
.end annotation


# instance fields
.field public final allowed:[Z

.field public final color:I

.field public final course:I

.field public final evidence:Ljava/lang/String;

.field public final forWhom:Ljava/lang/String;

.field public final gapH:I

.field public final glyph:I

.field public final how:Ljava/lang/String;

.field public final id:Ljava/lang/String;

.field public final minutes:I

.field public final name:Ljava/lang/String;

.field public final perWeek:Ljava/lang/String;

.field public final ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

.field public final postpartum:Z

.field public final result:Ljava/lang/String;

.field public final sex:I

.field public final tag:Ljava/lang/String;

.field public final zones:[Z


# direct methods
.method varargs constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[Z[ZIILjava/lang/String;IZLjava/lang/String;Ljava/lang/String;[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;)V
    .registers 23

    .prologue
    .line 354
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 355
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->id:Ljava/lang/String;

    .line 356
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->name:Ljava/lang/String;

    .line 357
    iput-object p3, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->tag:Ljava/lang/String;

    .line 358
    iput-object p4, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->result:Ljava/lang/String;

    .line 359
    iput-object p5, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->forWhom:Ljava/lang/String;

    .line 360
    iput p6, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->color:I

    .line 361
    iput p7, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->glyph:I

    .line 362
    iput-object p8, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->zones:[Z

    .line 363
    iput-object p9, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->allowed:[Z

    .line 364
    iput p10, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->course:I

    .line 365
    move/from16 v0, p11

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->gapH:I

    .line 366
    move-object/from16 v0, p12

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->perWeek:Ljava/lang/String;

    .line 367
    move/from16 v0, p13

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->sex:I

    .line 368
    move/from16 v0, p14

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->postpartum:Z

    .line 369
    move-object/from16 v0, p15

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->how:Ljava/lang/String;

    .line 370
    move-object/from16 v0, p16

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->evidence:Ljava/lang/String;

    .line 371
    move-object/from16 v0, p17

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    .line 372
    const/4 v2, 0x0

    .line 373
    move-object/from16 v0, p17

    array-length v3, v0

    const/4 v1, 0x0

    :goto_38
    if-ge v1, v3, :cond_42

    aget-object v4, p17, v1

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->minutes:I

    add-int/2addr v2, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_38

    .line 374
    :cond_42
    iput v2, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->minutes:I

    .line 375
    return-void
.end method


# virtual methods
.method public minutesArray()[I
    .registers 4

    .prologue
    .line 378
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v0, v0

    new-array v1, v0, [I

    .line 379
    const/4 v0, 0x0

    :goto_6
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v2, v2

    if-ge v0, v2, :cond_16

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    aget-object v2, v2, v0

    iget v2, v2, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->minutes:I

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 380
    :cond_16
    return-object v1
.end method

.method public motor()Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 385
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Program;->ph:[Lcom/isaigu/gymapp/bodytech/DwModel$Ph;

    array-length v3, v2

    move v1, v0

    :goto_5
    if-ge v1, v3, :cond_14

    aget-object v4, v2, v1

    invoke-virtual {v4}, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    move-result-object v4

    invoke-virtual {v4}, Lcom/isaigu/gymapp/bodytech/DwModel$Kind;->motor()Z

    move-result v4

    if-eqz v4, :cond_15

    const/4 v0, 0x1

    .line 386
    :cond_14
    return v0

    .line 385
    :cond_15
    add-int/lit8 v1, v1, 0x1

    goto :goto_5
.end method
