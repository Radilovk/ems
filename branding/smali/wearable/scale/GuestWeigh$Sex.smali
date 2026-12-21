.class final Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Sex;
.super Ljava/lang/Object;
.source "GuestWeigh.java"

# interfaces
.implements Lcom/isaigu/gymapp/widget/XemsUi$OnIndex;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Sex"
.end annotation


# instance fields
.field final k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;)V
    .registers 2

    .prologue
    .line 215
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 216
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Sex;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    .line 217
    return-void
.end method


# virtual methods
.method public onIndex(I)V
    .registers 6

    .prologue
    const/4 v0, 0x1

    .line 221
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Sex;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    if-ne p1, v0, :cond_2b

    :goto_5
    iput-boolean v0, v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->male:Z

    .line 222
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Sex;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Sex;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->male:Z

    if-eqz v0, :cond_2d

    const/16 v0, 0xb2

    :goto_11
    iput v0, v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->height:I

    .line 223
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Sex;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->heightS:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Sex;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->height:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0441\u043c"

    const-string v3, "cm"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    return-void

    .line 221
    :cond_2b
    const/4 v0, 0x0

    goto :goto_5

    .line 222
    :cond_2d
    const/16 v0, 0xa6

    goto :goto_11
.end method
