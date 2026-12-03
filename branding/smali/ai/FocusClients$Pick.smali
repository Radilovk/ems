.class final Lcom/isaigu/gymapp/ai/FocusClients$Pick;
.super Ljava/lang/Object;
.source "FocusClients.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/ai/FocusClients;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pick"
.end annotation


# instance fields
.field private final own:Z

.field private final user:Lcom/isaigu/gymapp/bean/TrainUser;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bean/TrainUser;Z)V
    .registers 3

    .prologue
    .line 349
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 350
    iput-object p1, p0, Lcom/isaigu/gymapp/ai/FocusClients$Pick;->user:Lcom/isaigu/gymapp/bean/TrainUser;

    .line 351
    iput-boolean p2, p0, Lcom/isaigu/gymapp/ai/FocusClients$Pick;->own:Z

    .line 352
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 356
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 357
    iget-boolean v0, p0, Lcom/isaigu/gymapp/ai/FocusClients$Pick;->own:Z

    if-eqz v0, :cond_b

    .line 358
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->close()V

    .line 371
    :goto_a
    return-void

    .line 361
    :cond_b
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/ai/FocusClients;->activity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 362
    # getter for: Lcom/isaigu/gymapp/ai/FocusClients;->item:Lcom/isaigu/gymapp/train/model/TrainItem;
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->access$300()Lcom/isaigu/gymapp/train/model/TrainItem;

    move-result-object v1

    .line 363
    iget-object v2, p0, Lcom/isaigu/gymapp/ai/FocusClients$Pick;->user:Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/NextClient;->swap(Landroid/app/Activity;Lcom/isaigu/gymapp/train/model/TrainItem;Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v0

    .line 364
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->close()V

    .line 365
    if-eqz v0, :cond_26

    .line 366
    invoke-static {v0}, Lcom/isaigu/gymapp/ai/FocusBoard;->say(Ljava/lang/String;)V

    goto :goto_a

    .line 369
    :cond_26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0412 \u043a\u043e\u0441\u0442\u044e\u043c\u0430: "

    const-string v2, "On the suit: "

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/ai/AiText;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/ai/FocusClients$Pick;->user:Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/ClientSort;->nameOf(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/ai/FocusBoard;->say(Ljava/lang/String;)V

    .line 370
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusBoard;->clientSwapped()V

    goto :goto_a
.end method
