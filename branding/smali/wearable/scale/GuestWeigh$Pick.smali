.class final Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Pick;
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
    name = "Pick"
.end annotation


# instance fields
.field final i:I

.field final k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;I)V
    .registers 3

    .prologue
    .line 252
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 253
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Pick;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    .line 254
    iput p2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Pick;->i:I

    .line 255
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 259
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 260
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Pick;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Pick;->i:I

    iput v1, v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->goal:I

    .line 261
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Pick;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->paintGoals()V

    .line 262
    return-void
.end method
