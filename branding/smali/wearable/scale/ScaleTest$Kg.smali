.class final Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Kg;
.super Ljava/lang/Object;
.source "ScaleTest.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/ScaleTest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Kg"
.end annotation


# instance fields
.field final d:D

.field final p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;D)V
    .registers 4

    .prologue
    .line 531
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 532
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Kg;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    .line 533
    iput-wide p2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Kg;->d:D

    .line 534
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 10

    .prologue
    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    .line 538
    invoke-static {p1}, Lcom/isaigu/gymapp/widget/XemsUi;->haptic(Landroid/view/View;)V

    .line 539
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Kg;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest;->tags(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "clothesKg"

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    iget-wide v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Kg;->d:D

    add-double/2addr v0, v2

    .line 540
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Kg;->p:Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;

    const-string v3, "clothesKg"

    const-wide/16 v4, 0x0

    mul-double/2addr v0, v6

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-double v0, v0

    div-double/2addr v0, v6

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lcom/isaigu/gymapp/wearable/scale/ScaleTest$Panel;->change(Ljava/lang/String;Ljava/lang/Object;)V

    .line 541
    return-void
.end method
