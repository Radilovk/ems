.class final Lcom/isaigu/gymapp/bodytech/DwDevices;
.super Ljava/lang/Object;
.source "DwDevices.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/isaigu/gymapp/bodytech/DwDevices$Start;,
        Lcom/isaigu/gymapp/bodytech/DwDevices$Again;,
        Lcom/isaigu/gymapp/bodytech/DwDevices$Gone;,
        Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;,
        Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;,
        Lcom/isaigu/gymapp/bodytech/DwDevices$Over;,
        Lcom/isaigu/gymapp/bodytech/DwDevices$Pick;,
        Lcom/isaigu/gymapp/bodytech/DwDevices$Found;
    }
.end annotation


# static fields
.field static final SCAN_MS:J = 0x3a98L


# instance fields
.field final a:Landroid/app/Activity;

.field cb:Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;

.field closed:Z

.field connecting:Ljava/lang/String;

.field list:Landroid/widget/LinearLayout;

.field final macs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final main:Landroid/os/Handler;

.field final names:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final rssi:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final s:Lcom/isaigu/gymapp/bodytech/DwScreen;

.field scanner:Landroid/bluetooth/le/BluetoothLeScanner;

.field sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

.field state:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V
    .registers 4

    .prologue
    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->main:Landroid/os/Handler;

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->macs:Ljava/util/List;

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->names:Ljava/util/List;

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->rssi:Ljava/util/List;

    .line 50
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->s:Lcom/isaigu/gymapp/bodytech/DwScreen;

    .line 51
    iget-object v0, p1, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    .line 52
    return-void
.end method

.method static bars(Ljava/lang/Integer;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 163
    if-nez p0, :cond_b

    const/16 v0, -0x64

    .line 164
    :goto_4
    const/16 v1, -0x3c

    if-lt v0, v1, :cond_10

    const-string v0, "\u0441\u0438\u043b\u0435\u043d \u0441\u0438\u0433\u043d\u0430\u043b"

    :goto_a
    return-object v0

    .line 163
    :cond_b
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_4

    .line 164
    :cond_10
    const/16 v1, -0x4b

    if-lt v0, v1, :cond_17

    const-string v0, "\u0441\u0440\u0435\u0434\u0435\u043d \u0441\u0438\u0433\u043d\u0430\u043b"

    goto :goto_a

    :cond_17
    const-string v0, "\u0441\u043b\u0430\u0431 \u0441\u0438\u0433\u043d\u0430\u043b"

    goto :goto_a
.end method

.method static open(Lcom/isaigu/gymapp/bodytech/DwScreen;)V
    .registers 4

    .prologue
    .line 56
    :try_start_0
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwDevices;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwDevices;-><init>(Lcom/isaigu/gymapp/bodytech/DwScreen;)V

    .line 57
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen;->a:Landroid/app/Activity;

    new-instance v2, Lcom/isaigu/gymapp/bodytech/DwDevices$Start;

    invoke-direct {v2, v0}, Lcom/isaigu/gymapp/bodytech/DwDevices$Start;-><init>(Lcom/isaigu/gymapp/bodytech/DwDevices;)V

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/WearableBlePermissions;->ensureConnectPermission(Landroid/app/Activity;Ljava/lang/Runnable;)V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_10

    .line 61
    :goto_f
    return-void

    .line 58
    :catch_10
    move-exception v0

    .line 59
    const-string v1, "DwDevices.open"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_f
.end method


# virtual methods
.method dismiss()V
    .registers 2

    .prologue
    .line 181
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7} :catch_8

    .line 184
    :goto_7
    return-void

    .line 182
    :catch_8
    move-exception v0

    goto :goto_7
.end method

.method fill()V
    .registers 16

    .prologue
    const/4 v14, 0x1

    const/high16 v13, 0x41800000    # 16.0f

    const/high16 v12, 0x41400000    # 12.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    .line 140
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 141
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/bodytech/BtBridge;->connectedMac(Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object v5

    move v2, v3

    .line 142
    :goto_14
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->macs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_123

    .line 143
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->macs:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 144
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 145
    const/16 v1, 0x10

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 146
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    invoke-static {v1, v13}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    invoke-static {v4, v12}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    invoke-static {v7, v13}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    invoke-static {v8, v12}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v6, v1, v4, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 147
    sget v1, Lcom/isaigu/gymapp/widget/XemsUi;->SURFACE:I

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v4, v7}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    sget v7, Lcom/isaigu/gymapp/widget/XemsUi;->STROKE:I

    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    invoke-static {v8, v11}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v1, v4, v7, v8}, Lcom/isaigu/gymapp/widget/XemsUi;->rounded(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 148
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 149
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->names:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/high16 v8, 0x41880000    # 17.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->TEXT:I

    invoke-static {v7, v1, v8, v9, v14}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 150
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x5

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 151
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    invoke-static {v7, v0}, Lcom/isaigu/gymapp/bodytech/BtBridge;->approved(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    .line 152
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u2026"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    if-eqz v7, :cond_10d

    const-string v1, " \u00b7 \u043e\u0434\u043e\u0431\u0440\u0435\u043d\u043e \u043d\u0430 \u0442\u0430\u0431\u043b\u0435\u0442\u0430"

    :goto_a4
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " \u00b7 "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->rssi:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-static {v1}, Lcom/isaigu/gymapp/bodytech/DwDevices;->bars(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v7, 0x41500000    # 13.0f

    sget v9, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v8, v1, v7, v9, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v1, v3, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    invoke-virtual {v0, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_110

    const-string v1, "\u25cf \u0421\u0432\u044a\u0440\u0437\u0430\u043d\u043e"

    .line 156
    :goto_de
    iget-object v7, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    const/high16 v8, 0x41700000    # 15.0f

    invoke-virtual {v0, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_11e

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->GO_TEXT:I

    :goto_ea
    invoke-static {v7, v1, v8, v4, v14}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 157
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwDevices$Pick;

    invoke-direct {v1, p0, v0}, Lcom/isaigu/gymapp/bodytech/DwDevices$Pick;-><init>(Lcom/isaigu/gymapp/bodytech/DwDevices;Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->list:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    if-lez v2, :cond_121

    const/16 v0, 0x8

    :goto_101
    invoke-static {v4, v0}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto/16 :goto_14

    .line 152
    :cond_10d
    const-string v1, ""

    goto :goto_a4

    .line 155
    :cond_110
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->connecting:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11b

    const-string v1, "\u0421\u0432\u044a\u0440\u0437\u0432\u0430\u043c\u2026"

    goto :goto_de

    :cond_11b
    const-string v1, "\u0421\u0432\u044a\u0440\u0436\u0438"

    goto :goto_de

    .line 156
    :cond_11e
    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->ACCENT:I

    goto :goto_ea

    :cond_121
    move v0, v3

    .line 158
    goto :goto_101

    .line 160
    :cond_123
    return-void
.end method

.method found(Ljava/lang/String;Ljava/lang/String;I[B)V
    .registers 8

    .prologue
    .line 123
    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->closed:Z

    if-nez v0, :cond_6

    if-nez p1, :cond_7

    .line 137
    :cond_6
    :goto_6
    return-void

    .line 124
    :cond_7
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    .line 125
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/bodytech/BtBridge;->approved(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    .line 126
    if-eqz p4, :cond_1c

    const v0, 0xfe50

    invoke-static {p4, v0}, Lcom/isaigu/gymapp/bodytech/BtProto;->has16([BI)Z

    move-result v0

    if-nez v0, :cond_22

    :cond_1c
    invoke-static {p2}, Lcom/isaigu/gymapp/bodytech/BtProto;->nameIsBodytech(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5e

    :cond_22
    const/4 v0, 0x1

    .line 127
    :goto_23
    if-nez v2, :cond_2f

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/bodytech/BtBridge;->mayPair(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 128
    :cond_2f
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->macs:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 129
    if-gez v0, :cond_63

    .line 130
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->macs:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 131
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->names:Ljava/util/List;

    if-eqz p2, :cond_60

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_60

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_4e
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->rssi:Ljava/util/List;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 136
    :goto_5a
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwDevices;->fill()V

    goto :goto_6

    .line 126
    :cond_5e
    const/4 v0, 0x0

    goto :goto_23

    .line 131
    :cond_60
    const-string v0, "\u0423\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e"

    goto :goto_4e

    .line 134
    :cond_63
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->rssi:Ljava/util/List;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_5a
.end method

.method pick(Ljava/lang/String;)V
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 168
    invoke-static {v0, v0}, Lcom/isaigu/gymapp/bodytech/BtBridge;->connectedMac(Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 169
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwDevices;->dismiss()V

    .line 177
    :goto_e
    return-void

    .line 172
    :cond_f
    iput-object p1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->connecting:Ljava/lang/String;

    .line 173
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwDevices;->stopScan()V

    .line 174
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->state:Landroid/widget/TextView;

    const-string v1, "\u0421\u0432\u044a\u0440\u0437\u0432\u0430\u043c\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 175
    invoke-static {p1}, Lcom/isaigu/gymapp/bodytech/BtBridge;->connectPicked(Ljava/lang/String;)V

    .line 176
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwDevices;->fill()V

    goto :goto_e
.end method

.method scan()V
    .registers 5

    .prologue
    .line 94
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwDevices;->stopScan()V

    .line 95
    invoke-static {}, Lcom/isaigu/gymapp/bodytech/BtBridge;->holdSeek()V

    .line 97
    :try_start_6
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    .line 98
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_1a

    .line 99
    :cond_12
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->state:Landroid/widget/TextView;

    const-string v1, "Bluetooth \u0435 \u0438\u0437\u043a\u043b\u044e\u0447\u0435\u043d \u2014 \u0432\u043a\u043b\u044e\u0447\u0438 \u0433\u043e \u0438 \u043d\u0430\u0442\u0438\u0441\u043d\u0438 \u201e\u0422\u044a\u0440\u0441\u0438 \u043e\u0442\u043d\u043e\u0432\u043e\u201c."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 112
    :cond_19
    :goto_19
    return-void

    .line 102
    :cond_1a
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->scanner:Landroid/bluetooth/le/BluetoothLeScanner;

    .line 103
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->scanner:Landroid/bluetooth/le/BluetoothLeScanner;

    if-eqz v0, :cond_19

    .line 104
    new-instance v0, Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;

    invoke-direct {v0, p0}, Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;-><init>(Lcom/isaigu/gymapp/bodytech/DwDevices;)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->cb:Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;

    .line 105
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->scanner:Landroid/bluetooth/le/BluetoothLeScanner;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->cb:Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/BluetoothLeScanner;->startScan(Landroid/bluetooth/le/ScanCallback;)V

    .line 106
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->state:Landroid/widget/TextView;

    const-string v1, "\u0422\u044a\u0440\u0441\u044f \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430 \u043d\u0430\u0431\u043b\u0438\u0437\u043e\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwDevices$Over;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->cb:Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;

    invoke-direct {v1, p0, v2}, Lcom/isaigu/gymapp/bodytech/DwDevices$Over;-><init>(Lcom/isaigu/gymapp/bodytech/DwDevices;Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;)V

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_47
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_47} :catch_48

    goto :goto_19

    .line 108
    :catch_48
    move-exception v0

    .line 109
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->state:Landroid/widget/TextView;

    const-string v2, "\u041d\u0435 \u043c\u043e\u0433\u0430 \u0434\u0430 \u0442\u044a\u0440\u0441\u044f \u2014 \u0440\u0430\u0437\u0440\u0435\u0448\u0438 Bluetooth \u0438 \u043c\u0435\u0441\u0442\u043e\u043f\u043e\u043b\u043e\u0436\u0435\u043d\u0438\u0435\u0442\u043e \u043d\u0430 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435\u0442\u043e."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    const-string v1, "suit"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dw pick scan: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/wearable/WearableBleDiagLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_19
.end method

.method show()V
    .registers 7

    .prologue
    const/4 v4, 0x0

    .line 77
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    const-string v1, "\u0421\u0432\u044a\u0440\u0436\u0438 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e"

    const-string v2, "\u0412\u043a\u043b\u044e\u0447\u0438 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e\u0442\u043e \u2014 \u0442\u043e \u0441\u0435 \u043f\u043e\u043a\u0430\u0437\u0432\u0430 \u0442\u0443\u043a. \u0414\u043e\u043a\u043e\u0441\u043d\u0438 \u0433\u043e, \u0437\u0430 \u0434\u0430 \u0433\u043e \u0441\u0432\u044a\u0440\u0436\u0435\u0448."

    const/16 v3, 0x2f8

    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 79
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    const-string v1, "\u0422\u044a\u0440\u0441\u044f \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430 \u043d\u0430\u0431\u043b\u0438\u0437\u043e\u2026"

    const/high16 v2, 0x41700000    # 15.0f

    sget v3, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    invoke-static {v0, v1, v2, v3, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->state:Landroid/widget/TextView;

    .line 80
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->state:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    invoke-static {v2, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->list:Landroid/widget/LinearLayout;

    .line 82
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->list:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    const/16 v3, 0xc

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    const-string v1, "\u0422\u044a\u0440\u0441\u0438 \u043e\u0442\u043d\u043e\u0432\u043e"

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 84
    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwDevices$Again;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwDevices$Again;-><init>(Lcom/isaigu/gymapp/bodytech/DwDevices;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 85
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v1, v1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->footer:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    const/high16 v5, 0x42480000    # 50.0f

    invoke-static {v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwDevices$Gone;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwDevices$Gone;-><init>(Lcom/isaigu/gymapp/bodytech/DwDevices;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 87
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    const v2, 0x3f4ccccd    # 0.8f

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->fitHeight(Landroid/app/Activity;Lcom/isaigu/gymapp/widget/XemsUi$Shell;F)V

    .line 88
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->sh:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsFullscreen;->showDialog(Landroid/app/Dialog;)V

    .line 89
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->main:Landroid/os/Handler;

    new-instance v1, Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/bodytech/DwDevices$Watch;-><init>(Lcom/isaigu/gymapp/bodytech/DwDevices;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 90
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwDevices;->scan()V

    .line 91
    return-void
.end method

.method stopScan()V
    .registers 3

    .prologue
    .line 116
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->scanner:Landroid/bluetooth/le/BluetoothLeScanner;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->cb:Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->scanner:Landroid/bluetooth/le/BluetoothLeScanner;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->cb:Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_13

    .line 119
    :cond_f
    :goto_f
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwDevices;->cb:Lcom/isaigu/gymapp/bodytech/DwDevices$Scan;

    .line 120
    return-void

    .line 117
    :catch_13
    move-exception v0

    goto :goto_f
.end method
