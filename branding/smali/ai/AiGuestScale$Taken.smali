.class final Lcom/isaigu/gymapp/ai/AiGuestScale$Taken;
.super Ljava/lang/Object;
.source "AiGuestScale.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/ai/AiGuestScale;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Taken"
.end annotation


# instance fields
.field final c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .prologue
    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    iput-object p1, p0, Lcom/isaigu/gymapp/ai/AiGuestScale$Taken;->c:Landroid/content/Context;

    .line 82
    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 86
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AiGuestScale$Taken;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/isaigu/gymapp/ai/AiGuestScale;->take(Landroid/content/Context;)V

    .line 87
    return-void
.end method
