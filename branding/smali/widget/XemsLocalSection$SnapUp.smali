.class final Lcom/isaigu/gymapp/widget/XemsLocalSection$SnapUp;
.super Ljava/lang/Object;
.source "XemsLocalSection.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/widget/XemsLocalSection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SnapUp"
.end annotation


# instance fields
.field private final a:Landroid/app/Activity;

.field private final root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;)V
    .registers 3

    .prologue
    .line 280
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 281
    iput-object p1, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$SnapUp;->a:Landroid/app/Activity;

    .line 282
    iput-object p2, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$SnapUp;->root:Landroid/view/View;

    .line 283
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 287
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$SnapUp;->a:Landroid/app/Activity;

    invoke-static {v0, p0}, Lcom/isaigu/gymapp/widget/XemsSnapshot;->now(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 288
    return-void
.end method

.method public run()V
    .registers 3

    .prologue
    .line 292
    iget-object v0, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$SnapUp;->a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/isaigu/gymapp/widget/XemsLocalSection$SnapUp;->root:Landroid/view/View;

    # invokes: Lcom/isaigu/gymapp/widget/XemsLocalSection;->build(Landroid/app/Activity;Landroid/view/View;)V
    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsLocalSection;->access$400(Landroid/app/Activity;Landroid/view/View;)V

    .line 293
    return-void
.end method
