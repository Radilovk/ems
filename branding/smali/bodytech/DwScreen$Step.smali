.class final Lcom/isaigu/gymapp/bodytech/DwScreen$Step;
.super Ljava/lang/Object;
.source "DwScreen.java"

# interfaces
.implements Lcom/isaigu/gymapp/widget/XemsUi$OnStep;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Step"
.end annotation


# instance fields
.field final s:Lcom/isaigu/gymapp/bodytech/DwScreen;

.field final z:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;I)V
    .registers 3

    .prologue
    .line 1995
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1996
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Step;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 1997
    iput p2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Step;->z:I

    .line 1998
    return-void
.end method


# virtual methods
.method public onStep(I)V
    .registers 4

    .prologue
    .line 2002
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Step;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Step;->z:I

    invoke-virtual {v0, v1, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->adjust(II)V

    .line 2003
    return-void
.end method
