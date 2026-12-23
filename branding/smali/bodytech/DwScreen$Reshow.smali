.class final Lcom/isaigu/gymapp/bodytech/DwScreen$Reshow;
.super Ljava/lang/Object;
.source "DwScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Reshow"
.end annotation


# instance fields
.field final s:Lcom/isaigu/gymapp/bodytech/DwScreen;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V
    .registers 2

    .prologue
    .line 307
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 308
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Reshow;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 309
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 313
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Reshow;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/bodytech/DwScreen;->closed:Z

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Reshow;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwScreen;->focused()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Reshow;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Reshow;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    iget-object v1, v1, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->reshow(Landroid/app/Activity;)V

    .line 314
    :cond_17
    return-void
.end method
