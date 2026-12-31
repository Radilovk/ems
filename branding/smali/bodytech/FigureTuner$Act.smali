.class final Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;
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
    name = "Act"
.end annotation


# static fields
.field static final DONE:I = 0x5

.field static final FEMALE:I = 0x0

.field static final GROUP:I = 0x4

.field static final LOOK:I = 0x3

.field static final MALE:I = 0x1

.field static final ZONES:I = 0x2


# instance fields
.field final arg:I

.field final s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

.field final what:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;II)V
    .registers 4

    .prologue
    .line 309
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 310
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    .line 311
    iput p2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->what:I

    .line 312
    iput p3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->arg:I

    .line 313
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 8

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 318
    :try_start_2
    iget v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->what:I

    if-eqz v2, :cond_a

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->what:I

    if-ne v2, v0, :cond_34

    .line 319
    :cond_a
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    iget-object v3, v2, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->pv:Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->what:I

    if-nez v2, :cond_2e

    move v2, v0

    :goto_13
    invoke-virtual {v3, v2}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->setFemale(Z)V

    .line 320
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    iget-object v3, v2, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->female:Landroid/widget/TextView;

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->what:I

    if-nez v2, :cond_30

    move v2, v0

    :goto_1f
    invoke-static {v3, v2}, Lcom/isaigu/gymapp/bodytech/FigureTuner;->sel(Landroid/widget/TextView;Z)V

    .line 321
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->male:Landroid/widget/TextView;

    iget v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->what:I

    if-ne v3, v0, :cond_32

    :goto_2a
    invoke-static {v2, v0}, Lcom/isaigu/gymapp/bodytech/FigureTuner;->sel(Landroid/widget/TextView;Z)V

    .line 337
    :cond_2d
    :goto_2d
    return-void

    :cond_2e
    move v2, v1

    .line 319
    goto :goto_13

    :cond_30
    move v2, v1

    .line 320
    goto :goto_1f

    :cond_32
    move v0, v1

    .line 321
    goto :goto_2a

    .line 322
    :cond_34
    iget v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->what:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_65

    .line 323
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->pv:Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    iget-object v3, v3, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->pv:Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;

    iget-boolean v3, v3, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->zones:Z

    if-nez v3, :cond_63

    :goto_45
    iput-boolean v0, v2, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->zones:Z

    .line 324
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->zones:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->pv:Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->zones:Z

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/bodytech/FigureTuner;->sel(Landroid/widget/TextView;Z)V

    .line 325
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->pv:Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->changed()V
    :try_end_5b
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_5b} :catch_5c

    goto :goto_2d

    .line 334
    :catch_5c
    move-exception v0

    .line 335
    const-string v1, "FigureTuner.act"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2d

    :cond_63
    move v0, v1

    .line 323
    goto :goto_45

    .line 326
    :cond_65
    :try_start_65
    iget v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->what:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_72

    .line 327
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->arg:I

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->useLook(I)V

    goto :goto_2d

    .line 328
    :cond_72
    iget v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->what:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_91

    .line 329
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    iget-object v2, v2, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->open:[Z

    iget v3, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->arg:I

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    iget-object v4, v4, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->open:[Z

    iget v5, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->arg:I

    aget-boolean v4, v4, v5

    if-nez v4, :cond_8f

    :goto_87
    aput-boolean v0, v2, v3

    .line 330
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->renderControls()V

    goto :goto_2d

    :cond_8f
    move v0, v1

    .line 329
    goto :goto_87

    .line 331
    :cond_91
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->what:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_2d

    .line 332
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Act;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_9f
    .catch Ljava/lang/Throwable; {:try_start_65 .. :try_end_9f} :catch_5c

    goto :goto_2d
.end method
