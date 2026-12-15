.class final Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;
.super Landroid/view/View;
.source "DwScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Avatar"
.end annotation


# instance fields
.field private final c1:I

.field private final c2:I

.field private final initials:Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field private photo:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 16

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    const/4 v8, 0x1

    const/4 v7, 0x2

    .line 1988
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1982
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->p:Landroid/graphics/Paint;

    .line 1989
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 1990
    const-string v0, ""

    move v1, v2

    .line 1991
    :goto_1b
    array-length v5, v4

    if-ge v1, v5, :cond_4e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v5, v7, :cond_4e

    .line 1992
    aget-object v5, v4, v1

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_4b

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v5, v4, v1

    invoke-virtual {v5, v2, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1991
    :cond_4b
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 1994
    :cond_4e
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_b6

    :goto_54
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->initials:Ljava/lang/String;

    .line 1995
    const/4 v0, 0x5

    new-array v0, v0, [[I

    new-array v1, v7, [I

    fill-array-data v1, :array_c0

    aput-object v1, v0, v2

    new-array v1, v7, [I

    fill-array-data v1, :array_c8

    aput-object v1, v0, v8

    new-array v1, v7, [I

    fill-array-data v1, :array_d0

    aput-object v1, v0, v7

    const/4 v1, 0x3

    new-array v4, v7, [I

    fill-array-data v4, :array_d8

    aput-object v4, v0, v1

    const/4 v1, 0x4

    new-array v4, v7, [I

    fill-array-data v4, :array_e0

    aput-object v4, v0, v1

    .line 1997
    invoke-static {p4, p5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    array-length v1, v0

    int-to-long v6, v1

    rem-long/2addr v4, v6

    long-to-int v1, v4

    .line 1998
    aget-object v4, v0, v1

    aget v2, v4, v2

    iput v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->c1:I

    .line 1999
    aget-object v0, v0, v1

    aget v0, v0, v8

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->c2:I

    .line 2002
    if-eqz p3, :cond_b5

    :try_start_94
    const-string v0, "file://"

    invoke-virtual {p3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b5

    .line 2003
    invoke-static {p3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 2004
    if-eqz v0, :cond_b9

    const/16 v1, 0x78

    const/16 v2, 0x78

    const/4 v4, 0x1

    invoke-static {v0, v1, v2, v4}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_b3
    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->photo:Landroid/graphics/Bitmap;
    :try_end_b5
    .catch Ljava/lang/Throwable; {:try_start_94 .. :try_end_b5} :catch_bb

    .line 2009
    :cond_b5
    :goto_b5
    return-void

    .line 1994
    :cond_b6
    const-string v0, "?"

    goto :goto_54

    :cond_b9
    move-object v0, v3

    .line 2004
    goto :goto_b3

    .line 2006
    :catch_bb
    move-exception v0

    .line 2007
    iput-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->photo:Landroid/graphics/Bitmap;

    goto :goto_b5

    .line 1995
    nop

    :array_c0
    .array-data 4
        -0xff5111
        -0x29e074
    .end array-data

    :array_c8
    .array-data 4
        -0xe62c3b
        -0xff5111
    .end array-data

    :array_d0
    .array-data 4
        -0x29e074
        -0x74a30a
    .end array-data

    :array_d8
    .array-data 4
        -0xc74208
        -0x9c990f
    .end array-data

    :array_e0
    .array-data 4
        -0x854a
        -0x4ab9
    .end array-data
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    .prologue
    const/4 v10, 0x0

    const/4 v1, 0x0

    const/high16 v9, 0x40000000    # 2.0f

    .line 2013
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->getHeight()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v3, v0

    .line 2014
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->photo:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_53

    .line 2015
    new-instance v0, Landroid/graphics/BitmapShader;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->photo:Landroid/graphics/Bitmap;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, v1, v2, v4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 2017
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 2018
    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->photo:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v3, v2

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->photo:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v3, v4

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 2019
    invoke-virtual {v0, v1}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 2020
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2021
    div-float v0, v3, v9

    div-float v1, v3, v9

    div-float v2, v3, v9

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2022
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2033
    :goto_52
    return-void

    .line 2025
    :cond_53
    iget-object v8, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    iget v5, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->c1:I

    iget v6, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->c2:I

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v1

    move v4, v3

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2026
    div-float v0, v3, v9

    div-float v1, v3, v9

    div-float v2, v3, v9

    iget-object v4, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2027
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2028
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2029
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2030
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->p:Landroid/graphics/Paint;

    const v1, 0x3eb851ec    # 0.36f

    mul-float/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2031
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->p:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 2032
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->initials:Ljava/lang/String;

    div-float v1, v3, v9

    div-float v2, v3, v9

    const v4, 0x3e051eb8    # 0.13f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/isaigu/gymapp/bodytech/DwScreen$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_52
.end method
