.class final Lcom/isaigu/gymapp/bodytech/DwDevices$Again;
.super Ljava/lang/Object;
.source "DwDevices.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwDevices;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Again"
.end annotation


# instance fields
.field final d:Lcom/isaigu/gymapp/bodytech/DwDevices;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwDevices;)V
    .registers 2

    .prologue
    .line 295
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 296
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Again;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    .line 297
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 301
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Again;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/isaigu/gymapp/bodytech/DwDevices;->connecting:Ljava/lang/String;

    .line 302
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Again;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwDevices;->scan()V

    .line 303
    return-void
.end method
