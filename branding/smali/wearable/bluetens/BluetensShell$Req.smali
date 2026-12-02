.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;
.super Ljava/lang/Object;
.source "BluetensShell.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Req"
.end annotation


# instance fields
.field cleaned:Z

.field final cmd:Ljava/lang/String;

.field content:[B

.field file:Ljava/lang/String;

.field final kind:I

.field md5:Ljava/lang/String;

.field final names:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field retried:Z

.field sent:Z

.field swap:Z

.field then:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;

.field value:I


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .registers 4

    .prologue
    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 165
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->names:Ljava/util/List;

    .line 174
    iput p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->kind:I

    .line 175
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell$Req;->cmd:Ljava/lang/String;

    .line 176
    return-void
.end method
