.class final Lcom/isaigu/gymapp/ai/FocusBoard$DayClick;
.super Ljava/lang/Object;
.source "FocusBoard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/ai/FocusBoard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DayClick"
.end annotation


# instance fields
.field private final it:Lcom/isaigu/gymapp/train/model/TrainItem;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/train/model/TrainItem;)V
    .registers 2

    .prologue
    .line 2055
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2056
    iput-object p1, p0, Lcom/isaigu/gymapp/ai/FocusBoard$DayClick;->it:Lcom/isaigu/gymapp/train/model/TrainItem;

    .line 2057
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 2061
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 2062
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/ai/FocusBoard$DayClick;->it:Lcom/isaigu/gymapp/train/model/TrainItem;

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->open(Landroid/content/Context;Lcom/isaigu/gymapp/train/model/TrainItem;)V

    .line 2063
    return-void
.end method
