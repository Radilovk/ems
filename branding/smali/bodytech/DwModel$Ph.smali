.class public final Lcom/isaigu/gymapp/bodytech/DwModel$Ph;
.super Ljava/lang/Object;
.source "DwModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Ph"
.end annotation


# instance fields
.field public final kind:I

.field public final minutes:I


# direct methods
.method constructor <init>(II)V
    .registers 3

    .prologue
    .line 348
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 349
    iput p1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->kind:I

    .line 350
    iput p2, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->minutes:I

    .line 351
    return-void
.end method


# virtual methods
.method public k()Lcom/isaigu/gymapp/bodytech/DwModel$Kind;
    .registers 3

    .prologue
    .line 354
    sget-object v0, Lcom/isaigu/gymapp/bodytech/DwModel;->KIND:[Lcom/isaigu/gymapp/bodytech/DwModel$Kind;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwModel$Ph;->kind:I

    aget-object v0, v0, v1

    return-object v0
.end method
