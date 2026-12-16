.class public final Lcom/isaigu/gymapp/widget/XemsPhoneActivity$Day;
.super Ljava/lang/Object;
.source "XemsPhoneActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/widget/XemsPhoneActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Day"
.end annotation


# instance fields
.field public checkin:Z

.field public final hints:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public line:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/widget/XemsPhoneActivity$Day;->hints:Ljava/util/Set;

    .line 36
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/widget/XemsPhoneActivity$Day;->line:Ljava/lang/String;

    return-void
.end method
