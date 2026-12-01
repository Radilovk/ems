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
    .line 75
    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method done()V
    .registers 2

    .prologue
    .line 137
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

    .line 140
    :goto_f
    return-void

    .line 138
    :catch_10
    move-exception v0

    goto :goto_f
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 11

    .prologue
    const/4 v1, 0x0

    const/16 v6, 0x4260

    const/4 v0, 0x0

    const/4 v5, -0x1

    .line 98
    invoke-super {p0, p1, p2, p3}, Landroid/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 99
    sget-object v3, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick;->pending:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Done;

    .line 100
    sput-object v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick;->pending:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Done;

    .line 102
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Host;->getActivity()Landroid/app/Activity;

    move-result-object v4

    .line 103
    if-ne p1, v6, :cond_47

    if-ne p2, v5, :cond_47

    if-eqz p3, :cond_47

    if-eqz v4, :cond_47

    sget-boolean v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick;->one:Z

    if-eqz v2, :cond_47

    .line 104
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    .line 105
    if-nez v1, :cond_3e

    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v2

    if-eqz v2, :cond_3e

    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    if-lez v2, :cond_3e

    .line 106
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v1

    .line 129
    :cond_3e
    :goto_3e
    if-eqz v3, :cond_43

    .line 130
    invoke-interface {v3, v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Done;->onAdded(Landroid/net/Uri;)V

    .line 132
    :cond_43
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Host;->done()V

    .line 133
    return-void

    .line 108
    :cond_47
    if-ne p1, v6, :cond_3e

    if-ne p2, v5, :cond_3e

    if-eqz p3, :cond_3e

    if-eqz v4, :cond_3e

    .line 110
    :try_start_4f
    invoke-static {v4}, Lcom/isaigu/gymapp/dialog/MusicPlaylistStorage;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v5

    .line 111
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v6

    .line 112
    if-eqz v6, :cond_71

    move v2, v0

    .line 113
    :goto_5a
    invoke-virtual {v6}, Landroid/content/ClipData;->getItemCount()I

    move-result v0

    if-ge v2, v0, :cond_7e

    .line 114
    invoke-virtual {v6, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v0

    .line 115
    if-eqz v0, :cond_8b

    .line 116
    invoke-static {v4, p3, v0, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick;->add(Landroid/app/Activity;Landroid/content/Intent;Landroid/net/Uri;Ljava/util/List;)V

    .line 113
    :goto_6d
    add-int/lit8 v2, v2, 0x1

    move-object v1, v0

    goto :goto_5a

    .line 120
    :cond_71
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_7e

    .line 121
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    .line 122
    invoke-static {v4, p3, v1, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick;->add(Landroid/app/Activity;Landroid/content/Intent;Landroid/net/Uri;Ljava/util/List;)V

    .line 124
    :cond_7e
    invoke-static {v4, v5}, Lcom/isaigu/gymapp/dialog/MusicPlaylistStorage;->save(Landroid/content/Context;Ljava/util/List;)V
    :try_end_81
    .catch Ljava/lang/Throwable; {:try_start_4f .. :try_end_81} :catch_82

    goto :goto_3e

    .line 125
    :catch_82
    move-exception v0

    .line 126
    const-string v2, "xems"

    const-string v4, "BluetensMusicPick.result"

    invoke-static {v2, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3e

    :cond_8b
    move-object v0, v1

    goto :goto_6d
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 9

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 78
    invoke-super {p0, p1}, Landroid/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 79
    if-eqz p1, :cond_8

    .line 94
    :goto_7
    return-void

    .line 83
    :cond_8
    :try_start_8
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 84
    const-string v3, "android.intent.category.OPENABLE"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 85
    const-string v3, "*/*"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 86
    const-string v3, "android.intent.extra.MIME_TYPES"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "audio/*"

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-string v6, "video/*"

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 87
    const-string v3, "android.intent.extra.ALLOW_MULTIPLE"

    sget-boolean v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick;->one:Z

    if-nez v4, :cond_4b

    :goto_31
    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 88
    const/16 v0, 0x41

    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 89
    const/16 v0, 0x4260

    invoke-virtual {p0, v2, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Host;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_3e} :catch_3f

    goto :goto_7

    .line 90
    :catch_3f
    move-exception v0

    .line 91
    const-string v1, "xems"

    const-string v2, "BluetensMusicPick.start"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 92
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Host;->done()V

    goto :goto_7

    :cond_4b
    move v0, v1

    .line 87
    goto :goto_31
.end method
