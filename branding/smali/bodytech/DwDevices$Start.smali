.class final Lcom/isaigu/gymapp/bodytech/DwDevices$Start;
.super Ljava/lang/Object;
.source "DwDevices.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwDevices;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Start"
.end annotation


# instance fields
.field final d:Lcom/isaigu/gymapp/bodytech/DwDevices;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwDevices;)V
    .registers 2

    .prologue
    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Start;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    .line 68
    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 72
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Start;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwDevices;->show()V

    .line 73
    return-void
.end method
