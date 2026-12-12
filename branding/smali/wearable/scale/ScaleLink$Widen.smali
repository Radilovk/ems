.class final Lcom/isaigu/gymapp/wearable/scale/ScaleLink$Widen;
.super Ljava/lang/Object;
.source "ScaleLink.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/ScaleLink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Widen"
.end annotation


# instance fields
.field final link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;

.field final token:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/ScaleLink;I)V
    .registers 3

    .prologue
    .line 1532
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1533
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$Widen;->link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;

    .line 1534
    iput p2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$Widen;->token:I

    .line 1535
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1539
    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$Widen;->token:I

    if-ltz v0, :cond_c

    iget v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$Widen;->token:I

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$Widen;->link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/scale/ScaleLink;->widenToken:I

    if-ne v0, v1, :cond_11

    .line 1540
    :cond_c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$Widen;->link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLink;->widen()V

    .line 1542
    :cond_11
    return-void
.end method
