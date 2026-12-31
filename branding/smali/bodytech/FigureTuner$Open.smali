.class final Lcom/isaigu/gymapp/bodytech/FigureTuner$Open;
.super Ljava/lang/Object;
.source "FigureTuner.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/FigureTuner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Open"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .prologue
    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Open;->a:Landroid/app/Activity;

    .line 111
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 116
    :try_start_0
    new-instance v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Open;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->show()V
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_a} :catch_b

    .line 120
    :goto_a
    return-void

    .line 117
    :catch_b
    move-exception v0

    .line 118
    const-string v1, "FigureTuner.open"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_a
.end method
