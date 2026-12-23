.class final Lcom/isaigu/gymapp/bodytech/DwDevices$Pick;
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
    name = "Pick"
.end annotation


# instance fields
.field final d:Lcom/isaigu/gymapp/bodytech/DwDevices;

.field final mac:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwDevices;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 280
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 281
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Pick;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    .line 282
    iput-object p2, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Pick;->mac:Ljava/lang/String;

    .line 283
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 287
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 288
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Pick;->d:Lcom/isaigu/gymapp/bodytech/DwDevices;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices$Pick;->mac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/isaigu/gymapp/bodytech/DwDevices;->pick(Ljava/lang/String;)V

    .line 289
    return-void
.end method
