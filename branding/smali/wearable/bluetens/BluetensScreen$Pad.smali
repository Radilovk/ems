.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;
.super Ljava/lang/Object;
.source "BluetensScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pad"
.end annotation


# instance fields
.field battery:Landroid/widget/TextView;

.field card:Landroid/widget/LinearLayout;

.field ceiling:I

.field control:Landroid/widget/LinearLayout;

.field hideWarn:Ljava/lang/Runnable;

.field link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

.field lock:Landroid/widget/TextView;

.field minus:Landroid/widget/TextView;

.field name:Landroid/widget/TextView;

.field pBadge:Landroid/widget/TextView;

.field pControl:Landroid/view/View;

.field pLock:Landroid/widget/TextView;

.field pName:Landroid/widget/TextView;

.field pStatus:Landroid/widget/TextView;

.field pValue:Landroid/widget/TextView;

.field plus:Landroid/widget/TextView;

.field prow:Landroid/widget/LinearLayout;

.field rampTo:I

.field status:Landroid/widget/TextView;

.field value:Landroid/widget/TextView;

.field warn:Landroid/widget/TextView;


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
