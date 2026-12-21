.class final Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Close;
.super Ljava/lang/Object;
.source "GuestWeigh.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Close"
.end annotation


# instance fields
.field final s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;)V
    .registers 2

    .prologue
    .line 484
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 485
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Close;->s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    .line 486
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 490
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 491
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Close;->s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 492
    return-void
.end method
