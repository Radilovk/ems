.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$CopyText;
.super Ljava/lang/Object;
.source "BluetensScreen.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CopyText"
.end annotation


# instance fields
.field final text:Ljava/lang/String;

.field final v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 1854
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1855
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$CopyText;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    .line 1856
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$CopyText;->text:Ljava/lang/String;

    .line 1857
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 1862
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$CopyText;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1864
    const-string v1, "XEMS Bluetens"

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$CopyText;->text:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1865
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$CopyText;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    const-string v1, "\u2713 \u041a\u043e\u043f\u0438\u0440\u0430\u043d\u043e \u2014 \u0438\u0437\u043f\u0440\u0430\u0442\u0438 \u0433\u043e."

    const-string v2, "\u2713 Copied \u2014 send it."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->hintText:Ljava/lang/String;

    .line 1866
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$CopyText;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->render()V
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_28} :catch_29

    .line 1869
    :goto_28
    return-void

    .line 1867
    :catch_29
    move-exception v0

    goto :goto_28
.end method
