.class final Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Change;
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
    name = "Change"
.end annotation


# instance fields
.field final k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;)V
    .registers 2

    .prologue
    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 201
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Change;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    .line 202
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 206
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Change;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->setStudio(Landroid/content/Context;Ljava/lang/String;)V

    .line 207
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Change;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 208
    new-instance v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Change;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->show()V

    .line 209
    return-void
.end method
