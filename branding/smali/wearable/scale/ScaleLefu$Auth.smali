.class public final Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Auth;
.super Ljava/lang/Object;
.source "ScaleLefu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Auth"
.end annotation


# static fields
.field public static final OK:I = 0x2

.field public static final REFUSED:I = 0x3

.field public static final SEND:I = 0x1

.field public static final WAIT:I


# instance fields
.field final key:Ljava/lang/String;

.field final mine:Ljava/lang/String;

.field public out:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<[B>;"
        }
    .end annotation
.end field

.field theirs:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 176
    const-string v0, ""

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Auth;->theirs:Ljava/lang/String;

    .line 181
    invoke-static {p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Auth;->key:Ljava/lang/String;

    .line 182
    iput-object p2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Auth;->mine:Ljava/lang/String;

    .line 183
    return-void
.end method


# virtual methods
.method public add([B)I
    .registers 10

    .prologue
    const/4 v0, 0x2

    const/4 v2, 0x1

    const/4 v1, 0x3

    const/4 v3, 0x0

    .line 192
    if-eqz p1, :cond_9

    array-length v4, p1

    if-ge v4, v1, :cond_b

    :cond_9
    move v1, v3

    .line 213
    :cond_a
    :goto_a
    return v1

    .line 195
    :cond_b
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    .line 196
    const/16 v5, 0xc1

    if-ne v4, v5, :cond_78

    array-length v5, p1

    const/4 v6, 0x5

    if-lt v5, v6, :cond_78

    .line 197
    aget-byte v4, p1, v2

    and-int/lit16 v4, v4, 0xff

    aget-byte v0, p1, v0

    and-int/lit16 v5, v0, 0xff

    .line 198
    const/4 v0, 0x4

    array-length v6, p1

    add-int/lit8 v6, v6, -0x1

    invoke-static {p1, v0, v6}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->hexOf([BII)Ljava/lang/String;

    move-result-object v0

    .line 199
    if-nez v5, :cond_62

    :goto_29
    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Auth;->theirs:Ljava/lang/String;

    .line 200
    add-int/lit8 v0, v4, -0x1

    if-ne v5, v0, :cond_76

    .line 201
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Auth;->theirs:Ljava/lang/String;

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Auth;->key:Ljava/lang/String;

    invoke-static {v0, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->decrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 202
    if-eqz v0, :cond_a

    .line 205
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Auth;->mine:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Auth;->key:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->encrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xc2

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->packets(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Auth;->out:Ljava/util/List;

    move v1, v2

    .line 206
    goto :goto_a

    .line 199
    :cond_62
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Auth;->theirs:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_29

    :cond_76
    move v1, v3

    .line 208
    goto :goto_a

    .line 210
    :cond_78
    const/16 v2, 0xc3

    if-ne v4, v2, :cond_94

    .line 211
    array-length v2, p1

    invoke-static {p1, v3, v2}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->hexOf([BII)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "C301000100"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_92

    :goto_8f
    move v1, v0

    goto/16 :goto_a

    :cond_92
    move v0, v1

    goto :goto_8f

    :cond_94
    move v1, v3

    .line 213
    goto/16 :goto_a
.end method

.method public start()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<[B>;"
        }
    .end annotation

    .prologue
    .line 187
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Auth;->mine:Ljava/lang/String;

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu$Auth;->key:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->encrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xc0

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/scale/ScaleLefu;->packets(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
