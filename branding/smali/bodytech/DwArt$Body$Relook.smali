.class final Lcom/isaigu/gymapp/bodytech/DwArt$Body$Relook;
.super Ljava/lang/Object;
.source "DwArt.java"

# interfaces
.implements Lcom/isaigu/gymapp/bodytech/FigureLook$OnLook;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwArt$Body;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Relook"
.end annotation


# instance fields
.field private final b:Lcom/isaigu/gymapp/bodytech/DwArt$Body;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwArt$Body;)V
    .registers 2

    .prologue
    .line 467
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 468
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Relook;->b:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    .line 469
    return-void
.end method


# virtual methods
.method public onLook(I)V
    .registers 3

    .prologue
    .line 473
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Body$Relook;->b:Lcom/isaigu/gymapp/bodytech/DwArt$Body;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/bodytech/DwArt$Body;->relook()V

    .line 474
    return-void
.end method
