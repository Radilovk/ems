.class final Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;
.super Ljava/lang/Object;
.source "GuestWeigh.java"

# interfaces
.implements Lcom/isaigu/gymapp/widget/XemsUi$OnStep;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Step"
.end annotation


# instance fields
.field final k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

.field final which:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;I)V
    .registers 3

    .prologue
    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 169
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    .line 170
    iput p2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;->which:I

    .line 171
    return-void
.end method


# virtual methods
.method public onStep(I)V
    .registers 6

    .prologue
    .line 175
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;->which:I

    if-nez v0, :cond_31

    .line 176
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    const/16 v1, 0xe

    const/16 v2, 0x5a

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->age:I

    add-int/2addr v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->age:I

    .line 177
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->ageS:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->age:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0433."

    const-string v3, "y"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    :goto_30
    return-void

    .line 179
    :cond_31
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    const/16 v1, 0x82

    const/16 v2, 0xd7

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->height:I

    add-int/2addr v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->height:I

    .line 180
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->heightS:Lcom/isaigu/gymapp/widget/XemsUi$Stepper;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Step;->k:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Ask;->height:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0441\u043c"

    const-string v3, "cm"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi$Stepper;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_30
.end method
