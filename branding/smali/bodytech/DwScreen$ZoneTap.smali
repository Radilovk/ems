.class final Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;
.super Ljava/lang/Object;
.source "DwScreen.java"

# interfaces
.implements Lcom/isaigu/gymapp/bodytech/DwArt$Body$ZoneTap;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ZoneTap"
.end annotation


# instance fields
.field final s:Lcom/isaigu/gymapp/bodytech/DwScreen;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V
    .registers 2

    .prologue
    .line 1759
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1760
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 1761
    return-void
.end method


# virtual methods
.method public onZone(I)V
    .registers 3

    .prologue
    .line 1765
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$ZoneTap;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/bodytech/DwScreen;->toggleZone(I)V

    .line 1766
    return-void
.end method
