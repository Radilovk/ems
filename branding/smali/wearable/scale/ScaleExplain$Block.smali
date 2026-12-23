.class public final Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;
.super Ljava/lang/Object;
.source "ScaleExplain.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Block"
.end annotation


# instance fields
.field public final body:Ljava/lang/String;

.field public final head:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;->head:Ljava/lang/String;

    .line 35
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Block;->body:Ljava/lang/String;

    .line 36
    return-void
.end method
