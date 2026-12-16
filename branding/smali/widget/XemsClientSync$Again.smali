.class final Lcom/isaigu/gymapp/widget/XemsClientSync$Again;
.super Ljava/lang/Object;
.source "XemsClientSync.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/widget/XemsClientSync;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Again"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 190
    const-wide/16 v0, 0x0

    # setter for: Lcom/isaigu/gymapp/widget/XemsClientSync;->lastPoll:J
    invoke-static {v0, v1}, Lcom/isaigu/gymapp/widget/XemsClientSync;->access$502(J)J

    .line 191
    invoke-static {}, Lcom/isaigu/gymapp/widget/XemsClientSync;->poke()V

    .line 192
    return-void
.end method
