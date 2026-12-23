.class final Lcom/isaigu/gymapp/widget/XemsLocalSection$DwOnly;
.super Ljava/lang/Object;
.source "XemsLocalSection.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/widget/XemsLocalSection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DwOnly"
.end annotation


# instance fields
.field private final a:Landroid/app/Activity;

.field private final root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;)V
    .registers 3

    .prologue
    .line 239
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 240
    iput-object p1, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwOnly;->a:Landroid/app/Activity;

    .line 241
    iput-object p2, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwOnly;->root:Landroid/view/View;

    .line 242
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .prologue
    .line 246
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsLocalStore;->isAdminSession()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsLocalStore;->finishSetup()V

    .line 247
    :cond_9
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwOnly;->a:Landroid/app/Activity;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsDwMode;->set(Landroid/content/Context;I)V

    .line 248
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwOnly;->a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$DwOnly;->root:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsLocalSection;->attach(Landroid/app/Activity;Landroid/view/View;)V

    .line 249
    return-void
.end method
