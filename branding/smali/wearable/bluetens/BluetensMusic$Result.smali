.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;
.super Ljava/lang/Object;
.source "BluetensMusic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public bass:I

.field public coarse:I

.field public felt:[F

.field public high:I

.field public final hits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Hit;",
            ">;"
        }
    .end annotation
.end field

.field public lok:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLok;

.field public melody:I

.field public mid:I

.field public musicMs:I

.field public perMinute:I

.field public songStartMs:I

.field public text:Ljava/lang/String;

.field public totalMs:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Result;->hits:Ljava/util/List;

    return-void
.end method
