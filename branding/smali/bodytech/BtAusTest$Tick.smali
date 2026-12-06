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
    .line 259
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 257
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->live:Z

    .line 260
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    .line 261
    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .prologue
    const/4 v10, 0x0

    const/4 v5, 0x1

    .line 265
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->live:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v0, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    if-nez v0, :cond_d

    .line 282
    :cond_c
    :goto_c
    return-void

    .line 266
    :cond_d
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->shown()I

    move-result v2

    .line 267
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

    iget-object v6, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v6, v6, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v7, v7, Lcom/isaigu/gymapp/bodytech/BtAusTest;->depth:I

    rsub-int/lit8 v7, v7, 0x14

    move v8, v5

    move v9, v5

    invoke-static/range {v0 .. v9}, Lcom/isaigu/gymapp/bodytech/BtBridge;->test(Ljava/lang/String;IIIIIIIIZ)Ljava/lang/String;

    move-result-object v0

    .line 269
    const-string v1, "ok"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5a

    .line 270
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget v1, v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->peak:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->peak:I

    .line 271
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->showStatus()V

    .line 272
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->handler:Landroid/os/Handler;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_c

    .line 274
    :cond_5a
    iput-boolean v10, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->live:Z

    .line 275
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iput v10, v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->running:I

    .line 276
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/bodytech/BtAusTest;->render()V

    .line 277
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    const-string v2, "no_suit"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_80

    .line 278
    const-string v0, "\u041d\u044f\u043c\u0430 \u0441\u0432\u044a\u0440\u0437\u0430\u043d bodytech \u043a\u043e\u0441\u0442\u044e\u043c \u2014 \u0441\u0432\u044a\u0440\u0436\u0438 \u0433\u043e \u043e\u0442 \u0435\u043a\u0440\u0430\u043d\u0430 \u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430"

    .line 277
    :goto_73
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 280
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtAusTest$Tick;->t:Lcom/isaigu/gymapp/bodytech/BtAusTest;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/BtAusTest;->status:Landroid/widget/TextView;

    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->AMBER:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_c

    .line 279
    :cond_80
    const-string v0, "\u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430 \u0432\u044a\u0440\u0432\u0438 \u043d\u0430 \u043a\u043e\u0441\u0442\u044e\u043c\u0430 \u2014 \u0441\u043f\u0440\u0438 \u044f, \u0437\u0430 \u0434\u0430 \u0442\u0435\u0441\u0442\u0432\u0430\u0448"

    goto :goto_73
.end method
