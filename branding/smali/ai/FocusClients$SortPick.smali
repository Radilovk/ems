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
    .line 341
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 342
    iput p1, p0, Lcom/isaigu/gymapp/ai/FocusClients$SortPick;->sort:I

    .line 343
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 347
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 348
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/isaigu/gymapp/ai/FocusClients$SortPick;->sort:I

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/ClientSort;->setSort(Landroid/content/Context;I)V

    .line 349
    # invokes: Lcom/isaigu/gymapp/ai/FocusClients;->paintSorts()V
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->access$100()V

    .line 350
    # invokes: Lcom/isaigu/gymapp/ai/FocusClients;->load()V
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->access$200()V

    .line 351
    return-void
.end method
