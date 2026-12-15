.class final Lcom/isaigu/gymapp/bodytech/DwScreen$ByName;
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
    name = "ByName"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lcom/isaigu/gymapp/bean/TrainUser;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 1832
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/isaigu/gymapp/bean/TrainUser;Lcom/isaigu/gymapp/bean/TrainUser;)I
    .registers 5

    .prologue
    .line 1835
    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Lcom/isaigu/gymapp/bodytech/DwScreen;->name(Lcom/isaigu/gymapp/bean/TrainUser;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    .prologue
    .line 1832
    check-cast p1, Lcom/isaigu/gymapp/bean/TrainUser;

    check-cast p2, Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-virtual {p0, p1, p2}, Lcom/isaigu/gymapp/bodytech/DwScreen$ByName;->compare(Lcom/isaigu/gymapp/bean/TrainUser;Lcom/isaigu/gymapp/bean/TrainUser;)I

    move-result v0

    return v0
.end method
