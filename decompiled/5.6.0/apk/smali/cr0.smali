.class public final synthetic Lcr0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Laf;


# instance fields
.field public final synthetic b:I

.field public final synthetic c:Landroid/hardware/camera2/CameraManager;


# direct methods
.method public synthetic constructor <init>(ILandroid/hardware/camera2/CameraManager;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lcr0;->b:I

    .line 5
    .line 6
    iput-object p2, p0, Lcr0;->c:Landroid/hardware/camera2/CameraManager;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;)Ljava/util/ArrayList;
    .locals 14

    .line 1
    iget-object v0, p0, Lcr0;->c:Landroid/hardware/camera2/CameraManager;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    new-instance v1, Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 9
    .line 10
    .line 11
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    const/4 v3, 0x2

    .line 20
    const/4 v4, 0x1

    .line 21
    iget v5, p0, Lcr0;->b:I

    .line 22
    .line 23
    const-string v6, "MobileScannerLensSelector"

    .line 24
    .line 25
    const/4 v7, -0x1

    .line 26
    if-eqz v2, :cond_a

    .line 27
    .line 28
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    move-object v8, v2

    .line 33
    check-cast v8, Ltf;

    .line 34
    .line 35
    :try_start_0
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    const-class v9, Ldc;

    .line 39
    .line 40
    invoke-static {v9}, Ln01;->a(Ljava/lang/Class;)Lfl;

    .line 41
    .line 42
    .line 43
    move-result-object v9

    .line 44
    invoke-static {v8, v9}, Lox1;->a(Ltf;Lfl;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object v9

    .line 48
    check-cast v9, Ldc;

    .line 49
    .line 50
    if-eqz v9, :cond_9

    .line 51
    .line 52
    iget-object v8, v9, Ldc;->a:Ljava/lang/String;

    .line 53
    .line 54
    invoke-virtual {v0, v8}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    .line 55
    .line 56
    .line 57
    move-result-object v8

    .line 58
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    .line 60
    .line 61
    sget-object v9, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 62
    .line 63
    invoke-virtual {v8, v9}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v9

    .line 67
    check-cast v9, [F

    .line 68
    .line 69
    sget-object v10, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PHYSICAL_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 70
    .line 71
    invoke-virtual {v8, v10}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v8

    .line 75
    check-cast v8, Landroid/util/SizeF;

    .line 76
    .line 77
    if-eqz v9, :cond_0

    .line 78
    .line 79
    array-length v10, v9

    .line 80
    if-nez v10, :cond_1

    .line 81
    .line 82
    goto :goto_0

    .line 83
    :cond_1
    if-nez v8, :cond_2

    .line 84
    .line 85
    goto :goto_0

    .line 86
    :cond_2
    const/4 v10, 0x0

    .line 87
    aget v9, v9, v10

    .line 88
    .line 89
    if-ne v5, v7, :cond_3

    .line 90
    .line 91
    goto :goto_3

    .line 92
    :cond_3
    invoke-virtual {v8}, Landroid/util/SizeF;->getWidth()F

    .line 93
    .line 94
    .line 95
    move-result v11

    .line 96
    invoke-virtual {v8}, Landroid/util/SizeF;->getHeight()F

    .line 97
    .line 98
    .line 99
    move-result v8

    .line 100
    const/4 v12, 0x0

    .line 101
    cmpg-float v13, v11, v12

    .line 102
    .line 103
    if-lez v13, :cond_5

    .line 104
    .line 105
    cmpg-float v13, v8, v12

    .line 106
    .line 107
    if-lez v13, :cond_5

    .line 108
    .line 109
    cmpg-float v12, v9, v12

    .line 110
    .line 111
    if-gez v12, :cond_4

    .line 112
    .line 113
    goto :goto_1

    .line 114
    :cond_4
    mul-float/2addr v11, v11

    .line 115
    mul-float/2addr v8, v8

    .line 116
    add-float/2addr v8, v11

    .line 117
    float-to-double v7, v8

    .line 118
    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    .line 119
    .line 120
    .line 121
    move-result-wide v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 122
    double-to-float v6, v6

    .line 123
    const v7, 0x422d147b    # 43.27f

    .line 124
    .line 125
    .line 126
    div-float/2addr v7, v6

    .line 127
    mul-float/2addr v7, v9

    .line 128
    float-to-int v7, v7

    .line 129
    :cond_5
    :goto_1
    if-gez v7, :cond_6

    .line 130
    .line 131
    goto :goto_0

    .line 132
    :cond_6
    const/16 v6, 0x14

    .line 133
    .line 134
    if-ge v7, v6, :cond_7

    .line 135
    .line 136
    move v3, v4

    .line 137
    goto :goto_2

    .line 138
    :cond_7
    const/16 v4, 0x23

    .line 139
    .line 140
    if-gt v7, v4, :cond_8

    .line 141
    .line 142
    move v3, v10

    .line 143
    :cond_8
    :goto_2
    if-ne v3, v5, :cond_0

    .line 144
    .line 145
    :goto_3
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 146
    .line 147
    .line 148
    goto/16 :goto_0

    .line 149
    .line 150
    :catch_0
    move-exception v2

    .line 151
    goto :goto_4

    .line 152
    :cond_9
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    .line 153
    .line 154
    const-string v3, "Could not unwrap "

    .line 155
    .line 156
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 157
    .line 158
    .line 159
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 160
    .line 161
    .line 162
    const-string v3, " as Camera2CameraInfo!"

    .line 163
    .line 164
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    .line 166
    .line 167
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v2

    .line 171
    new-instance v3, Ljava/lang/IllegalArgumentException;

    .line 172
    .line 173
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object v2

    .line 177
    invoke-direct {v3, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 178
    .line 179
    .line 180
    throw v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 181
    :goto_4
    const-string v3, "Failed to get camera characteristics"

    .line 182
    .line 183
    invoke-static {v6, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 184
    .line 185
    .line 186
    goto/16 :goto_0

    .line 187
    .line 188
    :cond_a
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 189
    .line 190
    .line 191
    move-result p0

    .line 192
    if-eqz p0, :cond_f

    .line 193
    .line 194
    if-eq v5, v7, :cond_e

    .line 195
    .line 196
    if-eqz v5, :cond_d

    .line 197
    .line 198
    if-eq v5, v4, :cond_c

    .line 199
    .line 200
    if-eq v5, v3, :cond_b

    .line 201
    .line 202
    const-string p0, "UNKNOWN"

    .line 203
    .line 204
    goto :goto_5

    .line 205
    :cond_b
    const-string p0, "ZOOM"

    .line 206
    .line 207
    goto :goto_5

    .line 208
    :cond_c
    const-string p0, "WIDE"

    .line 209
    .line 210
    goto :goto_5

    .line 211
    :cond_d
    const-string p0, "NORMAL"

    .line 212
    .line 213
    goto :goto_5

    .line 214
    :cond_e
    const-string p0, "ANY"

    .line 215
    .line 216
    :goto_5
    new-instance p1, Ljava/lang/StringBuilder;

    .line 217
    .line 218
    const-string v0, "Requested lens type "

    .line 219
    .line 220
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 221
    .line 222
    .line 223
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    .line 225
    .line 226
    const-string p0, " not available"

    .line 227
    .line 228
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    .line 230
    .line 231
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 232
    .line 233
    .line 234
    move-result-object p0

    .line 235
    invoke-static {v6, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    .line 237
    .line 238
    :cond_f
    return-object v1
.end method
