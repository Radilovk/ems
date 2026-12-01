.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$ByStart;
.super Ljava/lang/Object;
.source "BluetensMusic.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ByStart"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 396
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;)I
    .registers 5

    .prologue
    .line 399
    iget v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    iget v1, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    if-ge v0, v1, :cond_8

    const/4 v0, -0x1

    :goto_7
    return v0

    :cond_8
    iget v0, p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    iget v1, p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;->startMs:I

    if-le v0, v1, :cond_10

    const/4 v0, 0x1

    goto :goto_7

    :cond_10
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    .prologue
    .line 396
    check-cast p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    check-cast p2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;

    invoke-virtual {p0, p1, p2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$ByStart;->compare(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;)I

    move-result v0

    return v0
.end method
