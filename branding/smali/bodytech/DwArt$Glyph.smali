.class final Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;
.super Landroid/view/View;
.source "DwArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Glyph"
.end annotation


# instance fields
.field color:I

.field private final disc:Landroid/graphics/Paint;

.field private final p:Landroid/graphics/Path;

.field private final r:Landroid/graphics/RectF;

.field private final s:Landroid/graphics/Paint;

.field solid:Z

.field type:I


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .registers 6

    .prologue
    const/4 v1, 0x1

    .line 1294
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1285
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    .line 1286
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->disc:Landroid/graphics/Paint;

    .line 1287
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    .line 1288
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->r:Landroid/graphics/RectF;

    .line 1295
    iput p2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->type:I

    .line 1296
    iput p3, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->color:I

    .line 1297
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1298
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1299
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1300
    return-void
.end method

.method private glyph(Landroid/graphics/Canvas;)V
    .registers 9

    .prologue
    .line 1326
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 1327
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->type:I

    packed-switch v0, :pswitch_data_3c4

    .line 1399
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41000000    # 8.0f

    const/high16 v2, 0x40200000    # 2.5f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1400
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41000000    # 8.0f

    const/high16 v2, 0x41000000    # 8.0f

    const/high16 v3, 0x41180000    # 9.5f

    const/high16 v4, 0x41100000    # 9.0f

    const/high16 v5, 0x41180000    # 9.5f

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1401
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41180000    # 9.5f

    const/high16 v2, 0x41700000    # 15.0f

    const/high16 v3, 0x41000000    # 8.0f

    const/high16 v4, 0x41800000    # 16.0f

    const/high16 v5, 0x41000000    # 8.0f

    const/high16 v6, 0x41ac0000    # 21.5f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1402
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41800000    # 16.0f

    const/high16 v2, 0x40200000    # 2.5f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1403
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41800000    # 16.0f

    const/high16 v2, 0x41000000    # 8.0f

    const/high16 v3, 0x41680000    # 14.5f

    const/high16 v4, 0x41100000    # 9.0f

    const/high16 v5, 0x41680000    # 14.5f

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1404
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41680000    # 14.5f

    const/high16 v2, 0x41700000    # 15.0f

    const/high16 v3, 0x41800000    # 16.0f

    const/high16 v4, 0x41800000    # 16.0f

    const/high16 v5, 0x41800000    # 16.0f

    const/high16 v6, 0x41ac0000    # 21.5f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1405
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1406
    const/high16 v1, 0x40200000    # 2.5f

    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v3, 0x40d00000    # 6.5f

    const/high16 v4, 0x41400000    # 12.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1407
    const/high16 v1, 0x40900000    # 4.5f

    const/high16 v2, 0x41200000    # 10.0f

    const/high16 v3, 0x40d00000    # 6.5f

    const/high16 v4, 0x41400000    # 12.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1408
    const/high16 v1, 0x40900000    # 4.5f

    const/high16 v2, 0x41600000    # 14.0f

    const/high16 v3, 0x40d00000    # 6.5f

    const/high16 v4, 0x41400000    # 12.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1409
    const/high16 v1, 0x41ac0000    # 21.5f

    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v3, 0x418c0000    # 17.5f

    const/high16 v4, 0x41400000    # 12.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1410
    const/high16 v1, 0x419c0000    # 19.5f

    const/high16 v2, 0x41200000    # 10.0f

    const/high16 v3, 0x418c0000    # 17.5f

    const/high16 v4, 0x41400000    # 12.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1411
    const/high16 v1, 0x419c0000    # 19.5f

    const/high16 v2, 0x41600000    # 14.0f

    const/high16 v3, 0x418c0000    # 17.5f

    const/high16 v4, 0x41400000    # 12.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1414
    :goto_bb
    return-void

    .line 1329
    :pswitch_bc
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1330
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x41100000    # 9.0f

    const/high16 v3, 0x41300000    # 11.0f

    const/high16 v4, 0x41100000    # 9.0f

    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1331
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41500000    # 13.0f

    const/high16 v2, 0x41100000    # 9.0f

    const/high16 v3, 0x41a80000    # 21.0f

    const/high16 v4, 0x41100000    # 9.0f

    const/high16 v5, 0x41a80000    # 21.0f

    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1332
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41a80000    # 21.0f

    const/high16 v2, 0x41980000    # 19.0f

    const/high16 v3, 0x41800000    # 16.0f

    const/high16 v4, 0x41a80000    # 21.0f

    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x41980000    # 19.0f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1333
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41000000    # 8.0f

    const/high16 v2, 0x41a80000    # 21.0f

    const/high16 v3, 0x40400000    # 3.0f

    const/high16 v4, 0x41980000    # 19.0f

    const/high16 v5, 0x40400000    # 3.0f

    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1334
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1335
    const/high16 v1, 0x41400000    # 12.0f

    const/high16 v2, 0x41000000    # 8.0f

    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x40200000    # 2.5f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1336
    const/high16 v1, 0x41180000    # 9.5f

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x40200000    # 2.5f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1337
    const/high16 v1, 0x41680000    # 14.5f

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x40200000    # 2.5f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_bb

    .line 1340
    :pswitch_13b
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x40e00000    # 7.0f

    const/high16 v2, 0x40200000    # 2.5f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1341
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x40e00000    # 7.0f

    const/high16 v2, 0x41000000    # 8.0f

    const/high16 v3, 0x41200000    # 10.0f

    const/high16 v4, 0x41200000    # 10.0f

    const/high16 v5, 0x41200000    # 10.0f

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1342
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41200000    # 10.0f

    const/high16 v2, 0x41600000    # 14.0f

    const/high16 v3, 0x40a00000    # 5.0f

    const/high16 v4, 0x41800000    # 16.0f

    const/high16 v5, 0x40a00000    # 5.0f

    const/high16 v6, 0x41ac0000    # 21.5f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1343
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41880000    # 17.0f

    const/high16 v2, 0x40200000    # 2.5f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1344
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41880000    # 17.0f

    const/high16 v2, 0x41000000    # 8.0f

    const/high16 v3, 0x41600000    # 14.0f

    const/high16 v4, 0x41200000    # 10.0f

    const/high16 v5, 0x41600000    # 14.0f

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1345
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41600000    # 14.0f

    const/high16 v2, 0x41600000    # 14.0f

    const/high16 v3, 0x41980000    # 19.0f

    const/high16 v4, 0x41800000    # 16.0f

    const/high16 v5, 0x41980000    # 19.0f

    const/high16 v6, 0x41ac0000    # 21.5f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1346
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_bb

    .line 1349
    :pswitch_19a
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41400000    # 12.0f

    const/high16 v2, 0x40200000    # 2.5f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1350
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41000000    # 8.0f

    const/high16 v2, 0x41000000    # 8.0f

    const/high16 v3, 0x40f00000    # 7.5f

    const/high16 v4, 0x41200000    # 10.0f

    const/high16 v5, 0x40f00000    # 7.5f

    const/high16 v6, 0x41380000    # 11.5f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1351
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x40f00000    # 7.5f

    const/high16 v2, 0x41600000    # 14.0f

    const/high16 v3, 0x41180000    # 9.5f

    const/high16 v4, 0x41780000    # 15.5f

    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x41780000    # 15.5f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1352
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41680000    # 14.5f

    const/high16 v2, 0x41780000    # 15.5f

    const/high16 v3, 0x41840000    # 16.5f

    const/high16 v4, 0x41600000    # 14.0f

    const/high16 v5, 0x41840000    # 16.5f

    const/high16 v6, 0x41380000    # 11.5f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1353
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41840000    # 16.5f

    const/high16 v2, 0x41200000    # 10.0f

    const/high16 v3, 0x41800000    # 16.0f

    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x40200000    # 2.5f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1354
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1355
    const/high16 v0, 0x41980000    # 19.0f

    const v1, 0x400ccccd    # 2.2f

    invoke-direct {p0, p1, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->wave(Landroid/graphics/Canvas;FF)V

    goto/16 :goto_bb

    .line 1358
    :pswitch_1f8
    const/high16 v0, 0x41100000    # 9.0f

    const v1, 0x3fcccccd    # 1.6f

    invoke-direct {p0, p1, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->wave(Landroid/graphics/Canvas;FF)V

    .line 1359
    const/high16 v0, 0x41600000    # 14.0f

    const v1, 0x3fcccccd    # 1.6f

    invoke-direct {p0, p1, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->wave(Landroid/graphics/Canvas;FF)V

    .line 1360
    const/high16 v0, 0x41980000    # 19.0f

    const v1, 0x3fcccccd    # 1.6f

    invoke-direct {p0, p1, v0, v1}, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->wave(Landroid/graphics/Canvas;FF)V

    .line 1361
    const/high16 v1, 0x41940000    # 18.5f

    const/high16 v2, 0x40200000    # 2.5f

    const/high16 v3, 0x41940000    # 18.5f

    const/high16 v4, 0x40d00000    # 6.5f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1362
    const/high16 v1, 0x41840000    # 16.5f

    const/high16 v2, 0x40900000    # 4.5f

    const/high16 v3, 0x41a40000    # 20.5f

    const/high16 v4, 0x40900000    # 4.5f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_bb

    .line 1365
    :pswitch_22e
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x40800000    # 4.0f

    const/high16 v2, 0x40800000    # 4.0f

    const/high16 v3, 0x41a00000    # 20.0f

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1366
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->r:Landroid/graphics/RectF;

    const/high16 v2, -0x3d900000    # -60.0f

    const/high16 v3, 0x43910000    # 290.0f

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 1367
    const v1, 0x41966666    # 18.8f

    const/high16 v2, 0x40b00000    # 5.5f

    const/high16 v3, 0x419c0000    # 19.5f

    const/high16 v4, 0x41200000    # 10.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1368
    const v1, 0x41966666    # 18.8f

    const/high16 v2, 0x40b00000    # 5.5f

    const v3, 0x4169999a    # 14.6f

    const v4, 0x40d33333    # 6.6f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1369
    const/high16 v1, 0x41400000    # 12.0f

    const/high16 v2, 0x41100000    # 9.0f

    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x41700000    # 15.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1370
    const/high16 v1, 0x41100000    # 9.0f

    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v3, 0x41700000    # 15.0f

    const/high16 v4, 0x41400000    # 12.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_bb

    .line 1373
    :pswitch_286
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41400000    # 12.0f

    const/high16 v2, 0x41a40000    # 20.5f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1374
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x41780000    # 15.5f

    const/high16 v3, 0x40200000    # 2.5f

    const/high16 v4, 0x41400000    # 12.0f

    const/high16 v5, 0x40200000    # 2.5f

    const/high16 v6, 0x41080000    # 8.5f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1375
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x40200000    # 2.5f

    const/high16 v2, 0x40b00000    # 5.5f

    const/high16 v3, 0x40a00000    # 5.0f

    const/high16 v4, 0x40600000    # 3.5f

    const/high16 v5, 0x40f00000    # 7.5f

    const/high16 v6, 0x40600000    # 3.5f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1376
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41180000    # 9.5f

    const/high16 v2, 0x40600000    # 3.5f

    const/high16 v3, 0x41300000    # 11.0f

    const/high16 v4, 0x40900000    # 4.5f

    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x40d00000    # 6.5f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1377
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41500000    # 13.0f

    const/high16 v2, 0x40900000    # 4.5f

    const/high16 v3, 0x41680000    # 14.5f

    const/high16 v4, 0x40600000    # 3.5f

    const/high16 v5, 0x41840000    # 16.5f

    const/high16 v6, 0x40600000    # 3.5f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1378
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41980000    # 19.0f

    const/high16 v2, 0x40600000    # 3.5f

    const/high16 v3, 0x41ac0000    # 21.5f

    const/high16 v4, 0x40b00000    # 5.5f

    const/high16 v5, 0x41ac0000    # 21.5f

    const/high16 v6, 0x41080000    # 8.5f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1379
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41ac0000    # 21.5f

    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v3, 0x41980000    # 19.0f

    const/high16 v4, 0x41780000    # 15.5f

    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x41a40000    # 20.5f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1380
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1381
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 1382
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41400000    # 12.0f

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1383
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41180000    # 9.5f

    const v2, 0x41433333    # 12.2f

    const v3, 0x410ccccd    # 8.8f

    const/high16 v4, 0x41300000    # 11.0f

    const v5, 0x410ccccd    # 8.8f

    const v6, 0x411ccccd    # 9.8f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1384
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const v1, 0x410ccccd    # 8.8f

    const v2, 0x4109999a    # 8.6f

    const v3, 0x4129999a    # 10.6f

    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v5, 0x41400000    # 12.0f

    const v6, 0x4119999a    # 9.6f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1385
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const v1, 0x41566666    # 13.4f

    const/high16 v2, 0x41000000    # 8.0f

    const v3, 0x41733333    # 15.2f

    const v4, 0x4109999a    # 8.6f

    const v5, 0x41733333    # 15.2f

    const v6, 0x411ccccd    # 9.8f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1386
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const v1, 0x41733333    # 15.2f

    const/high16 v2, 0x41300000    # 11.0f

    const/high16 v3, 0x41680000    # 14.5f

    const v4, 0x41433333    # 12.2f

    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1387
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_bb

    .line 1390
    :pswitch_366
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1391
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x41700000    # 15.0f

    const/high16 v3, 0x40e00000    # 7.0f

    const/high16 v4, 0x41a00000    # 20.0f

    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1392
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41880000    # 17.0f

    const/high16 v2, 0x41a00000    # 20.0f

    const/high16 v3, 0x41a80000    # 21.0f

    const/high16 v4, 0x41700000    # 15.0f

    const/high16 v5, 0x41a80000    # 21.0f

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1393
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1394
    const/high16 v1, 0x41400000    # 12.0f

    const/high16 v2, 0x41800000    # 16.0f

    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x40e00000    # 7.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1395
    const/high16 v1, 0x41180000    # 9.5f

    const/high16 v2, 0x41180000    # 9.5f

    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x40e00000    # 7.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1396
    const/high16 v1, 0x41680000    # 14.5f

    const/high16 v2, 0x41180000    # 9.5f

    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x40e00000    # 7.0f

    iget-object v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_bb

    .line 1327
    :pswitch_data_3c4
    .packed-switch 0x0
        :pswitch_bc
        :pswitch_13b
        :pswitch_19a
        :pswitch_1f8
        :pswitch_22e
        :pswitch_286
        :pswitch_366
    .end packed-switch
.end method

.method private wave(Landroid/graphics/Canvas;FF)V
    .registers 12

    .prologue
    const/high16 v7, 0x40000000    # 2.0f

    .line 1417
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 1418
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x40200000    # 2.5f

    invoke-virtual {v0, v1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1419
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x40b00000    # 5.5f

    mul-float v2, p3, v7

    sub-float v2, p2, v2

    const/high16 v3, 0x41080000    # 8.5f

    mul-float v4, p3, v7

    sub-float v4, p2, v4

    const/high16 v5, 0x41400000    # 12.0f

    move v6, p2

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1420
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    const/high16 v1, 0x41780000    # 15.5f

    mul-float v2, p3, v7

    add-float/2addr v2, p2

    const/high16 v3, 0x41940000    # 18.5f

    mul-float v4, p3, v7

    add-float/2addr v4, p2

    const/high16 v5, 0x41ac0000    # 21.5f

    move v6, p2

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1421
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->p:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1422
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 16

    .prologue
    const/4 v7, -0x1

    const/high16 v13, 0x41400000    # 12.0f

    const v12, 0x3f1eb852    # 0.62f

    const/high16 v11, 0x40000000    # 2.0f

    .line 1304
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v8, v0

    .line 1305
    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v1, v0, v11

    invoke-virtual {p0}, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v9, v0, v11

    .line 1306
    iget-object v10, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->disc:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RadialGradient;

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, v9

    mul-float v3, v8, v12

    iget v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->color:I

    iget-boolean v4, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->solid:Z

    if-eqz v4, :cond_b8

    const/16 v4, 0xff

    :goto_35
    invoke-static {v5, v4}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v4

    iget v6, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->color:I

    .line 1307
    iget-boolean v5, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->solid:Z

    if-eqz v5, :cond_bc

    const/16 v5, 0xb0

    :goto_41
    invoke-static {v6, v5}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v5

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    .line 1306
    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1308
    div-float v0, v8, v11

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->disc:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v9, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1309
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->disc:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1310
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->disc:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1311
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->disc:Landroid/graphics/Paint;

    const v2, 0x3cf5c28f    # 0.03f

    mul-float/2addr v2, v8

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1312
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->disc:Landroid/graphics/Paint;

    iget v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->color:I

    const/16 v3, 0x99

    invoke-static {v2, v3}, Lcom/isaigu/gymapp/bodytech/DwArt;->alpha(II)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1313
    div-float v0, v8, v11

    const v2, 0x3ca3d70a    # 0.02f

    mul-float/2addr v2, v8

    sub-float/2addr v0, v2

    iget-object v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->disc:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v9, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1314
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->disc:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1315
    mul-float v0, v8, v12

    const/high16 v2, 0x41c00000    # 24.0f

    div-float/2addr v0, v2

    .line 1316
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1317
    mul-float v2, v13, v0

    sub-float/2addr v1, v2

    mul-float v2, v13, v0

    sub-float v2, v9, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1318
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 1319
    iget-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    const v1, 0x3fe66666    # 1.8f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1320
    iget-object v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->s:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->solid:Z

    if-eqz v0, :cond_bf

    move v0, v7

    :goto_ae
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1321
    invoke-direct {p0, p1}, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->glyph(Landroid/graphics/Canvas;)V

    .line 1322
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 1323
    return-void

    .line 1306
    :cond_b8
    const/16 v4, 0x55

    goto/16 :goto_35

    .line 1307
    :cond_bc
    const/16 v5, 0x14

    goto :goto_41

    .line 1320
    :cond_bf
    iget v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Glyph;->color:I

    const v2, 0x3eb33333    # 0.35f

    invoke-static {v0, v7, v2}, Lcom/isaigu/gymapp/bodytech/DwArt;->mix(IIF)I

    move-result v0

    goto :goto_ae
.end method
