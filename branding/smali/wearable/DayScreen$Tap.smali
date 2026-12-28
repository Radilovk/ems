.class final Lcom/isaigu/gymapp/wearable/DayScreen$Tap;
.super Ljava/lang/Object;
.source "DayScreen.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/DayScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Tap"
.end annotation


# static fields
.field static final APPLY:I = 0x0

.field static final SUIT:I = 0x2

.field static final UNDO:I = 0x1


# instance fields
.field private final it:Lcom/isaigu/gymapp/train/model/TrainItem;

.field private final s:Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;

.field private final what:I


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;Lcom/isaigu/gymapp/train/model/TrainItem;I)V
    .registers 4

    .prologue
    .line 531
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 532
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;->s:Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;

    .line 533
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;->it:Lcom/isaigu/gymapp/train/model/TrainItem;

    .line 534
    iput p3, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;->what:I

    .line 535
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 539
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 541
    :try_start_3
    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;->what:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_19

    .line 542
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;->s:Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;->s:Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->u:Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/QuickStart;->start(Landroid/app/Activity;Lcom/isaigu/gymapp/bean/TrainUser;)V
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_13} :catch_2b

    .line 554
    :goto_13
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;->s:Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->rebuild()V

    .line 555
    :goto_18
    return-void

    .line 543
    :cond_19
    :try_start_19
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;->it:Lcom/isaigu/gymapp/train/model/TrainItem;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;->s:Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->u:Lcom/isaigu/gymapp/bean/TrainUser;

    invoke-static {v1}, Lcom/isaigu/gymapp/wearable/DayScreen;->row(Lcom/isaigu/gymapp/bean/TrainUser;)Lcom/isaigu/gymapp/train/model/TrainItem;

    move-result-object v1

    if-eq v0, v1, :cond_32

    .line 544
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;->s:Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->rebuild()V
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_19 .. :try_end_2a} :catch_2b

    goto :goto_18

    .line 551
    :catch_2b
    move-exception v0

    .line 552
    const-string v1, "DayScreen.tap"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_13

    .line 546
    :cond_32
    :try_start_32
    iget v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;->what:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3d

    .line 547
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;->it:Lcom/isaigu/gymapp/train/model/TrainItem;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/DayAdapt;->undo(Lcom/isaigu/gymapp/train/model/TrainItem;)V

    goto :goto_13

    .line 549
    :cond_3d
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;->it:Lcom/isaigu/gymapp/train/model/TrainItem;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;->s:Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->to:[I

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/DayScreen$Tap;->s:Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/DayScreen$Sheet;->pick:[Z

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/wearable/DayAdapt;->apply(Lcom/isaigu/gymapp/train/model/TrainItem;[I[Z)V
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_32 .. :try_end_4a} :catch_2b

    goto :goto_13
.end method
