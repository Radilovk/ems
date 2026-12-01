.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Host;
.super Landroid/app/Fragment;
.source "BluetensMusicPick.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Host"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 64
    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method done()V
    .registers 2

    .prologue
    .line 120
    :try_start_0
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Host;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/app/FragmentTransaction;->remove(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_10

    .line 123
    :goto_f
    return-void

    .line 121
    :catch_10
    move-exception v0

    goto :goto_f
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 11

    .prologue
    const/4 v1, 0x0

    .line 86
    invoke-super {p0, p1, p2, p3}, Landroid/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 87
    sget-object v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick;->pending:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Done;

    .line 88
    sput-object v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick;->pending:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Done;

    .line 90
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Host;->getActivity()Landroid/app/Activity;

    move-result-object v4

    .line 91
    const/16 v0, 0x4260

    if-ne p1, v0, :cond_4a

    const/4 v0, -0x1

    if-ne p2, v0, :cond_4a

    if-eqz p3, :cond_4a

    if-eqz v4, :cond_4a

    .line 93
    :try_start_17
    invoke-static {v4}, Lcom/isaigu/gymapp/dialog/MusicPlaylistStorage;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v5

    .line 94
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v6

    .line 95
    if-eqz v6, :cond_3a

    .line 96
    const/4 v0, 0x0

    move v2, v0

    :goto_23
    invoke-virtual {v6}, Landroid/content/ClipData;->getItemCount()I

    move-result v0

    if-ge v2, v0, :cond_47

    .line 97
    invoke-virtual {v6, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v0

    .line 98
    if-eqz v0, :cond_5c

    .line 99
    invoke-static {v4, p3, v0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick;->add(Landroid/app/Activity;Landroid/content/Intent;Landroid/net/Uri;Ljava/util/List;)V

    .line 96
    :goto_36
    add-int/lit8 v2, v2, 0x1

    move-object v1, v0

    goto :goto_23

    .line 103
    :cond_3a
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_47

    .line 104
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    .line 105
    invoke-static {v4, p3, v1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick;->add(Landroid/app/Activity;Landroid/content/Intent;Landroid/net/Uri;Ljava/util/List;)V

    .line 107
    :cond_47
    invoke-static {v4, v5}, Lcom/isaigu/gymapp/dialog/MusicPlaylistStorage;->save(Landroid/content/Context;Ljava/util/List;)V
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_4a} :catch_53

    .line 112
    :cond_4a
    :goto_4a
    if-eqz v3, :cond_4f

    .line 113
    invoke-interface {v3, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Done;->onAdded(Landroid/net/Uri;)V

    .line 115
    :cond_4f
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Host;->done()V

    .line 116
    return-void

    .line 108
    :catch_53
    move-exception v0

    .line 109
    const-string v2, "xems"

    const-string v4, "BluetensMusicPick.result"

    invoke-static {v2, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4a

    :cond_5c
    move-object v0, v1

    goto :goto_36
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 5

    .prologue
    .line 67
    invoke-super {p0, p1}, Landroid/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 68
    if-eqz p1, :cond_6

    .line 82
    :goto_5
    return-void

    .line 72
    :cond_6
    :try_start_6
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 73
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 74
    const-string v1, "audio/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 75
    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 76
    const/16 v1, 0x41

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 77
    const/16 v1, 0x4260

    invoke-virtual {p0, v0, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Host;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_27} :catch_28

    goto :goto_5

    .line 78
    :catch_28
    move-exception v0

    .line 79
    const-string v1, "xems"

    const-string v2, "BluetensMusicPick.start"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 80
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Host;->done()V

    goto :goto_5
.end method
