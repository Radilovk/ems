.class final Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;
.super Ljava/lang/Object;
.source "BluetensVideo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Tex;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Click;,
        Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Gone;
    }
.end annotation


# instance fields
.field final bySt:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/graphics/SurfaceTexture;",
            "Landroid/view/Surface;",
            ">;"
        }
    .end annotation
.end field

.field fPads:Landroid/widget/TextView;

.field fPause:Landroid/widget/TextView;

.field full:Landroid/app/Dialog;

.field final live:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/view/Surface;",
            ">;"
        }
    .end annotation
.end field

.field final m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

.field final views:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/graphics/SurfaceTexture;",
            "Landroid/view/TextureView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;)V
    .registers 3

    .prologue
    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->live:Ljava/util/List;

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->bySt:Ljava/util/Map;

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->views:Ljava/util/Map;

    .line 42
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    .line 43
    return-void
.end method


# virtual methods
.method available(Landroid/view/TextureView;Landroid/graphics/SurfaceTexture;)V
    .registers 5

    .prologue
    .line 57
    new-instance v0, Landroid/view/Surface;

    invoke-direct {v0, p2}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 58
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->bySt:Ljava/util/Map;

    invoke-interface {v1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->views:Ljava/util/Map;

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->live:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->surfaceChanged()V

    .line 62
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fit(Landroid/view/TextureView;)V

    .line 63
    return-void
.end method

.method click(I)V
    .registers 3

    .prologue
    .line 202
    if-nez p1, :cond_8

    .line 203
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->pauseOrResume()V

    .line 207
    :goto_7
    return-void

    .line 205
    :cond_8
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->closeFull()V

    goto :goto_7
.end method

.method closeFull()V
    .registers 2

    .prologue
    .line 167
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->full:Landroid/app/Dialog;

    .line 168
    if-eqz v0, :cond_7

    .line 170
    :try_start_4
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_7} :catch_8

    .line 174
    :cond_7
    :goto_7
    return-void

    .line 171
    :catch_8
    move-exception v0

    goto :goto_7
.end method

.method current()Landroid/view/Surface;
    .registers 3

    .prologue
    .line 46
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->live:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    :goto_9
    return-object v0

    :cond_a
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->live:Ljava/util/List;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->live:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Surface;

    goto :goto_9
.end method

.method destroyed(Landroid/graphics/SurfaceTexture;)V
    .registers 4

    .prologue
    .line 66
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->bySt:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Surface;

    .line 67
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->views:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    if-eqz v0, :cond_1c

    .line 69
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->live:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 70
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->surfaceChanged()V

    .line 71
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 73
    :cond_1c
    return-void
.end method

.method fit(Landroid/view/TextureView;)V
    .registers 11

    .prologue
    const/4 v3, 0x0

    const/high16 v8, 0x40000000    # 2.0f

    .line 83
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v2, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    .line 86
    :try_start_7
    instance-of v1, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;

    if-eqz v1, :cond_54

    .line 87
    move-object v0, v2

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;

    move-object v1, v0

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->videoWidth()I
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_12} :catch_2b

    move-result v4

    .line 88
    :try_start_13
    check-cast v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;

    invoke-virtual {v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Local;->videoHeight()I
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_18} :catch_51

    move-result v1

    move v2, v4

    .line 92
    :goto_1a
    invoke-virtual {p1}, Landroid/view/TextureView;->getWidth()I

    move-result v3

    .line 93
    invoke-virtual {p1}, Landroid/view/TextureView;->getHeight()I

    move-result v4

    .line 94
    if-lez v2, :cond_2a

    if-lez v1, :cond_2a

    if-lez v3, :cond_2a

    if-gtz v4, :cond_2f

    .line 103
    :cond_2a
    :goto_2a
    return-void

    .line 90
    :catch_2b
    move-exception v1

    move v2, v3

    :goto_2d
    move v1, v3

    goto :goto_1a

    .line 97
    :cond_2f
    int-to-float v5, v3

    int-to-float v6, v2

    div-float/2addr v5, v6

    int-to-float v6, v4

    int-to-float v7, v1

    div-float/2addr v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 98
    int-to-float v2, v2

    mul-float/2addr v2, v5

    int-to-float v6, v3

    div-float/2addr v2, v6

    .line 99
    int-to-float v1, v1

    mul-float/2addr v1, v5

    int-to-float v5, v4

    div-float/2addr v1, v5

    .line 100
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 101
    int-to-float v3, v3

    div-float/2addr v3, v8

    int-to-float v4, v4

    div-float/2addr v4, v8

    invoke-virtual {v5, v2, v1, v3, v4}, Landroid/graphics/Matrix;->setScale(FFFF)V

    .line 102
    invoke-virtual {p1, v5}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    goto :goto_2a

    .line 90
    :catch_51
    move-exception v1

    move v2, v4

    goto :goto_2d

    :cond_54
    move v1, v3

    move v2, v3

    goto :goto_1a
.end method

.method fitAll()V
    .registers 3

    .prologue
    .line 77
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->views:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    .line 78
    invoke-virtual {p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fit(Landroid/view/TextureView;)V

    goto :goto_a

    .line 80
    :cond_1a
    return-void
.end method

.method openFull()V
    .registers 14

    .prologue
    const/high16 v12, 0x41200000    # 10.0f

    const/16 v11, 0x34

    const/4 v10, 0x1

    const/4 v9, -0x1

    const/4 v8, -0x2

    .line 108
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->full:Landroid/app/Dialog;

    if-eqz v0, :cond_c

    .line 164
    :goto_b
    return-void

    .line 111
    :cond_c
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    .line 112
    new-instance v1, Landroid/app/Dialog;

    const v2, 0x103000a

    invoke-direct {v1, v0, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 113
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 114
    const/high16 v3, -0x1000000

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 115
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 117
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->player:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia;

    instance-of v4, v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMedia$Tube;

    if-eqz v4, :cond_13e

    .line 118
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    invoke-virtual {v4}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tube()Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensTube;->attach(Landroid/view/ViewGroup;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    :goto_3a
    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 123
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 124
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v0, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 125
    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 126
    const/high16 v4, -0x67000000

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 127
    const-string v4, ""

    const/4 v5, 0x2

    invoke-static {v0, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fPause:Landroid/widget/TextView;

    .line 128
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fPause:Landroid/widget/TextView;

    new-instance v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Click;

    const/4 v6, 0x0

    invoke-direct {v5, p0, v6}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Click;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;I)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    iget-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fPause:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x432a0000    # 170.0f

    invoke-static {v0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x42500000    # 52.0f

    invoke-static {v0, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    const-string v4, "\u0412\u0441\u0438\u0447\u043a\u0438"

    const-string v5, "All"

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41800000    # 16.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v4, v5, v6, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 131
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 133
    const/high16 v6, 0x41c00000    # 24.0f

    invoke-static {v0, v6}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 134
    invoke-static {v0, v12}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 135
    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    const-string v4, "\u2212"

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v4, v5, v6, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v4

    .line 137
    const-string v5, "+"

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v5, v6, v7, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v5

    .line 138
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-direct {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V

    invoke-static {v4, v6, v9}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 139
    new-instance v6, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v7, v7, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    invoke-direct {v6, v7}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$StepAll;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;)V

    invoke-static {v5, v6, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->repeatOnHold(Landroid/view/View;Lcom/isaigu/gymapp/widget/XemsUi$OnStep;I)V

    .line 140
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 141
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 143
    invoke-static {v0, v12}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 144
    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    const-string v4, ""

    const/high16 v5, 0x41900000    # 18.0f

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v4, v5, v6, v10}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fPads:Landroid/widget/TextView;

    .line 146
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 147
    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {v0, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 148
    iget-object v5, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fPads:Landroid/widget/TextView;

    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    const-string v4, "\u2715"

    sget v5, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    sget v6, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v0, v4, v5, v6, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 150
    new-instance v4, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Click;

    invoke-direct {v4, p0, v10}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Click;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;I)V

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 152
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x50

    invoke-direct {v0, v9, v8, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 154
    invoke-virtual {v2, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 156
    new-instance v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Gone;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Gone;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;)V

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 157
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 158
    if-eqz v0, :cond_134

    .line 159
    const/16 v2, 0x80

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 161
    :cond_134
    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->full:Landroid/app/Dialog;

    .line 162
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->renderFull()V

    .line 163
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    goto/16 :goto_b

    .line 120
    :cond_13e
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->view()Landroid/view/TextureView;

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_3a
.end method

.method renderFull()V
    .registers 7

    .prologue
    .line 178
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->full:Landroid/app/Dialog;

    if-nez v0, :cond_5

    .line 199
    :cond_4
    :goto_4
    return-void

    .line 181
    :cond_5
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fPause:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-boolean v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->paused:Z

    if-eqz v0, :cond_82

    const-string v0, "\u25b6  \u041f\u0440\u043e\u0434\u044a\u043b\u0436\u0438"

    const-string v2, "\u25b6  Resume"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_15
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 183
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fPause:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    invoke-virtual {v1}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->canPause()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 184
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fPause:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->canPause()Z

    move-result v0

    if-eqz v0, :cond_8b

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_2f
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 185
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 186
    const/4 v0, 0x0

    .line 187
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->pads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v1, v0

    :cond_43
    :goto_43
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_92

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;

    .line 188
    add-int/lit8 v1, v1, 0x1

    .line 189
    iget-object v2, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget-boolean v2, v2, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->running:Z

    if-eqz v2, :cond_43

    .line 190
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_8f

    const-string v2, "    "

    :goto_61
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ": "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->link:Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;

    iget-object v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensLink;->shell:Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;

    iget v5, v5, Lcom/isaigu/gymapp/wearable/bluetens/BluetensShell;->strength:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 191
    iget v0, v0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Pad;->ceiling:I

    if-lez v0, :cond_43

    .line 192
    const-string v0, " \ud83d\udd12"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_43

    .line 182
    :cond_82
    const-string v0, "\u23f8  \u041f\u0430\u0443\u0437\u0430"

    const-string v2, "\u23f8  Pause"

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    .line 184
    :cond_8b
    const v0, 0x3ecccccd    # 0.4f

    goto :goto_2f

    .line 190
    :cond_8f
    const-string v2, ""

    goto :goto_61

    .line 196
    :cond_92
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fPads:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 197
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->fPads:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_4
.end method

.method view()Landroid/view/TextureView;
    .registers 3

    .prologue
    .line 51
    new-instance v0, Landroid/view/TextureView;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;->m:Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensMusicTab;->v:Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensScreen$Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    .line 52
    new-instance v1, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Tex;

    invoke-direct {v1, p0, v0}, Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo$Tex;-><init>(Lcom/isaigu/gymapp/wearable/bluetens/BluetensVideo;Landroid/view/TextureView;)V

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 53
    return-object v0
.end method
