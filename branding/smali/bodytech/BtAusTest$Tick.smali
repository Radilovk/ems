.class final Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;
.super Ljava/lang/Object;
.source "BtAusTest.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/BtAusTest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Tick"
.end annotation


# instance fields
.field live:Z

.field final t:Lcom/isaigu/gymapp/bodytech/BtAusTest;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/BtAusTest;)V
    .registers 3

    .prologue
    .line 311
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 309
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->live:Z

    .line 312
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    .line 313
    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .prologue
    const/4 v8, 0x1

    const/4 v10, 0x0

    .line 317
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->live:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    if-nez v0, :cond_d

    .line 335
    :cond_c
    :goto_c
    return-void

    .line 318
    :cond_d
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->shown()I

    move-result v2

    .line 319
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    const/16 v1, 0x55

    if-ne v0, v1, :cond_62

    move v7, v8

    .line 320
    :goto_1c
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->mac:Ljava/lang/String;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v3, v3, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v4, v4, Lcom/isaigu/gymapp/bodytech/BtAusTest;->carrier:I

    invoke-static {v4}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->us(I)I

    move-result v4

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v5, v5, Lcom/isaigu/gymapp/bodytech/BtAusTest;->wave:I

    .line 321
    if-eqz v7, :cond_64

    move v6, v10

    :goto_37
    if-eqz v7, :cond_69

    move v7, v10

    :goto_3a
    move v9, v8

    .line 320
    invoke-static/range {v0 .. v9}, Lcom/isaigu/gymapp/bodytech/BtBridge;->test(Ljava/lang/String;IIIIIIIIZ)Ljava/lang/String;

    move-result-object v0

    .line 322
    const-string v1, "ok"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_70

    .line 323
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->peak:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->peak:I

    .line 324
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->showStatus()V

    .line 325
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->handler:Landroid/os/Handler;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_c

    :cond_62
    move v7, v10

    .line 319
    goto :goto_1c

    .line 321
    :cond_64
    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    goto :goto_37

    :cond_69
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v7, v7, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    rsub-int/lit8 v7, v7, 0x14

    goto :goto_3a

    .line 327
    :cond_70
    iput-boolean v10, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->live:Z

    .line 328
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iput v10, v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    .line 329
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->render()V

    .line 330
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    const-string v2, "no_suit"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_97

    .line 331
    const-string v0, "\u041d\u044f\u043c\u0430 \u0441\u0432\u044a\u0440\u0437\u0430\u043d bodytech \u043a\u043e\u0441\u0442\u044e\u043c \u2014 \u0441\u0432\u044a\u0440\u0436\u0438 \u0433\u043e \u043e\u0442 \u0435\u043a\u0440\u0430\u043d\u0430 \u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430"

    .line 330
    :goto_89
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 333
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_c

    .line 332
    :cond_97
    const-string v0, "\u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430 \u0432\u044a\u0440\u0432\u0438 \u043d\u0430 \u043a\u043e\u0441\u0442\u044e\u043c\u0430 \u2014 \u0441\u043f\u0440\u0438 \u044f, \u0437\u0430 \u0434\u0430 \u0442\u0435\u0441\u0442\u0432\u0430\u0448"

    goto :goto_89
.end method
