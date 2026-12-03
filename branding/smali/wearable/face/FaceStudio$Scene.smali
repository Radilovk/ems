.class final Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;
.super Ljava/lang/Object;
.source "FaceStudio.java"

# interfaces
.implements Lcom/isaigu/gymapp/wearable/face/FaceView$Source;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/isaigu/gymapp/wearable/face/FaceStudio;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Scene"
.end annotation


# instance fields
.field private final v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;


# direct methods
.method constructor <init>(Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;)V
    .registers 2

    .prologue
    .line 1152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1153
    iput-object p1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    .line 1154
    return-void
.end method

.method static level(Lcom/isaigu/gymapp/wearable/face/FaceProgram;Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;)F
    .registers 6

    .prologue
    .line 1238
    iget-boolean v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->sensory:Z

    if-eqz v0, :cond_16

    .line 1239
    iget-boolean v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->on:Z

    if-nez v0, :cond_10

    iget-wide v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->leftMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_14

    :cond_10
    const v0, 0x3f4ccccd    # 0.8f

    .line 1241
    :goto_13
    return v0

    .line 1239
    :cond_14
    const/4 v0, 0x0

    goto :goto_13

    .line 1241
    :cond_16
    iget v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->level:F

    goto :goto_13
.end method

.method static steady()Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;
    .registers 2

    .prologue
    .line 1245
    new-instance v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;-><init>()V

    .line 1246
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->on:Z

    .line 1247
    const v1, 0x3f4ccccd    # 0.8f

    iput v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->level:F

    .line 1248
    return-object v0
.end method


# virtual methods
.method public fill(Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;J)V
    .registers 14

    .prologue
    .line 1158
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    invoke-virtual {v0}, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->prog()Lcom/isaigu/gymapp/wearable/face/FaceProgram;

    move-result-object v9

    .line 1159
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->dev:Lcom/isaigu/gymapp/wearable/face/FaceDevice;

    invoke-interface {v0}, Lcom/isaigu/gymapp/wearable/face/FaceDevice;->kind()I

    move-result v0

    if-nez v0, :cond_a6

    const/4 v0, 0x1

    .line 1160
    :goto_11
    invoke-virtual {p1}, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->clear()V

    .line 1161
    iget v1, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->hz:I

    iput v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->hz:I

    .line 1162
    const/4 v1, 0x1

    iput-boolean v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->pads:Z

    .line 1163
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_a9

    const/4 v1, 0x1

    :goto_23
    iput-boolean v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->nogo:Z

    .line 1164
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_ac

    const/4 v1, 0x1

    :goto_2d
    iput-boolean v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->placing:Z

    .line 1165
    const/4 v1, 0x1

    iput-boolean v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->muscle:Z

    .line 1166
    iget v1, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_ae

    const/4 v1, 0x1

    :goto_38
    iput-boolean v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->drain:Z

    .line 1167
    const/4 v1, 0x0

    iput v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->light:F

    .line 1168
    const/4 v1, -0x1

    iput v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->maskZone:I

    .line 1169
    iget-boolean v1, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->sensory:Z

    iput-boolean v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->sensory:Z

    .line 1170
    iput-boolean v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->small:Z

    .line 1171
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_54

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_b0

    :cond_54
    const/4 v1, 0x1

    :goto_55
    iput-boolean v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->outline:Z

    .line 1173
    if-eqz v0, :cond_b2

    invoke-virtual {v9}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->xemsSites()[I

    move-result-object v1

    move-object v8, v1

    .line 1174
    :goto_5e
    if-eqz v0, :cond_b8

    array-length v1, v8

    .line 1175
    :goto_61
    const/4 v2, 0x0

    :goto_62
    array-length v3, v8

    if-ge v2, v3, :cond_ca

    .line 1176
    iget-object v3, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    aget v4, v8, v2

    const/4 v5, 0x1

    aput-boolean v5, v3, v4

    .line 1177
    iget-object v4, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->label:[Ljava/lang/String;

    aget v5, v8, v2

    if-eqz v0, :cond_c1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "F"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v6, v8, v2

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_89
    aput-object v3, v4, v5

    .line 1178
    iget-object v4, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->dim:[Z

    aget v5, v8, v2

    if-nez v0, :cond_c8

    if-lt v2, v1, :cond_c8

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    if-eqz v3, :cond_c8

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v3, v3, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v6, 0x1

    if-eq v3, v6, :cond_c8

    const/4 v3, 0x1

    :goto_a1
    aput-boolean v3, v4, v5

    .line 1175
    add-int/lit8 v2, v2, 0x1

    goto :goto_62

    .line 1159
    :cond_a6
    const/4 v0, 0x0

    goto/16 :goto_11

    .line 1163
    :cond_a9
    const/4 v1, 0x0

    goto/16 :goto_23

    .line 1164
    :cond_ac
    const/4 v1, 0x0

    goto :goto_2d

    .line 1166
    :cond_ae
    const/4 v1, 0x0

    goto :goto_38

    .line 1171
    :cond_b0
    const/4 v1, 0x0

    goto :goto_55

    .line 1173
    :cond_b2
    invoke-virtual {v9}, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->bluetensSites()[I

    move-result-object v1

    move-object v8, v1

    goto :goto_5e

    .line 1174
    :cond_b8
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->dev:Lcom/isaigu/gymapp/wearable/face/FaceDevice;

    invoke-interface {v1}, Lcom/isaigu/gymapp/wearable/face/FaceDevice;->channels()I

    move-result v1

    goto :goto_61

    .line 1177
    :cond_c1
    add-int/lit8 v3, v2, 0x1

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_89

    .line 1178
    :cond_c8
    const/4 v3, 0x0

    goto :goto_a1

    .line 1180
    :cond_ca
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    if-eqz v0, :cond_d7

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_18e

    .line 1182
    :cond_d7
    const/4 v0, 0x0

    move v7, v0

    :goto_d9
    array-length v0, v8

    if-ge v7, v0, :cond_195

    .line 1184
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_ee

    .line 1185
    const/4 v0, 0x0

    .line 1202
    :goto_e4
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->level:[F

    aget v2, v8, v7

    aput v0, v1, v2

    .line 1182
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_d9

    .line 1186
    :cond_ee
    iget-boolean v0, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->sensory:Z

    if-eqz v0, :cond_f6

    .line 1187
    const v0, 0x3f4ccccd    # 0.8f

    goto :goto_e4

    .line 1188
    :cond_f6
    iget v0, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_120

    .line 1190
    iget v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->t:F

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-long v2, v0

    aget v0, v8, v7

    const/16 v1, 0x9

    if-ne v0, v1, :cond_11e

    const/16 v0, 0xbb8

    :goto_109
    int-to-long v0, v0

    add-long/2addr v0, v2

    .line 1191
    const/4 v2, 0x3

    const/4 v3, 0x3

    const/16 v4, 0x1f4

    const/16 v5, 0x1f4

    iget v6, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->hz:I

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline;->cycle(JIIIII)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    move-result-object v0

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->level:F

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v0, v1

    .line 1192
    goto :goto_e4

    .line 1190
    :cond_11e
    const/4 v0, 0x0

    goto :goto_109

    .line 1192
    :cond_120
    iget v0, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_14e

    .line 1194
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    if-nez v0, :cond_14c

    const v0, 0x3f333333    # 0.7f

    :goto_12f
    iput v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->light:F

    .line 1195
    iget v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->t:F

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-long v0, v0

    iget v2, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->onS:I

    iget v3, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->offS:I

    const/16 v4, 0x1f4

    const/16 v5, 0x1f4

    iget v6, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->hz:I

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline;->cycle(JIIIII)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    move-result-object v0

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->level:F

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v0, v1

    goto :goto_e4

    .line 1194
    :cond_14c
    const/4 v0, 0x0

    goto :goto_12f

    .line 1196
    :cond_14e
    iget v0, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_172

    .line 1198
    iget v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->t:F

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-long v0, v0

    int-to-long v2, v7

    const-wide/16 v4, 0x258

    mul-long/2addr v2, v4

    sub-long/2addr v0, v2

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/16 v4, 0x12c

    const/16 v5, 0x12c

    iget v6, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->hz:I

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline;->cycle(JIIIII)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    move-result-object v0

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->level:F

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v0, v1

    goto/16 :goto_e4

    .line 1200
    :cond_172
    iget v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->t:F

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-long v0, v0

    iget v2, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->onS:I

    iget v3, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->offS:I

    const/16 v4, 0x1f4

    const/16 v5, 0x1f4

    iget v6, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->hz:I

    invoke-static/range {v0 .. v6}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline;->cycle(JIIIII)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    move-result-object v0

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->level:F

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v0, v1

    goto/16 :goto_e4

    .line 1206
    :cond_18e
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_196

    .line 1234
    :cond_195
    return-void

    .line 1209
    :cond_196
    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->dev:Lcom/isaigu/gymapp/wearable/face/FaceDevice;

    invoke-interface {v0}, Lcom/isaigu/gymapp/wearable/face/FaceDevice;->active()Z

    move-result v0

    if-eqz v0, :cond_204

    iget-object v0, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->dev:Lcom/isaigu/gymapp/wearable/face/FaceDevice;

    invoke-interface {v0, p2, p3}, Lcom/isaigu/gymapp/wearable/face/FaceDevice;->state(J)Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    move-result-object v0

    .line 1210
    :goto_1a8
    iget v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->hz:I

    if-lez v1, :cond_1b0

    .line 1211
    iget v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->hz:I

    iput v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->hz:I

    .line 1213
    :cond_1b0
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->dev:Lcom/isaigu/gymapp/wearable/face/FaceDevice;

    invoke-interface {v1}, Lcom/isaigu/gymapp/wearable/face/FaceDevice;->active()Z

    move-result v1

    if-eqz v1, :cond_195

    .line 1216
    iget v1, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->id:I

    const/16 v2, 0x9

    if-ne v1, v2, :cond_20e

    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->step:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_20e

    .line 1217
    iget v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->phase:I

    if-nez v1, :cond_20a

    const/4 v1, 0x1

    :goto_1cc
    iput-boolean v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->drain:Z

    .line 1218
    iget v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->phase:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_20c

    const/high16 v1, 0x3f800000    # 1.0f

    :goto_1d5
    iput v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->light:F

    .line 1219
    iget v1, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->phase:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_20e

    .line 1221
    iget-wide v0, v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;->elapsedMs:J

    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->SCULPT_STAGES:[J

    const/4 v3, 0x0

    aget-wide v2, v2, v3

    sub-long/2addr v0, v2

    sget-object v2, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->SCULPT_STAGES:[J

    const/4 v3, 0x1

    aget-wide v2, v2, v3

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Lcom/isaigu/gymapp/wearable/face/FaceArt;->maskZoneAt(J)I

    move-result v0

    iput v0, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->maskZone:I

    .line 1223
    const/4 v0, 0x0

    :goto_1f1
    array-length v1, v8

    if-ge v0, v1, :cond_20e

    .line 1224
    aget v1, v8, v0

    const/16 v2, 0x9

    if-eq v1, v2, :cond_201

    .line 1225
    iget-object v1, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->on:[Z

    aget v2, v8, v0

    const/4 v3, 0x0

    aput-boolean v3, v1, v2

    .line 1223
    :cond_201
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f1

    .line 1209
    :cond_204
    new-instance v0, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;

    invoke-direct {v0}, Lcom/isaigu/gymapp/wearable/face/FaceTimeline$State;-><init>()V

    goto :goto_1a8

    .line 1217
    :cond_20a
    const/4 v1, 0x0

    goto :goto_1cc

    .line 1218
    :cond_20c
    const/4 v1, 0x0

    goto :goto_1d5

    .line 1230
    :cond_20e
    const/4 v0, 0x0

    :goto_20f
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->dev:Lcom/isaigu/gymapp/wearable/face/FaceDevice;

    invoke-interface {v1}, Lcom/isaigu/gymapp/wearable/face/FaceDevice;->channels()I

    move-result v1

    if-ge v0, v1, :cond_195

    .line 1231
    iget-object v1, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v1, v1, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->dev:Lcom/isaigu/gymapp/wearable/face/FaceDevice;

    invoke-interface {v1, v0, p2, p3}, Lcom/isaigu/gymapp/wearable/face/FaceDevice;->level(IJ)F

    move-result v1

    .line 1232
    iget-object v2, p1, Lcom/isaigu/gymapp/wearable/face/FaceArt$Scene;->level:[F

    iget-object v3, p0, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Scene;->v:Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;

    iget-object v3, v3, Lcom/isaigu/gymapp/wearable/face/FaceStudio$Studio;->dev:Lcom/isaigu/gymapp/wearable/face/FaceDevice;

    invoke-interface {v3, v0}, Lcom/isaigu/gymapp/wearable/face/FaceDevice;->siteOf(I)I

    move-result v3

    iget-boolean v4, v9, Lcom/isaigu/gymapp/wearable/face/FaceProgram;->sensory:Z

    if-eqz v4, :cond_237

    const/4 v4, 0x0

    cmpl-float v1, v1, v4

    if-lez v1, :cond_23c

    const v1, 0x3f4ccccd    # 0.8f

    :cond_237
    :goto_237
    aput v1, v2, v3

    .line 1230
    add-int/lit8 v0, v0, 0x1

    goto :goto_20f

    .line 1232
    :cond_23c
    const/4 v1, 0x0

    goto :goto_237
.end method
