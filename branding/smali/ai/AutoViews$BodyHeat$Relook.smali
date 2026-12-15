.class final Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Relook;
.super Ljava/lang/Object;
.source "AutoViews.java"

# interfaces
.implements Lcom/isaigu/gymapp/bodytech/FigureLook$OnLook;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Relook"
.end annotation


# instance fields
.field private final b:Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;)V
    .registers 2

    .prologue
    .line 787
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 788
    iput-object p1, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Relook;->b:Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;

    .line 789
    return-void
.end method


# virtual methods
.method public onLook(I)V
    .registers 3

    .prologue
    .line 793
    iget-object v0, p0, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat$Relook;->b:Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/ai/AutoViews$BodyHeat;->relook()V

    .line 794
    return-void
.end method
