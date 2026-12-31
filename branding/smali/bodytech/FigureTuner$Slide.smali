.class final Lcom/isaigu/gymapp/bodytech/FigureTuner$Slide;
.super Ljava/lang/Object;
.source "FigureTuner.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/FigureTuner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Slide"
.end annotation


# instance fields
.field final k:I

.field final s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;I)V
    .registers 3

    .prologue
    .line 281
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 282
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Slide;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    .line 283
    iput p2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Slide;->k:I

    .line 284
    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 7

    .prologue
    .line 288
    if-nez p3, :cond_3

    .line 292
    :goto_2
    return-void

    .line 289
    :cond_3
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Slide;->k:I

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Slide;->k:I

    invoke-static {v1, p2}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->fromBar(II)F

    move-result v1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->setLive(IF)V

    .line 290
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Slide;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->values:[Landroid/widget/TextView;

    iget v1, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Slide;->k:I

    aget-object v0, v0, v1

    sget-object v1, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->P:[F

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Slide;->k:I

    aget v1, v1, v2

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->fmt(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 291
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Slide;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->pv:Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/FigureTuner$Preview;->changed()V

    goto :goto_2
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .prologue
    .line 296
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 3

    .prologue
    .line 300
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Slide;->s:Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/FigureTuner$Sheet;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/bodytech/FigureMaterial;->save(Landroid/content/Context;)V

    .line 301
    return-void
.end method
