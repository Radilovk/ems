.class final Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;
.super Ljava/lang/Object;
.source "ScaleExplain.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/scale/ScaleExplain;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Ctx"
.end annotation


# instance fields
.field age:I

.field b:Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Body;

.field bg:Z

.field by:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;",
            ">;"
        }
    .end annotation
.end field

.field h:I

.field m:Lorg/json/JSONObject;

.field male:Z

.field prev:Lorg/json/JSONObject;

.field r:Lcom/isaigu/gymapp/wearable/scale/ScaleInsight$Readiness;

.field w:D


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->by:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method before(Ljava/lang/String;)D
    .registers 6

    .prologue
    .line 65
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->prev:Lorg/json/JSONObject;

    if-nez v0, :cond_7

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    :goto_6
    return-wide v0

    :cond_7
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->prev:Lorg/json/JSONObject;

    iget-boolean v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->male:Z

    iget v2, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->age:I

    iget v3, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->h:I

    invoke-static {v0, p1, v1, v2, v3}, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail;->value(Lorg/json/JSONObject;Ljava/lang/String;ZII)D

    move-result-wide v0

    goto :goto_6
.end method

.method high(Ljava/lang/String;)Z
    .registers 4

    .prologue
    .line 69
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->st(Ljava/lang/String;)I

    move-result v0

    .line 70
    const/4 v1, 0x2

    if-eq v0, v1, :cond_a

    const/4 v1, 0x3

    if-ne v0, v1, :cond_c

    :cond_a
    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method hour()I
    .registers 5

    .prologue
    .line 78
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 79
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->m:Lorg/json/JSONObject;

    const-string v2, "t"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 80
    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    return v0
.end method

.method low(Ljava/lang/String;)Z
    .registers 3

    .prologue
    .line 74
    invoke-virtual {p0, p1}, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->st(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method st(Ljava/lang/String;)I
    .registers 3

    .prologue
    .line 59
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->by:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    .line 60
    if-nez v0, :cond_c

    const/4 v0, -0x1

    :goto_b
    return v0

    :cond_c
    iget v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->status:I

    goto :goto_b
.end method

.method t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 50
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->bg:Z

    if-eqz v0, :cond_5

    :goto_4
    return-object p1

    :cond_5
    move-object p1, p2

    goto :goto_4
.end method

.method v(Ljava/lang/String;)D
    .registers 4

    .prologue
    .line 54
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/scale/ScaleExplain$Ctx;->by:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;

    .line 55
    if-nez v0, :cond_d

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    :goto_c
    return-wide v0

    :cond_d
    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/scale/ScaleDetail$Metric;->value:D

    goto :goto_c
.end method
