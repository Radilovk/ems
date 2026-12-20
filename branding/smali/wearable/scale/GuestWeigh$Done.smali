.class final Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;
.super Ljava/lang/Object;
.source "GuestWeigh.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Done"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;

.field final age:I

.field final goal:Ljava/lang/String;

.field final height:I

.field final male:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;ZIILjava/lang/String;)V
    .registers 6

    .prologue
    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 226
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->a:Landroid/app/Activity;

    .line 227
    iput-boolean p2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->male:Z

    .line 228
    iput p3, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->age:I

    .line 229
    iput p4, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->height:I

    .line 230
    iput-object p5, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->goal:Ljava/lang/String;

    .line 231
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const-wide/16 v2, -0x8

    .line 235
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->a:Landroid/app/Activity;

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleStore;->fresh(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_10

    .line 236
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->a:Landroid/app/Activity;

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleStore;->forget(Landroid/content/Context;J)V

    .line 240
    :goto_f
    return-void

    .line 239
    :cond_10
    new-instance v0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;-><init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;)V

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->show()V

    goto :goto_f
.end method
