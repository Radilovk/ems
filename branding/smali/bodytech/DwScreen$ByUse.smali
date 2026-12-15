.class final Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;
.super Ljava/lang/Object;
.source "DwScreen.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ByUse"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final s:Lcom/isaigu/gymapp/bodytech/DwScreen;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V
    .registers 2

    .prologue
    .line 1946
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1947
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 1948
    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Integer;Ljava/lang/Integer;)I
    .registers 9

    .prologue
    .line 1952
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v2, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-virtual {v1, v2, v3}, Lcom/isaigu/gymapp/bodytech/DwStore;->lastUse(J)J

    move-result-wide v2

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->users:Ljava/util/List;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/bean/TrainUser;

    iget-wide v4, v0, Lcom/isaigu/gymapp/bean/TrainUser;->id:J

    invoke-virtual {v1, v4, v5}, Lcom/isaigu/gymapp/bodytech/DwStore;->lastUse(J)J

    move-result-wide v0

    .line 1953
    cmp-long v4, v2, v0

    if-lez v4, :cond_36

    const/4 v0, -0x1

    :goto_35
    return v0

    :cond_36
    cmp-long v0, v2, v0

    if-gez v0, :cond_3c

    const/4 v0, 0x1

    goto :goto_35

    :cond_3c
    const/4 v0, 0x0

    goto :goto_35
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    .prologue
    .line 1943
    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen$ByUse;->compare(Ljava/lang/Integer;Ljava/lang/Integer;)I

    move-result v0

    return v0
.end method
