.class final Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Again;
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
    name = "Again"
.end annotation


# instance fields
.field final s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;)V
    .registers 2

    .prologue
    .line 448
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 449
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Again;->s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    .line 450
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 454
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 455
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Again;->s:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->upload()V

    .line 456
    return-void
.end method
