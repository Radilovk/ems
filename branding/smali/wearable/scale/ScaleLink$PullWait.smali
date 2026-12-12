.class final Lcom/isaigu/gymapp/wearable/scale/ScaleLink$PullWait;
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
    name = "PullWait"
.end annotation


# instance fields
.field final link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;

.field final token:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/ScaleLink;I)V
    .registers 3

    .prologue
    .line 1149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1150
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$PullWait;->link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;

    .line 1151
    iput p2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$PullWait;->token:I

    .line 1152
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1156
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$PullWait;->link:Lcom/isaigu/gymapp/wearable/scale/ScaleLink;

    iget v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLink$PullWait;->token:I

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleLink;->pullWait(I)V

    .line 1157
    return-void
.end method
