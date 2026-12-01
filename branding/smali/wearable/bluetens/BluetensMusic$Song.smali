.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;
.super Ljava/lang/Object;
.source "BluetensMusic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Song"
.end annotation


# instance fields
.field public beat:Lcom/isaigu/gymapp/wearable/bluetens/BluetensBeat;

.field public felt:[F

.field public n:I

.field public rhythm:[F

.field public tone:[F


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ms()I
    .registers 2

    .prologue
    .line 122
    iget v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusic$Song;->n:I

    mul-int/lit8 v0, v0, 0x14

    return v0
.end method
