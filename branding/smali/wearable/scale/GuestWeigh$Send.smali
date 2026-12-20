.class final Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;
.super Ljava/lang/Object;
.source "GuestWeigh.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Send"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;

.field acts:Landroid/widget/LinearLayout;

.field final d:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;

.field link:Landroid/widget/TextView;

.field qr:Landroid/widget/ImageView;

.field s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

.field state:Landroid/widget/TextView;

.field url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;)V
    .registers 3

    .prologue
    .line 252
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 253
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->d:Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;

    .line 254
    iget-object v0, p1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Done;->a:Landroid/app/Activity;

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    .line 255
    return-void
.end method


# virtual methods
.method show()V
    .registers 7

    .prologue
    .line 259
    :try_start_0
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->init(Landroid/content/Context;)V

    .line 260
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    const-string v1, "\u0410\u043d\u0430\u043b\u0438\u0437\u044a\u0442 \u0437\u0430 \u043a\u043b\u0438\u0435\u043d\u0442\u0430"

    const-string v2, "The analysis for the client"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041d\u0430\u0441\u043e\u0447\u0435\u0442\u0435 \u043a\u0430\u043c\u0435\u0440\u0430\u0442\u0430 \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u043a\u044a\u043c \u043a\u043e\u0434\u0430"

    const-string v3, "Point the phone\'s camera at the code"

    .line 261
    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x230

    .line 260
    invoke-static {v0, v1, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->shell(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    .line 262
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/isaigu/gymapp/widget/XemsUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 263
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 264
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->qr:Landroid/widget/ImageView;

    .line 265
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->qr:Landroid/widget/ImageView;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 266
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    const/high16 v2, 0x43960000    # 300.0f

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 267
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->qr:Landroid/widget/ImageView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 268
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    const-string v2, "\u041a\u0430\u0447\u0432\u0430 \u0441\u0435\u2026"

    const-string v3, "Uploading\u2026"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41700000    # 15.0f

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->MUTED:I

    const/4 v5, 0x0

    invoke-static {v1, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->state:Landroid/widget/TextView;

    .line 269
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->state:Landroid/widget/TextView;

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 270
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->state:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    const/16 v3, 0xc

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    const-string v2, ""

    const/high16 v3, 0x41500000    # 13.0f

    sget v4, Lcom/isaigu/gymapp/widget/XemsUi;->HINT:I

    const/4 v5, 0x0

    invoke-static {v1, v2, v3, v4, v5}, Lcom/isaigu/gymapp/widget/XemsUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->link:Landroid/widget/TextView;

    .line 272
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->link:Landroid/widget/TextView;

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 273
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->link:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    const/4 v3, 0x4

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/isaigu/gymapp/widget/XemsUi;->horizontal(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->acts:Landroid/widget/LinearLayout;

    .line 275
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->acts:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v1, v1, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    const/4 v3, 0x4

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->matchWrap(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    new-instance v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Wipe;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Wipe;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 278
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->s:Lcom/isaigu/gymapp/widget/XemsUi$Shell;

    iget-object v0, v0, Lcom/isaigu/gymapp/widget/XemsUi$Shell;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 279
    invoke-virtual {p0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->upload()V
    :try_end_d0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_d0} :catch_d1

    .line 283
    :goto_d0
    return-void

    .line 280
    :catch_d1
    move-exception v0

    .line 281
    const-string v1, "GuestWeigh.send"

    invoke-static {v1, v0}, Lcom/isaigu/gymapp/widget/XemsGuard;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_d0
.end method

.method shown(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .prologue
    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    .line 293
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->acts:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 294
    if-nez p1, :cond_39

    .line 295
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->state:Landroid/widget/TextView;

    const-string v1, "\u041d\u044f\u043c\u0430 \u0432\u0440\u044a\u0437\u043a\u0430 \u0441\u044a\u0441 \u0441\u044a\u0440\u0432\u044a\u0440\u0430."

    const-string v2, "No connection to the server."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 296
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    const-string v1, "\u041e\u043f\u0438\u0442\u0430\u0439 \u043f\u0430\u043a"

    const-string v2, "Try again"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 297
    new-instance v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Again;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Again;-><init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 298
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->acts:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    invoke-static {v5, v4, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 315
    :goto_38
    return-void

    .line 301
    :cond_39
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->url:Ljava/lang/String;

    .line 302
    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/scale/QrCode;->encode(Ljava/lang/String;)[[Z

    move-result-object v0

    .line 303
    if-eqz v0, :cond_52

    .line 304
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->qr:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    const/high16 v3, 0x43960000    # 300.0f

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, v2}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->bitmap([[ZI)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 306
    :cond_52
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->state:Landroid/widget/TextView;

    const-string v1, "\u0410\u043d\u0430\u043b\u0438\u0437\u044a\u0442 \u0441\u0435 \u043f\u0430\u0437\u0438 30 \u0434\u043d\u0438. \u0412 \u043d\u0435\u0433\u043e \u0435 \u0431\u0443\u0442\u043e\u043d\u044a\u0442 \u0437\u0430 \u0431\u0435\u0437\u043f\u043b\u0430\u0442\u0435\u043d \u043f\u0440\u043e\u0444\u0438\u043b."

    const-string v2, "The analysis is kept for 30 days. It has the button for a free profile."

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 308
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->link:Landroid/widget/TextView;

    const-string v1, "^https://"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 309
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    const-string v1, "\u0421\u043f\u043e\u0434\u0435\u043b\u0438 \u0432\u0440\u044a\u0437\u043a\u0430\u0442\u0430"

    const-string v2, "Share the link"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 310
    new-instance v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Share;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Share;-><init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 311
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    const-string v2, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v3, "Done"

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v4}, Lcom/isaigu/gymapp/widget/XemsUi;->button(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 312
    new-instance v2, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Close;

    invoke-direct {v2, p0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Close;-><init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 313
    iget-object v2, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->acts:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    invoke-static {v5, v4, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 314
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->acts:Landroid/widget/LinearLayout;

    const/16 v2, 0xc

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->a:Landroid/app/Activity;

    invoke-static {v5, v2, v3}, Lcom/isaigu/gymapp/widget/XemsUi;->weight(FILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_38
.end method

.method upload()V
    .registers 4

    .prologue
    .line 286
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->state:Landroid/widget/TextView;

    const-string v1, "\u041a\u0430\u0447\u0432\u0430 \u0441\u0435\u2026"

    const-string v2, "Uploading\u2026"

    invoke-static {v1, v2}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 287
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;->acts:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 288
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Up;

    invoke-direct {v1, p0}, Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Up;-><init>(Lcom/isaigu/gymapp/wearable/scale/GuestWeigh$Send;)V

    const-string v2, "xems-guest-up"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 289
    return-void
.end method
