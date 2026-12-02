.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Rows;
.super Ljava/lang/Object;
.source "BluetensTube.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Rows"
.end annotation


# instance fields
.field final heard:J

.field final rows:Ljava/lang/String;

.field final t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;Ljava/lang/String;J)V
    .registers 6

    .prologue
    .line 451
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 452
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Rows;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    .line 453
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Rows;->rows:Ljava/lang/String;

    .line 454
    iput-wide p3, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Rows;->heard:J

    .line 455
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 459
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Rows;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Rows;->rows:Ljava/lang/String;

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Rows;->heard:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->rows(Ljava/lang/String;J)V

    .line 460
    return-void
.end method
