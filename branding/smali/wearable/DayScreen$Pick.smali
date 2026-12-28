.class final Lcom/isaigu/gymapp/wearable/DayScreen$Pick;
.super Ljava/lang/Object;
.source "DayScreen.java"

# interfaces
.implements Lcom/isaigu/gymapp/widget/XemsUi$OnToggle;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/DayScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pick"
.end annotation


# instance fields
.field private final k:I

.field private final s:Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;I)V
    .registers 3

    .prologue
    .line 514
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 515
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Pick;->s:Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;

    .line 516
    iput p2, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Pick;->k:I

    .line 517
    return-void
.end method


# virtual methods
.method public onToggle(Z)V
    .registers 4

    .prologue
    .line 521
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Pick;->s:Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->pick:[Z

    iget v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Pick;->k:I

    aput-boolean p1, v0, v1

    .line 522
    return-void
.end method
