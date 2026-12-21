.class final Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Wipe;
.super Ljava/lang/Object;
.source "GuestWeigh.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Wipe"
.end annotation


# instance fields
.field final c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .prologue
    .line 499
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 500
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Wipe;->c:Landroid/content/Context;

    .line 501
    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 6

    .prologue
    .line 505
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Wipe;->c:Landroid/content/Context;

    const-wide/16 v2, -0x8

    invoke-static {v0, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleStore;->forget(Landroid/content/Context;J)V

    .line 506
    return-void
.end method
