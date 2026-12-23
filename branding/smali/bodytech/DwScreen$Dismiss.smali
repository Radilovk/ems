.class final Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;
.super Ljava/lang/Object;
.source "DwScreen.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Dismiss"
.end annotation


# instance fields
.field final s:Lcom/isaigu/gymapp/bodytech/DwScreen;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V
    .registers 2

    .prologue
    .line 2139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2140
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 2141
    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 4

    .prologue
    .line 2145
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwScreen;->tick:Lcom/isaigu/gymapp/bodytech/DwScreen$Tick;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2146
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->hiding:Z

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->closed:Z

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Dismiss;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->close()V

    .line 2147
    :cond_1c
    return-void
.end method
