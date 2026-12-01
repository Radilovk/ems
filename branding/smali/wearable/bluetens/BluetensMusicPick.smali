.class public final Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick;
.super Ljava/lang/Object;
.source "BluetensMusicPick.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Done;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Host;
    }
.end annotation


# static fields
.field static final REQ:I = 0x4260

.field static final TAG:Ljava/lang/String; = "xems_bluetens_music_pick"

.field static pending:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Done;


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static add(Landroid/app/Activity;Landroid/content/Intent;Landroid/net/Uri;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/content/Intent;",
            "Landroid/net/Uri;",
            "Ljava/util/List",
            "<",
            "Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 50
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result v0

    and-int/lit8 v0, v0, 0x1

    .line 51
    if-eqz v0, :cond_f

    .line 52
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p2, v0}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_35

    .line 56
    :cond_f
    :goto_f
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;

    .line 57
    iget-object v0, v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;->uri:Landroid/net/Uri;

    invoke-virtual {p2, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 62
    :goto_27
    return-void

    .line 61
    :cond_28
    new-instance v0, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;

    invoke-static {p0, p2}, Lcom/isaigu/gymapp/dialog/MusicTrackLabel;->resolve(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p2, v1}, Lcom/isaigu/gymapp/dialog/MusicPlaylistEntry;-><init>(Landroid/net/Uri;Ljava/lang/String;)V

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_27

    .line 54
    :catch_35
    move-exception v0

    goto :goto_f
.end method

.method public static pick(Landroid/app/Activity;Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Done;)V
    .registers 6

    .prologue
    .line 34
    :try_start_0
    sput-object p1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick;->pending:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Done;

    .line 35
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    .line 36
    const-string v1, "xems_bluetens_music_pick"

    invoke-virtual {v0, v1}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v1

    .line 37
    if-eqz v1, :cond_1c

    .line 38
    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/FragmentTransaction;->remove(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    .line 39
    invoke-virtual {v0}, Landroid/app/FragmentManager;->executePendingTransactions()Z

    .line 41
    :cond_1c
    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v1

    new-instance v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Host;

    invoke-direct {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicPick$Host;-><init>()V

    const-string v3, "xems_bluetens_music_pick"

    invoke-virtual {v1, v2, v3}, Landroid/app/FragmentTransaction;->add(Landroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    .line 42
    invoke-virtual {v0}, Landroid/app/FragmentManager;->executePendingTransactions()Z
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_31} :catch_32

    .line 46
    :goto_31
    return-void

    .line 43
    :catch_32
    move-exception v0

    .line 44
    const-string v1, "xems"

    const-string v2, "BluetensMusicPick.pick"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_31
.end method
