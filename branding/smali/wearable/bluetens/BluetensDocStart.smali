.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensDocStart;
.super Ljava/lang/Object;
.source "BluetensDocStart.java"


# static fields
.field static final FACTORY:Ljava/lang/String; = "org.chromium.support_lib_boundary.WebViewProviderFactoryBoundaryInterface"

.field static final GLUE:Ljava/lang/String; = "org.chromium.support_lib_glue.SupportLibReflectionUtil"

.field static final PROVIDER:Ljava/lang/String; = "org.chromium.support_lib_boundary.WebViewProviderBoundaryInterface"


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static add(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 14

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 23
    :try_start_2
    invoke-static {}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensDocStart;->loader()Ljava/lang/ClassLoader;

    move-result-object v7

    .line 24
    const-string v0, "org.chromium.support_lib_glue.SupportLibReflectionUtil"

    const/4 v1, 0x0

    invoke-static {v0, v1, v7}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "createWebViewProviderFactory"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 25
    instance-of v1, v0, Ljava/lang/reflect/InvocationHandler;

    if-nez v1, :cond_23

    .line 50
    :cond_22
    :goto_22
    return v4

    .line 28
    :cond_23
    check-cast v0, Ljava/lang/reflect/InvocationHandler;

    .line 29
    const-string v1, "org.chromium.support_lib_boundary.WebViewProviderFactoryBoundaryInterface"

    const/4 v2, 0x0

    invoke-static {v1, v2, v7}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v8

    .line 30
    const/4 v1, 0x0

    const-string v2, "getSupportedFeatures"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Class;

    invoke-virtual {v8, v2, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-interface {v0, v1, v2, v5}, Ljava/lang/reflect/InvocationHandler;->invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 32
    instance-of v2, v1, [Ljava/lang/String;

    if-eqz v2, :cond_ce

    .line 33
    check-cast v1, [Ljava/lang/String;

    array-length v9, v1

    move v6, v4

    move v5, v4

    :goto_46
    if-ge v6, v9, :cond_5c

    aget-object v2, v1, v6

    .line 34
    if-eqz v2, :cond_5a

    const-string v10, "DOCUMENT_START_SCRIPT"

    invoke-virtual {v2, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5a

    move v2, v3

    :goto_55
    or-int/2addr v5, v2

    .line 33
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    goto :goto_46

    :cond_5a
    move v2, v4

    .line 34
    goto :goto_55

    :cond_5c
    move v1, v5

    .line 37
    :goto_5d
    if-eqz v1, :cond_22

    .line 40
    const/4 v1, 0x0

    const-string v2, "createWebView"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v6, 0x0

    const-class v9, Landroid/webkit/WebView;

    aput-object v9, v5, v6

    invoke-virtual {v8, v2, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object p0, v5, v6

    invoke-interface {v0, v1, v2, v5}, Ljava/lang/reflect/InvocationHandler;->invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 41
    instance-of v1, v0, Ljava/lang/reflect/InvocationHandler;

    if-eqz v1, :cond_22

    .line 44
    const-string v1, "org.chromium.support_lib_boundary.WebViewProviderBoundaryInterface"

    const/4 v2, 0x0

    invoke-static {v1, v2, v7}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 45
    check-cast v0, Ljava/lang/reflect/InvocationHandler;

    const/4 v2, 0x0

    const-string v5, "addDocumentStartJavaScript"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    const-class v8, Ljava/lang/String;

    aput-object v8, v6, v7

    const/4 v7, 0x1

    const-class v8, [Ljava/lang/String;

    aput-object v8, v6, v7

    invoke-virtual {v1, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object p1, v5, v6

    const/4 v6, 0x1

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/String;

    const/4 v8, 0x0

    aput-object p2, v7, v8

    aput-object v7, v5, v6

    invoke-interface {v0, v2, v1, v5}, Ljava/lang/reflect/InvocationHandler;->invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ab
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_ab} :catch_b3

    move-result-object v0

    .line 47
    if-eqz v0, :cond_b1

    :goto_ae
    move v4, v3

    goto/16 :goto_22

    :cond_b1
    move v3, v4

    goto :goto_ae

    .line 48
    :catch_b3
    move-exception v0

    .line 49
    const-string v1, "xems"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "BluetensDocStart: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_22

    :cond_ce
    move v1, v4

    goto :goto_5d
.end method

.method static loader()Ljava/lang/ClassLoader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    .line 55
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_c

    .line 56
    invoke-static {}, Landroid/webkit/WebView;->getWebViewClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 59
    :goto_b
    return-object v0

    .line 58
    :cond_c
    const-string v0, "android.webkit.WebViewFactory"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getProvider"

    new-array v2, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 59
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    goto :goto_b
.end method
