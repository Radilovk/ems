.class final Lcom/isaigu/gymapp/bodytech/DwStore$Entry;
.super Ljava/lang/Object;
.source "DwStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/bodytech/DwStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field final levels:[I

.field final minutes:I

.field final prog:Ljava/lang/String;

.field final t:J


# direct methods
.method constructor <init>(JLjava/lang/String;I)V
    .registers 6

    .prologue
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const/4 v0, 0x3

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->levels:[I

    .line 35
    iput-wide p1, p0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->t:J

    .line 36
    iput-object p3, p0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->prog:Ljava/lang/String;

    .line 37
    iput p4, p0, Lcom/isaigu/gymapp/bodytech/DwStore$Entry;->minutes:I

    .line 38
    return-void
.end method
