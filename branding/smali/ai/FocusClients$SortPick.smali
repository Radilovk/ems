.class final Lcom/isaigu/gymapp/ai/FocusClients$SortPick;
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
    name = "SortPick"
.end annotation


# instance fields
.field private final sort:I


# direct methods
.method constructor <init>(I)V
    .registers 2

    .prologue
    .line 332
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 333
    iput p1, p0, Lcom/isaigu/gymapp/ai/FocusClients$SortPick;->sort:I

    .line 334
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 338
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 339
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/isaigu/gymapp/ai/FocusClients$SortPick;->sort:I

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/ClientSort;->setSort(Landroid/content/Context;I)V

    .line 340
    # invokes: Lcom/isaigu/gymapp/ai/FocusClients;->paintSorts()V
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->access$100()V

    .line 341
    # invokes: Lcom/isaigu/gymapp/ai/FocusClients;->load()V
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->access$200()V

    .line 342
    return-void
.end method
