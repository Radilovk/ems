.class final Lcom/isaigu/gymapp/ai/FocusClients$Outside;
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
    name = "Outside"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 307
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .prologue
    .line 310
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->close()V

    .line 311
    return-void
.end method
