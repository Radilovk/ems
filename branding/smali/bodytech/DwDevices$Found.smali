.class final Lcom/isaigu/gymapp/bodytech/DwDevices$Found;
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
    name = "Found"
.end annotation


# instance fields
.field final d:Lcom/isaigu/gymapp/bodytech/DwDevices;

.field final mac:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final r:I

.field final rec:[B


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwDevices;Ljava/lang/String;Ljava/lang/String;I[B)V
    .registers 6

    .prologue
    .line 212
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 213
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Found;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    .line 214
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Found;->mac:Ljava/lang/String;

    .line 215
    iput-object p3, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Found;->name:Ljava/lang/String;

    .line 216
    iput p4, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Found;->r:I

    .line 217
    iput-object p5, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Found;->rec:[B

    .line 218
    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 222
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Found;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Found;->mac:Ljava/lang/String;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Found;->name:Ljava/lang/String;

    iget v3, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Found;->r:I

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Found;->rec:[B

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/isaigu/gymapp/bodytech/DwDevices;->found(Ljava/lang/String;Ljava/lang/String;I[B)V

    .line 223
    return-void
.end method
