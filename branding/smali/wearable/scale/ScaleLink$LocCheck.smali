.class final Lcom/isaigu/gymapp/wearable/scale/ScaleLink$LocCheck;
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
    name = "LocCheck"
.end annotation


# instance fields
.field final link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/ScaleLink;)V
    .registers 2

    .prologue
    .line 1571
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1572
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$LocCheck;->link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;

    .line 1573
    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 1577
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$LocCheck;->link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleLink;->locCheck()V

    .line 1578
    return-void
.end method
