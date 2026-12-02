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
    .line 466
    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    .line 467
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    .line 468
    return-void
.end method

.method static blocked(Landroid/net/Uri;)Z
    .registers 5

    .prologue
    const/4 v1, 0x1

    .line 482
    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    .line 483
    :goto_b
    const-string v2, "https"

    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1b

    .line 486
    :goto_17
    return v1

    .line 482
    :cond_18
    const-string v0, ""

    goto :goto_b

    .line 486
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

    .line 487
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

    .line 486
    goto :goto_17

    .line 487
    :cond_4e
    const/4 v0, 0x0

    goto :goto_4c
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 503
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 504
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

    .line 505
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->script:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 507
    :cond_28
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .registers 8

    .prologue
    .line 492
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 493
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iput-object p2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->url:Ljava/lang/String;

    .line 494
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4d

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    const-string v3, "consent."

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4d

    const/4 v0, 0x1

    :goto_1d
    iput-boolean v0, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->consent:Z

    .line 495
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->docStart:Z

    if-nez v0, :cond_43

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->script:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_43

    const-string v0, "m.youtube.com"

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 496
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->script:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 498
    :cond_43
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->l:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->t:Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    invoke-interface {v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Listener;->onTube(Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;)V

    .line 499
    return-void

    .line 494
    :cond_4d
    const/4 v0, 0x0

    goto :goto_1d
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .registers 4

    .prologue
    .line 472
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->blocked(Landroid/net/Uri;)Z

    move-result v0

    return v0
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 4

    .prologue
    .line 478
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube$Client;->blocked(Landroid/net/Uri;)Z

    move-result v0

    return v0
.end method
