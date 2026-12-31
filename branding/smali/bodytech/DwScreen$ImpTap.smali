.class final Lcom/isaigu/gymapp/bodytech/DwScreen$ImpTap;
.super Ljava/lang/Object;
.source "DwScreen.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ImpTap"
.end annotation


# instance fields
.field private final s:Lcom/isaigu/gymapp/bodytech/DwScreen;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V
    .registers 2

    .prologue
    .line 1529
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1530
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$ImpTap;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 1531
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 1535
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$ImpTap;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwRun;->pauseMassage:Z

    if-nez v0, :cond_24

    const/4 v0, 0x1

    .line 1536
    :goto_9
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$ImpTap;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwScreen;->run:Lcom/isaigu/gymapp/bodytech/DwRun;

    iput-boolean v0, v1, Lcom/isaigu/gymapp/bodytech/DwRun;->pauseMassage:Z

    .line 1537
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$ImpTap;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v1, v0}, Lcom/isaigu/gymapp/bodytech/DwStore;->setPauseMassage(Z)V

    .line 1538
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 1539
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$ImpTap;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->styleImp()V

    .line 1540
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$ImpTap;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->updateRun()V

    .line 1541
    return-void

    .line 1535
    :cond_24
    const/4 v0, 0x0

    goto :goto_9
.end method
