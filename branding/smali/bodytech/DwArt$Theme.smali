.class final Lcom/isaigu/gymapp/bodytech/DwArt$Theme;
.super Ljava/lang/Object;
.source "DwArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Theme"
.end annotation


# instance fields
.field final accent:I

.field final accent2:I

.field final amber:I

.field final bgBottom:I

.field final bgMid:I

.field final bgTop:I

.field final card:I

.field final cardHi:I

.field final danger:I

.field final dark:Z

.field final go:I

.field final hint:I

.field final letters:I

.field final muted:I

.field final onAccent:I

.field final stroke:I

.field final text:I


# direct methods
.method constructor <init>(Z)V
    .registers 5

    .prologue
    const v2, -0xf4dcb8

    const/4 v1, -0x1

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    iput-boolean p1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->dark:Z

    .line 90
    if-eqz p1, :cond_56

    .line 91
    const v0, -0xfcf5e6

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->bgTop:I

    .line 92
    const v0, -0xf5e0be

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->bgMid:I

    .line 93
    const v0, -0xf8ebd0

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->bgBottom:I

    .line 94
    const v0, 0x14ffffff

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    .line 95
    const v0, 0x24ffffff

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->cardHi:I

    .line 96
    const v0, 0x26ffffff

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    .line 97
    const v0, -0xd0801

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    .line 98
    const v0, -0x584426

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    .line 99
    const v0, -0x907956

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    .line 100
    iput v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->letters:I

    .line 101
    const v0, -0xff5111

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->accent:I

    .line 102
    const v0, -0xb050

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->accent2:I

    .line 103
    const v0, -0xdd3aa2

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    .line 104
    const v0, -0xa4fdf

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    .line 105
    const v0, -0x10bbbc

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->danger:I

    .line 106
    iput v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->onAccent:I

    .line 125
    :goto_55
    return-void

    .line 108
    :cond_56
    const v0, -0x80401

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->bgTop:I

    .line 109
    const v0, -0x150c04

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->bgMid:I

    .line 110
    const v0, -0xd0905

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->bgBottom:I

    .line 111
    const v0, -0x33000001    # -1.3421772E8f

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->card:I

    .line 112
    iput v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->cardHi:I

    .line 113
    const v0, 0x1f0b2348

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->stroke:I

    .line 114
    iput v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->text:I

    .line 115
    const v0, -0xb19a79

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->muted:I

    .line 116
    const v0, -0x7e6c52

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->hint:I

    .line 117
    iput v2, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->letters:I

    .line 118
    const v0, -0xff692f

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->accent:I

    .line 119
    const v0, -0x29e074

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->accent2:I

    .line 120
    const v0, -0xe95cb6

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->go:I

    .line 121
    const v0, -0x2688fa

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->amber:I

    .line 122
    const v0, -0x23d9da

    iput v0, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->danger:I

    .line 123
    iput v1, p0, Lcom/isaigu/gymapp/bodytech/DwArt$Theme;->onAccent:I

    goto :goto_55
.end method
