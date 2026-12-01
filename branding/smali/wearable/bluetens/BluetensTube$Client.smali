.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;
.super Landroid/webkit/WebViewClient;
.source "BluetensTube.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Client"
.end annotation


# instance fields
.field final t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V
    .registers 2

    .prologue
    .line 430
    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    .line 431
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    .line 432
    return-void
.end method

.method static blocked(Landroid/net/Uri;)Z
    .registers 5

    .prologue
    const/4 v1, 0x1

    .line 446
    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    .line 447
    :goto_b
    const-string v2, "https"

    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1b

    .line 450
    :goto_17
    return v1

    .line 446
    :cond_18
    const-string v0, ""

    goto :goto_b

    .line 450
    :cond_1b
    const-string v2, "m.youtube.com"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4e

    const-string v2, "www.youtube.com"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4e

    const-string v2, "youtube.com"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4e

    const-string v2, ".youtube.com"

    .line 451
    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4e

    const-string v2, "consent.google.com"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4e

    const-string v2, "accounts.google.com"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4e

    move v0, v1

    :goto_4c
    move v1, v0

    .line 450
    goto :goto_17

    .line 451
    :cond_4e
    const/4 v0, 0x0

    goto :goto_4c
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 466
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 467
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->docStart:Z

    if-nez v1, :cond_28

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->script:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_28

    const-string v1, "m.youtube.com"

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 468
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->script:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 470
    :cond_28
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .registers 8

    .prologue
    .line 456
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 457
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_49

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    const-string v3, "consent."

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_49

    const/4 v0, 0x1

    :goto_19
    iput-boolean v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->consent:Z

    .line 458
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->docStart:Z

    if-nez v0, :cond_3f

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->script:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3f

    const-string v0, "m.youtube.com"

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 459
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->script:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 461
    :cond_3f
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->l:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-interface {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;->onTube(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V

    .line 462
    return-void

    .line 457
    :cond_49
    const/4 v0, 0x0

    goto :goto_19
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .registers 4

    .prologue
    .line 436
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->blocked(Landroid/net/Uri;)Z

    move-result v0

    return v0
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 4

    .prologue
    .line 442
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->blocked(Landroid/net/Uri;)Z

    move-result v0

    return v0
.end method
