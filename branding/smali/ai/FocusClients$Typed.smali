.class final Lcom/isaigu/gymapp/ai/FocusClients$Typed;
.super Ljava/lang/Object;
.source "FocusClients.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/ai/FocusClients;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Typed"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 323
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    .prologue
    .line 334
    # invokes: Lcom/isaigu/gymapp/ai/FocusClients;->fill()V
    invoke-static {}, Lcom/isaigu/gymapp/ai/FocusClients;->access$000()V

    .line 335
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .prologue
    .line 326
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .prologue
    .line 330
    return-void
.end method
