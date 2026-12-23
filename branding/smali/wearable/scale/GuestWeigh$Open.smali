.class public final Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Open;
.super Ljava/lang/Object;
.source "GuestWeigh.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Open"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 71
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 72
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 73
    :goto_7
    instance-of v1, v0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_16

    instance-of v1, v0, Landroid/app/Activity;

    if-nez v1, :cond_16

    .line 74
    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_7

    .line 76
    :cond_16
    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_24

    .line 77
    new-instance v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    check-cast v0, Landroid/app/Activity;

    invoke-direct {v1, v0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->show()V

    .line 79
    :cond_24
    return-void
.end method
