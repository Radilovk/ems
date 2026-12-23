.class public final Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;
.super Ljava/lang/Object;
.source "VrHeadset.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/vr/VrHeadset;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Game"
.end annotation


# instance fields
.field public final label:Ljava/lang/String;

.field public final pkg:Ljava/lang/String;

.field public final vr:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 4

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;->pkg:Ljava/lang/String;

    .line 32
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;->label:Ljava/lang/String;

    .line 33
    iput-boolean p3, p0, Lcom/isaigu/gymapp/wearable/vr/VrHeadset$Game;->vr:Z

    .line 34
    return-void
.end method
