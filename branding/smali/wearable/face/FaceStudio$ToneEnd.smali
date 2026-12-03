.class final Lcom/isaigu/gymapp/wearable/face/FaceStudio$ToneEnd;
.super Ljava/lang/Object;
.source "FaceStudio.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/face/FaceStudio;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ToneEnd"
.end annotation


# instance fields
.field private final g:Landroid/media/ToneGenerator;


# direct methods
.method constructor <init>(Landroid/media/ToneGenerator;)V
    .registers 2

    .prologue
    .line 1258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1259
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$ToneEnd;->g:Landroid/media/ToneGenerator;

    .line 1260
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1265
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$ToneEnd;->g:Landroid/media/ToneGenerator;

    invoke-virtual {v0}, Landroid/media/ToneGenerator;->release()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_6

    .line 1269
    :goto_5
    return-void

    .line 1266
    :catch_6
    move-exception v0

    .line 1267
    const-string v1, "FaceStudio.toneEnd"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5
.end method
