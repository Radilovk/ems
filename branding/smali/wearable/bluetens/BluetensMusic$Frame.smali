.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;
.super Ljava/lang/Object;
.source "BluetensMusic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Frame"
.end annotation


# instance fields
.field public leadMs:I

.field public preMs:I

.field public tailMs:I


# direct methods
.method public constructor <init>(III)V
    .registers 4

    .prologue
    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;->leadMs:I

    .line 109
    iput p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;->preMs:I

    .line 110
    iput p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Frame;->tailMs:I

    .line 111
    return-void
.end method
