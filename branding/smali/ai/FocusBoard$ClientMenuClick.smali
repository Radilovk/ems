.class final Lcom/isaigu/gymapp/ai/FocusBoard$ClientMenuClick;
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
    name = "ClientMenuClick"
.end annotation


# instance fields
.field private final anchor:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .registers 2

    .prologue
    .line 2115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2116
    iput-object p1, p0, Lcom/isaigu/gymapp/ai/FocusBoard$ClientMenuClick;->anchor:Landroid/view/View;

    .line 2117
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 2121
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 2122
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/FocusBoard$ClientMenuClick;->anchor:Landroid/view/View;

    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusBoard;->current()Lcom/isaigu/gymapp/train/model/TrainItem;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/ai/FocusClients;->open(Landroid/view/View;Lcom/isaigu/gymapp/train/model/TrainItem;)V

    .line 2123
    return-void
.end method
