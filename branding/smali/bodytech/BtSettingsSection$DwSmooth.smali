.class final Lcom/isaigu/gymapp/bodytech/BtSettingsSection$DwSmooth;
.super Ljava/lang/Object;
.source "BtSettingsSection.java"

# interfaces
.implements Lcom/isaigu/gymapp/widget/XemsUi$OnToggle;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/BtSettingsSection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DwSmooth"
.end annotation


# instance fields
.field private final store:Lcom/isaigu/gymapp/bodytech/DwStore;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwStore;)V
    .registers 2

    .prologue
    .line 393
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 394
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/BtSettingsSection$DwSmooth;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    .line 395
    return-void
.end method


# virtual methods
.method public onToggle(Z)V
    .registers 3

    .prologue
    .line 399
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/BtSettingsSection$DwSmooth;->store:Lcom/isaigu/gymapp/bodytech/DwStore;

    invoke-virtual {v0, p1}, Lcom/isaigu/gymapp/bodytech/DwStore;->setSmooth(Z)V

    .line 400
    return-void
.end method
