.class public final Lgr0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lnq0;


# instance fields
.field public final V:Lm40;

.field public final W:Lc9;

.field public final X:Lvi;

.field public final Y:Lvc0;

.field public final Z:Lcf1;

.field public final a0:Ldr0;

.field public final b0:Ldr0;

.field public c0:Lg60;

.field public d0:Lx0;

.field public e0:Lo4;

.field public f0:Lbr0;

.field public final g0:Ldr0;

.field public final h0:Ldr0;


# direct methods
.method public constructor <init>(Lm40;Lc9;Lu9;Lvi;Lvc0;Lio/flutter/embedding/engine/renderer/e;)V
    .locals 6

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object p1, p0, Lgr0;->V:Lm40;

    .line 14
    .line 15
    iput-object p2, p0, Lgr0;->W:Lc9;

    .line 16
    .line 17
    iput-object p4, p0, Lgr0;->X:Lvi;

    .line 18
    .line 19
    iput-object p5, p0, Lgr0;->Y:Lvc0;

    .line 20
    .line 21
    new-instance p2, Ly1;

    .line 22
    .line 23
    const/16 p4, 0xf

    .line 24
    .line 25
    invoke-direct {p2, p4, p0}, Ly1;-><init>(ILjava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    new-instance p4, Lcf1;

    .line 29
    .line 30
    invoke-direct {p4, p2}, Lcf1;-><init>(Lj90;)V

    .line 31
    .line 32
    .line 33
    iput-object p4, p0, Lgr0;->Z:Lcf1;

    .line 34
    .line 35
    new-instance p2, Ldr0;

    .line 36
    .line 37
    const/4 p4, 0x0

    .line 38
    invoke-direct {p2, p0, p4}, Ldr0;-><init>(Lgr0;I)V

    .line 39
    .line 40
    .line 41
    iput-object p2, p0, Lgr0;->a0:Ldr0;

    .line 42
    .line 43
    new-instance p2, Ldr0;

    .line 44
    .line 45
    const/4 p4, 0x1

    .line 46
    invoke-direct {p2, p0, p4}, Ldr0;-><init>(Lgr0;I)V

    .line 47
    .line 48
    .line 49
    iput-object p2, p0, Lgr0;->b0:Ldr0;

    .line 50
    .line 51
    new-instance v3, Ler0;

    .line 52
    .line 53
    invoke-direct {v3, p0}, Ler0;-><init>(Lgr0;)V

    .line 54
    .line 55
    .line 56
    new-instance v4, Ldr0;

    .line 57
    .line 58
    const/4 p2, 0x2

    .line 59
    invoke-direct {v4, p0, p2}, Ldr0;-><init>(Lgr0;I)V

    .line 60
    .line 61
    .line 62
    new-instance p2, Ldr0;

    .line 63
    .line 64
    const/4 p4, 0x3

    .line 65
    invoke-direct {p2, p0, p4}, Ldr0;-><init>(Lgr0;I)V

    .line 66
    .line 67
    .line 68
    iput-object p2, p0, Lgr0;->g0:Ldr0;

    .line 69
    .line 70
    new-instance p2, Ldr0;

    .line 71
    .line 72
    const/4 p4, 0x4

    .line 73
    invoke-direct {p2, p0, p4}, Ldr0;-><init>(Lgr0;I)V

    .line 74
    .line 75
    .line 76
    iput-object p2, p0, Lgr0;->h0:Ldr0;

    .line 77
    .line 78
    new-instance p2, Lx0;

    .line 79
    .line 80
    const-string p4, "dev.steenbakker.mobile_scanner/scanner/method"

    .line 81
    .line 82
    invoke-direct {p2, p3, p4}, Lx0;-><init>(Lu9;Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    iput-object p2, p0, Lgr0;->d0:Lx0;

    .line 86
    .line 87
    invoke-virtual {p2, p0}, Lx0;->E(Lnq0;)V

    .line 88
    .line 89
    .line 90
    new-instance v5, Liw;

    .line 91
    .line 92
    invoke-direct {v5, p1}, Liw;-><init>(Lm40;)V

    .line 93
    .line 94
    .line 95
    new-instance p2, Lo4;

    .line 96
    .line 97
    const-string p4, "dev.steenbakker.mobile_scanner/scanner/deviceOrientation"

    .line 98
    .line 99
    invoke-direct {p2, p3, p4}, Lo4;-><init>(Lu9;Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    iput-object p2, p0, Lgr0;->e0:Lo4;

    .line 103
    .line 104
    invoke-virtual {p2, v5}, Lo4;->x(Lh00;)V

    .line 105
    .line 106
    .line 107
    new-instance v0, Lbr0;

    .line 108
    .line 109
    move-object v1, p1

    .line 110
    move-object v2, p6

    .line 111
    invoke-direct/range {v0 .. v5}, Lbr0;-><init>(Lm40;Lio/flutter/embedding/engine/renderer/e;Ler0;Ldr0;Liw;)V

    .line 112
    .line 113
    .line 114
    iput-object v0, p0, Lgr0;->f0:Lbr0;

    .line 115
    .line 116
    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;Z)Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions;
    .locals 9

    .line 1
    iget-object v0, p0, Lgr0;->Z:Lcf1;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez p1, :cond_0

    .line 5
    .line 6
    new-instance p1, Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions$Builder;

    .line 7
    .line 8
    invoke-direct {p1}, Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions$Builder;-><init>()V

    .line 9
    .line 10
    .line 11
    goto/16 :goto_3

    .line 12
    .line 13
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    .line 14
    .line 15
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 16
    .line 17
    .line 18
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    const/4 v4, 0x1

    .line 27
    if-eqz v3, :cond_f

    .line 28
    .line 29
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    check-cast v3, Ljava/lang/Number;

    .line 34
    .line 35
    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    sget-object v5, Lb9;->Companion:La9;

    .line 40
    .line 41
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    .line 43
    .line 44
    const/4 v5, -0x1

    .line 45
    if-eq v3, v5, :cond_e

    .line 46
    .line 47
    if-eqz v3, :cond_d

    .line 48
    .line 49
    if-eq v3, v4, :cond_c

    .line 50
    .line 51
    const/4 v4, 0x2

    .line 52
    if-eq v3, v4, :cond_b

    .line 53
    .line 54
    const/4 v4, 0x4

    .line 55
    if-eq v3, v4, :cond_a

    .line 56
    .line 57
    const/16 v4, 0x8

    .line 58
    .line 59
    if-eq v3, v4, :cond_9

    .line 60
    .line 61
    const/16 v4, 0x10

    .line 62
    .line 63
    if-eq v3, v4, :cond_8

    .line 64
    .line 65
    const/16 v4, 0x20

    .line 66
    .line 67
    if-eq v3, v4, :cond_7

    .line 68
    .line 69
    const/16 v4, 0x40

    .line 70
    .line 71
    if-eq v3, v4, :cond_6

    .line 72
    .line 73
    const/16 v4, 0x100

    .line 74
    .line 75
    if-eq v3, v4, :cond_5

    .line 76
    .line 77
    const/16 v4, 0x200

    .line 78
    .line 79
    if-eq v3, v4, :cond_4

    .line 80
    .line 81
    const/16 v4, 0x400

    .line 82
    .line 83
    if-eq v3, v4, :cond_3

    .line 84
    .line 85
    const/16 v4, 0x800

    .line 86
    .line 87
    if-eq v3, v4, :cond_2

    .line 88
    .line 89
    const/16 v4, 0x1000

    .line 90
    .line 91
    if-eq v3, v4, :cond_1

    .line 92
    .line 93
    packed-switch v3, :pswitch_data_0

    .line 94
    .line 95
    .line 96
    sget-object v3, Lb9;->UNKNOWN:Lb9;

    .line 97
    .line 98
    goto :goto_1

    .line 99
    :pswitch_0
    sget-object v3, Lb9;->ITF:Lb9;

    .line 100
    .line 101
    goto :goto_1

    .line 102
    :cond_1
    sget-object v3, Lb9;->AZTEC:Lb9;

    .line 103
    .line 104
    goto :goto_1

    .line 105
    :cond_2
    sget-object v3, Lb9;->PDF417:Lb9;

    .line 106
    .line 107
    goto :goto_1

    .line 108
    :cond_3
    sget-object v3, Lb9;->UPC_E:Lb9;

    .line 109
    .line 110
    goto :goto_1

    .line 111
    :cond_4
    sget-object v3, Lb9;->UPC_A:Lb9;

    .line 112
    .line 113
    goto :goto_1

    .line 114
    :cond_5
    sget-object v3, Lb9;->QR_CODE:Lb9;

    .line 115
    .line 116
    goto :goto_1

    .line 117
    :cond_6
    sget-object v3, Lb9;->EAN_8:Lb9;

    .line 118
    .line 119
    goto :goto_1

    .line 120
    :cond_7
    sget-object v3, Lb9;->EAN_13:Lb9;

    .line 121
    .line 122
    goto :goto_1

    .line 123
    :cond_8
    sget-object v3, Lb9;->DATA_MATRIX:Lb9;

    .line 124
    .line 125
    goto :goto_1

    .line 126
    :cond_9
    sget-object v3, Lb9;->CODABAR:Lb9;

    .line 127
    .line 128
    goto :goto_1

    .line 129
    :cond_a
    sget-object v3, Lb9;->CODE_93:Lb9;

    .line 130
    .line 131
    goto :goto_1

    .line 132
    :cond_b
    sget-object v3, Lb9;->CODE_39:Lb9;

    .line 133
    .line 134
    goto :goto_1

    .line 135
    :cond_c
    sget-object v3, Lb9;->CODE_128:Lb9;

    .line 136
    .line 137
    goto :goto_1

    .line 138
    :cond_d
    sget-object v3, Lb9;->ALL_FORMATS:Lb9;

    .line 139
    .line 140
    goto :goto_1

    .line 141
    :cond_e
    sget-object v3, Lb9;->UNKNOWN:Lb9;

    .line 142
    .line 143
    :goto_1
    invoke-virtual {v3}, Lb9;->a()I

    .line 144
    .line 145
    .line 146
    move-result v3

    .line 147
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 148
    .line 149
    .line 150
    move-result-object v3

    .line 151
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 152
    .line 153
    .line 154
    goto/16 :goto_0

    .line 155
    .line 156
    :cond_f
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 157
    .line 158
    .line 159
    move-result p1

    .line 160
    if-ne p1, v4, :cond_10

    .line 161
    .line 162
    new-instance p1, Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions$Builder;

    .line 163
    .line 164
    invoke-direct {p1}, Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions$Builder;-><init>()V

    .line 165
    .line 166
    .line 167
    invoke-static {v2}, Lfm;->l(Ljava/util/List;)Ljava/lang/Object;

    .line 168
    .line 169
    .line 170
    move-result-object v2

    .line 171
    check-cast v2, Ljava/lang/Number;

    .line 172
    .line 173
    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    .line 174
    .line 175
    .line 176
    move-result v2

    .line 177
    new-array v3, v1, [I

    .line 178
    .line 179
    invoke-virtual {p1, v2, v3}, Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions$Builder;->setBarcodeFormats(I[I)Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions$Builder;

    .line 180
    .line 181
    .line 182
    move-result-object p1

    .line 183
    goto :goto_3

    .line 184
    :cond_10
    new-instance p1, Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions$Builder;

    .line 185
    .line 186
    invoke-direct {p1}, Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions$Builder;-><init>()V

    .line 187
    .line 188
    .line 189
    invoke-static {v2}, Lfm;->l(Ljava/util/List;)Ljava/lang/Object;

    .line 190
    .line 191
    .line 192
    move-result-object v3

    .line 193
    check-cast v3, Ljava/lang/Number;

    .line 194
    .line 195
    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    .line 196
    .line 197
    .line 198
    move-result v3

    .line 199
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 200
    .line 201
    .line 202
    move-result v5

    .line 203
    invoke-virtual {v2, v4, v5}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    .line 204
    .line 205
    .line 206
    move-result-object v2

    .line 207
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 208
    .line 209
    .line 210
    invoke-interface {v2}, Ljava/util/Collection;->size()I

    .line 211
    .line 212
    .line 213
    move-result v4

    .line 214
    new-array v5, v4, [I

    .line 215
    .line 216
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 217
    .line 218
    .line 219
    move-result-object v2

    .line 220
    move v6, v1

    .line 221
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 222
    .line 223
    .line 224
    move-result v7

    .line 225
    if-eqz v7, :cond_11

    .line 226
    .line 227
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 228
    .line 229
    .line 230
    move-result-object v7

    .line 231
    check-cast v7, Ljava/lang/Number;

    .line 232
    .line 233
    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    .line 234
    .line 235
    .line 236
    move-result v7

    .line 237
    add-int/lit8 v8, v6, 0x1

    .line 238
    .line 239
    aput v7, v5, v6

    .line 240
    .line 241
    move v6, v8

    .line 242
    goto :goto_2

    .line 243
    :cond_11
    invoke-static {v5, v4}, Ljava/util/Arrays;->copyOf([II)[I

    .line 244
    .line 245
    .line 246
    move-result-object v2

    .line 247
    invoke-virtual {p1, v3, v2}, Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions$Builder;->setBarcodeFormats(I[I)Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions$Builder;

    .line 248
    .line 249
    .line 250
    move-result-object p1

    .line 251
    :goto_3
    if-eqz p2, :cond_14

    .line 252
    .line 253
    new-instance p2, Lcom/google/mlkit/vision/barcode/ZoomSuggestionOptions$Builder;

    .line 254
    .line 255
    new-instance v2, Lep;

    .line 256
    .line 257
    const/16 v3, 0x1d

    .line 258
    .line 259
    invoke-direct {v2, v3, p0}, Lep;-><init>(ILjava/lang/Object;)V

    .line 260
    .line 261
    .line 262
    invoke-direct {p2, v2}, Lcom/google/mlkit/vision/barcode/ZoomSuggestionOptions$Builder;-><init>(Lcom/google/mlkit/vision/barcode/ZoomSuggestionOptions$ZoomCallback;)V

    .line 263
    .line 264
    .line 265
    const/high16 p0, 0x3f800000    # 1.0f

    .line 266
    .line 267
    :try_start_0
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 268
    .line 269
    .line 270
    move-result-object v2

    .line 271
    check-cast v2, Landroid/hardware/camera2/CameraManager;

    .line 272
    .line 273
    invoke-virtual {v2}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    .line 274
    .line 275
    .line 276
    move-result-object v2

    .line 277
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 278
    .line 279
    .line 280
    array-length v3, v2

    .line 281
    :goto_4
    if-ge v1, v3, :cond_13

    .line 282
    .line 283
    aget-object v4, v2, v1

    .line 284
    .line 285
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 286
    .line 287
    .line 288
    move-result-object v5

    .line 289
    check-cast v5, Landroid/hardware/camera2/CameraManager;

    .line 290
    .line 291
    invoke-virtual {v5, v4}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    .line 292
    .line 293
    .line 294
    move-result-object v4

    .line 295
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 296
    .line 297
    .line 298
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_AVAILABLE_MAX_DIGITAL_ZOOM:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 299
    .line 300
    invoke-virtual {v4, v5}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 301
    .line 302
    .line 303
    move-result-object v4

    .line 304
    check-cast v4, Ljava/lang/Float;

    .line 305
    .line 306
    if-eqz v4, :cond_12

    .line 307
    .line 308
    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    .line 309
    .line 310
    .line 311
    move-result v5

    .line 312
    cmpl-float v5, v5, p0

    .line 313
    .line 314
    if-lez v5, :cond_12

    .line 315
    .line 316
    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    .line 317
    .line 318
    .line 319
    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 320
    goto :goto_5

    .line 321
    :catch_0
    move-exception v0

    .line 322
    goto :goto_6

    .line 323
    :cond_12
    :goto_5
    add-int/lit8 v1, v1, 0x1

    .line 324
    .line 325
    goto :goto_4

    .line 326
    :goto_6
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 327
    .line 328
    .line 329
    :cond_13
    invoke-virtual {p2, p0}, Lcom/google/mlkit/vision/barcode/ZoomSuggestionOptions$Builder;->setMaxSupportedZoomRatio(F)Lcom/google/mlkit/vision/barcode/ZoomSuggestionOptions$Builder;

    .line 330
    .line 331
    .line 332
    move-result-object p0

    .line 333
    invoke-virtual {p0}, Lcom/google/mlkit/vision/barcode/ZoomSuggestionOptions$Builder;->build()Lcom/google/mlkit/vision/barcode/ZoomSuggestionOptions;

    .line 334
    .line 335
    .line 336
    move-result-object p0

    .line 337
    invoke-virtual {p1, p0}, Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions$Builder;->setZoomSuggestionOptions(Lcom/google/mlkit/vision/barcode/ZoomSuggestionOptions;)Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions$Builder;

    .line 338
    .line 339
    .line 340
    :cond_14
    invoke-virtual {p1}, Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions$Builder;->build()Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions;

    .line 341
    .line 342
    .line 343
    move-result-object p0

    .line 344
    return-object p0

    .line 345
    :pswitch_data_0
    .packed-switch 0x7e
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final w(Lmq0;Lg60;)V
    .locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    iget-object v3, v1, Lmq0;->a:Ljava/lang/String;

    .line 11
    .line 12
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    .line 13
    .line 14
    .line 15
    move-result v4

    .line 16
    const/high16 v5, 0x3f800000    # 1.0f

    .line 17
    .line 18
    const/4 v6, 0x1

    .line 19
    const/4 v7, 0x0

    .line 20
    const/4 v8, 0x0

    .line 21
    sparse-switch v4, :sswitch_data_0

    .line 22
    .line 23
    .line 24
    goto/16 :goto_29

    .line 25
    .line 26
    :sswitch_0
    const-string v4, "updateScanWindow"

    .line 27
    .line 28
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result v3

    .line 32
    if-nez v3, :cond_0

    .line 33
    .line 34
    goto/16 :goto_29

    .line 35
    .line 36
    :cond_0
    iget-object v0, v0, Lgr0;->f0:Lbr0;

    .line 37
    .line 38
    if-eqz v0, :cond_1

    .line 39
    .line 40
    const-string v3, "rect"

    .line 41
    .line 42
    invoke-virtual {v1, v3}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    check-cast v1, Ljava/util/List;

    .line 47
    .line 48
    iput-object v1, v0, Lbr0;->s:Ljava/util/List;

    .line 49
    .line 50
    :cond_1
    invoke-virtual {v2, v8}, Lg60;->d(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :sswitch_1
    const-string v4, "setScale"

    .line 55
    .line 56
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result v3

    .line 60
    if-nez v3, :cond_2

    .line 61
    .line 62
    goto/16 :goto_29

    .line 63
    .line 64
    :cond_2
    :try_start_0
    iget-object v0, v0, Lgr0;->f0:Lbr0;

    .line 65
    .line 66
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 67
    .line 68
    .line 69
    iget-object v1, v1, Lmq0;->b:Ljava/lang/Object;

    .line 70
    .line 71
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 72
    .line 73
    .line 74
    check-cast v1, Ljava/lang/Double;

    .line 75
    .line 76
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    .line 77
    .line 78
    .line 79
    move-result-wide v3

    .line 80
    invoke-virtual {v0, v3, v4}, Lbr0;->d(D)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v2, v8}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_0
    .catch Lpo1; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lno1; {:try_start_0 .. :try_end_0} :catch_0

    .line 84
    .line 85
    .line 86
    goto/16 :goto_2a

    .line 87
    .line 88
    :catch_0
    const-string v0, "MOBILE_SCANNER_GENERIC_ERROR"

    .line 89
    .line 90
    const-string v1, "The zoom scale should be between 0 and 1 (both inclusive)"

    .line 91
    .line 92
    invoke-virtual {v2, v0, v1, v8}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    goto/16 :goto_2a

    .line 96
    .line 97
    :catch_1
    const-string v0, "MOBILE_SCANNER_SET_SCALE_WHEN_STOPPED_ERROR"

    .line 98
    .line 99
    const-string v1, "The zoom scale cannot be changed when the camera is stopped."

    .line 100
    .line 101
    invoke-virtual {v2, v0, v1, v8}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 102
    .line 103
    .line 104
    goto/16 :goto_2a

    .line 105
    .line 106
    :sswitch_2
    const-string v4, "setFocus"

    .line 107
    .line 108
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 109
    .line 110
    .line 111
    move-result v3

    .line 112
    if-nez v3, :cond_3

    .line 113
    .line 114
    goto/16 :goto_29

    .line 115
    .line 116
    :cond_3
    const-string v3, "MOBILE_SCANNER_GENERIC_ERROR"

    .line 117
    .line 118
    const-string v4, "dx"

    .line 119
    .line 120
    invoke-virtual {v1, v4}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object v4

    .line 124
    check-cast v4, Ljava/lang/Double;

    .line 125
    .line 126
    if-eqz v4, :cond_4

    .line 127
    .line 128
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 129
    .line 130
    .line 131
    move-result-wide v6

    .line 132
    double-to-float v4, v6

    .line 133
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 134
    .line 135
    .line 136
    move-result-object v4

    .line 137
    goto :goto_0

    .line 138
    :cond_4
    move-object v4, v8

    .line 139
    :goto_0
    const-string v6, "dy"

    .line 140
    .line 141
    invoke-virtual {v1, v6}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 142
    .line 143
    .line 144
    move-result-object v1

    .line 145
    check-cast v1, Ljava/lang/Double;

    .line 146
    .line 147
    if-eqz v1, :cond_5

    .line 148
    .line 149
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    .line 150
    .line 151
    .line 152
    move-result-wide v6

    .line 153
    double-to-float v1, v6

    .line 154
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 155
    .line 156
    .line 157
    move-result-object v1

    .line 158
    goto :goto_1

    .line 159
    :cond_5
    move-object v1, v8

    .line 160
    :goto_1
    if-eqz v4, :cond_7

    .line 161
    .line 162
    if-eqz v1, :cond_7

    .line 163
    .line 164
    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    .line 165
    .line 166
    .line 167
    move-result v6

    .line 168
    const/4 v7, 0x0

    .line 169
    cmpg-float v9, v7, v6

    .line 170
    .line 171
    if-gtz v9, :cond_7

    .line 172
    .line 173
    cmpg-float v6, v6, v5

    .line 174
    .line 175
    if-gtz v6, :cond_7

    .line 176
    .line 177
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    .line 178
    .line 179
    .line 180
    move-result v6

    .line 181
    cmpg-float v7, v7, v6

    .line 182
    .line 183
    if-gtz v7, :cond_7

    .line 184
    .line 185
    cmpg-float v5, v6, v5

    .line 186
    .line 187
    if-gtz v5, :cond_7

    .line 188
    .line 189
    :try_start_1
    iget-object v0, v0, Lgr0;->f0:Lbr0;

    .line 190
    .line 191
    if-eqz v0, :cond_6

    .line 192
    .line 193
    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    .line 194
    .line 195
    .line 196
    move-result v4

    .line 197
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    .line 198
    .line 199
    .line 200
    move-result v1

    .line 201
    invoke-virtual {v0, v4, v1}, Lbr0;->c(FF)V

    .line 202
    .line 203
    .line 204
    goto :goto_2

    .line 205
    :catch_2
    move-exception v0

    .line 206
    goto :goto_3

    .line 207
    :cond_6
    :goto_2
    invoke-virtual {v2, v8}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_1
    .catch Lpo1; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 208
    .line 209
    .line 210
    goto/16 :goto_2a

    .line 211
    .line 212
    :goto_3
    const-string v1, "An unknown error occurred."

    .line 213
    .line 214
    invoke-virtual {v0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object v0

    .line 218
    invoke-virtual {v2, v3, v1, v0}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 219
    .line 220
    .line 221
    goto/16 :goto_2a

    .line 222
    .line 223
    :catch_3
    const-string v0, "Cannot set focus when camera is stopped."

    .line 224
    .line 225
    invoke-virtual {v2, v3, v0, v8}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 226
    .line 227
    .line 228
    goto/16 :goto_2a

    .line 229
    .line 230
    :cond_7
    const-string v0, "MOBILE_SCANNER_INVALID_FOCUS_POINT"

    .line 231
    .line 232
    const-string v1, "The focus coordinates are not valid."

    .line 233
    .line 234
    invoke-virtual {v2, v0, v1, v8}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 235
    .line 236
    .line 237
    goto/16 :goto_2a

    .line 238
    .line 239
    :sswitch_3
    const-string v1, "getBestCloseRangeScanningLens"

    .line 240
    .line 241
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 242
    .line 243
    .line 244
    move-result v1

    .line 245
    if-nez v1, :cond_8

    .line 246
    .line 247
    goto/16 :goto_29

    .line 248
    .line 249
    :cond_8
    :try_start_2
    iget-object v0, v0, Lgr0;->Z:Lcf1;

    .line 250
    .line 251
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 252
    .line 253
    .line 254
    move-result-object v0

    .line 255
    check-cast v0, Landroid/hardware/camera2/CameraManager;

    .line 256
    .line 257
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5

    .line 258
    .line 259
    .line 260
    :try_start_3
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    .line 261
    .line 262
    .line 263
    move-result-object v0

    .line 264
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 265
    .line 266
    .line 267
    array-length v0, v0

    .line 268
    if-nez v0, :cond_9

    .line 269
    .line 270
    :goto_4
    move-object v0, v8

    .line 271
    goto :goto_5

    .line 272
    :cond_9
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 273
    .line 274
    .line 275
    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4

    .line 276
    goto :goto_5

    .line 277
    :catch_4
    move-exception v0

    .line 278
    :try_start_4
    const-string v1, "MobileScannerLensSelector"

    .line 279
    .line 280
    const-string v3, "Failed to enumerate cameras"

    .line 281
    .line 282
    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 283
    .line 284
    .line 285
    goto :goto_4

    .line 286
    :goto_5
    invoke-virtual {v2, v0}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_5

    .line 287
    .line 288
    .line 289
    goto/16 :goto_2a

    .line 290
    .line 291
    :catch_5
    move-exception v0

    .line 292
    const-string v1, "MOBILE_SCANNER_GENERIC_ERROR"

    .line 293
    .line 294
    invoke-virtual {v0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    .line 295
    .line 296
    .line 297
    move-result-object v0

    .line 298
    if-nez v0, :cond_a

    .line 299
    .line 300
    const-string v0, "An unknown error occurred."

    .line 301
    .line 302
    :cond_a
    invoke-virtual {v2, v1, v0, v8}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 303
    .line 304
    .line 305
    goto/16 :goto_2a

    .line 306
    .line 307
    :sswitch_4
    const-string v1, "request"

    .line 308
    .line 309
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 310
    .line 311
    .line 312
    move-result v1

    .line 313
    if-nez v1, :cond_b

    .line 314
    .line 315
    goto/16 :goto_29

    .line 316
    .line 317
    :cond_b
    iget-object v1, v0, Lgr0;->X:Lvi;

    .line 318
    .line 319
    iget-object v3, v0, Lgr0;->V:Lm40;

    .line 320
    .line 321
    iget-object v0, v0, Lgr0;->Y:Lvc0;

    .line 322
    .line 323
    new-instance v4, Ld50;

    .line 324
    .line 325
    const/16 v5, 0x12

    .line 326
    .line 327
    invoke-direct {v4, v5, v2}, Ld50;-><init>(ILjava/lang/Object;)V

    .line 328
    .line 329
    .line 330
    iget-boolean v2, v1, Lvi;->a:Z

    .line 331
    .line 332
    if-eqz v2, :cond_c

    .line 333
    .line 334
    const-string v0, "MOBILE_SCANNER_CAMERA_PERMISSION_REQUEST_PENDING"

    .line 335
    .line 336
    invoke-virtual {v4, v0}, Ld50;->r(Ljava/lang/String;)V

    .line 337
    .line 338
    .line 339
    return-void

    .line 340
    :cond_c
    const-string v2, "android.permission.CAMERA"

    .line 341
    .line 342
    invoke-static {v3, v2}, Lzu1;->a(Landroid/app/Activity;Ljava/lang/String;)I

    .line 343
    .line 344
    .line 345
    move-result v2

    .line 346
    if-nez v2, :cond_d

    .line 347
    .line 348
    invoke-virtual {v4, v8}, Ld50;->r(Ljava/lang/String;)V

    .line 349
    .line 350
    .line 351
    return-void

    .line 352
    :cond_d
    iget-object v2, v1, Lvi;->b:Ljava/lang/Object;

    .line 353
    .line 354
    check-cast v2, Lhr0;

    .line 355
    .line 356
    if-nez v2, :cond_e

    .line 357
    .line 358
    new-instance v2, Lhr0;

    .line 359
    .line 360
    new-instance v5, Ldk0;

    .line 361
    .line 362
    const/16 v7, 0x8

    .line 363
    .line 364
    invoke-direct {v5, v7, v1, v4}, Ldk0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 365
    .line 366
    .line 367
    invoke-direct {v2, v5}, Lhr0;-><init>(Ldk0;)V

    .line 368
    .line 369
    .line 370
    iput-object v2, v1, Lvi;->b:Ljava/lang/Object;

    .line 371
    .line 372
    invoke-virtual {v0, v2}, Lvc0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 373
    .line 374
    .line 375
    :cond_e
    iput-boolean v6, v1, Lvi;->a:Z

    .line 376
    .line 377
    const-string v0, "android.permission.CAMERA"

    .line 378
    .line 379
    filled-new-array {v0}, [Ljava/lang/String;

    .line 380
    .line 381
    .line 382
    move-result-object v0

    .line 383
    const/16 v1, 0x786

    .line 384
    .line 385
    invoke-static {v3, v0, v1}, Lzu1;->d(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 386
    .line 387
    .line 388
    return-void

    .line 389
    :sswitch_5
    const-string v1, "state"

    .line 390
    .line 391
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 392
    .line 393
    .line 394
    move-result v1

    .line 395
    if-eqz v1, :cond_43

    .line 396
    .line 397
    iget-object v0, v0, Lgr0;->V:Lm40;

    .line 398
    .line 399
    const-string v1, "android.permission.CAMERA"

    .line 400
    .line 401
    invoke-static {v0, v1}, Lzu1;->a(Landroid/app/Activity;Ljava/lang/String;)I

    .line 402
    .line 403
    .line 404
    move-result v0

    .line 405
    if-nez v0, :cond_f

    .line 406
    .line 407
    goto :goto_6

    .line 408
    :cond_f
    const/4 v6, 0x2

    .line 409
    :goto_6
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 410
    .line 411
    .line 412
    move-result-object v0

    .line 413
    invoke-virtual {v2, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 414
    .line 415
    .line 416
    return-void

    .line 417
    :sswitch_6
    const-string v4, "start"

    .line 418
    .line 419
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 420
    .line 421
    .line 422
    move-result v3

    .line 423
    if-nez v3, :cond_10

    .line 424
    .line 425
    goto/16 :goto_29

    .line 426
    .line 427
    :cond_10
    const-string v3, "torch"

    .line 428
    .line 429
    invoke-virtual {v1, v3}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 430
    .line 431
    .line 432
    move-result-object v3

    .line 433
    check-cast v3, Ljava/lang/Boolean;

    .line 434
    .line 435
    if-eqz v3, :cond_11

    .line 436
    .line 437
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    .line 438
    .line 439
    .line 440
    move-result v3

    .line 441
    move/from16 v17, v3

    .line 442
    .line 443
    goto :goto_7

    .line 444
    :cond_11
    move/from16 v17, v7

    .line 445
    .line 446
    :goto_7
    const-string v3, "autoTorch"

    .line 447
    .line 448
    invoke-virtual {v1, v3}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 449
    .line 450
    .line 451
    move-result-object v3

    .line 452
    check-cast v3, Ljava/lang/Boolean;

    .line 453
    .line 454
    if-eqz v3, :cond_12

    .line 455
    .line 456
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    .line 457
    .line 458
    .line 459
    move-result v3

    .line 460
    move/from16 v16, v3

    .line 461
    .line 462
    goto :goto_8

    .line 463
    :cond_12
    move/from16 v16, v7

    .line 464
    .line 465
    :goto_8
    const-string v3, "facing"

    .line 466
    .line 467
    invoke-virtual {v1, v3}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 468
    .line 469
    .line 470
    move-result-object v3

    .line 471
    check-cast v3, Ljava/lang/Integer;

    .line 472
    .line 473
    if-eqz v3, :cond_13

    .line 474
    .line 475
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 476
    .line 477
    .line 478
    move-result v3

    .line 479
    goto :goto_9

    .line 480
    :cond_13
    move v3, v7

    .line 481
    :goto_9
    const-string v4, "lensType"

    .line 482
    .line 483
    invoke-virtual {v1, v4}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 484
    .line 485
    .line 486
    move-result-object v4

    .line 487
    check-cast v4, Ljava/lang/Integer;

    .line 488
    .line 489
    const/4 v5, -0x1

    .line 490
    if-eqz v4, :cond_14

    .line 491
    .line 492
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 493
    .line 494
    .line 495
    move-result v4

    .line 496
    goto :goto_a

    .line 497
    :cond_14
    move v4, v5

    .line 498
    :goto_a
    const-string v9, "formats"

    .line 499
    .line 500
    invoke-virtual {v1, v9}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 501
    .line 502
    .line 503
    move-result-object v9

    .line 504
    check-cast v9, Ljava/util/List;

    .line 505
    .line 506
    const-string v10, "returnImage"

    .line 507
    .line 508
    invoke-virtual {v1, v10}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 509
    .line 510
    .line 511
    move-result-object v10

    .line 512
    check-cast v10, Ljava/lang/Boolean;

    .line 513
    .line 514
    if-eqz v10, :cond_15

    .line 515
    .line 516
    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    .line 517
    .line 518
    .line 519
    move-result v10

    .line 520
    goto :goto_b

    .line 521
    :cond_15
    move v10, v7

    .line 522
    :goto_b
    const-string v11, "speed"

    .line 523
    .line 524
    invoke-virtual {v1, v11}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 525
    .line 526
    .line 527
    move-result-object v11

    .line 528
    check-cast v11, Ljava/lang/Integer;

    .line 529
    .line 530
    if-eqz v11, :cond_16

    .line 531
    .line 532
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    .line 533
    .line 534
    .line 535
    move-result v11

    .line 536
    goto :goto_c

    .line 537
    :cond_16
    move v11, v6

    .line 538
    :goto_c
    const-string v12, "timeout"

    .line 539
    .line 540
    invoke-virtual {v1, v12}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 541
    .line 542
    .line 543
    move-result-object v12

    .line 544
    check-cast v12, Ljava/lang/Integer;

    .line 545
    .line 546
    if-eqz v12, :cond_17

    .line 547
    .line 548
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    .line 549
    .line 550
    .line 551
    move-result v12

    .line 552
    goto :goto_d

    .line 553
    :cond_17
    const/16 v12, 0xfa

    .line 554
    .line 555
    :goto_d
    const-string v13, "cameraResolution"

    .line 556
    .line 557
    invoke-virtual {v1, v13}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 558
    .line 559
    .line 560
    move-result-object v13

    .line 561
    check-cast v13, Ljava/util/List;

    .line 562
    .line 563
    const-string v14, "autoZoom"

    .line 564
    .line 565
    invoke-virtual {v1, v14}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 566
    .line 567
    .line 568
    move-result-object v14

    .line 569
    check-cast v14, Ljava/lang/Boolean;

    .line 570
    .line 571
    if-eqz v14, :cond_18

    .line 572
    .line 573
    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    .line 574
    .line 575
    .line 576
    move-result v14

    .line 577
    goto :goto_e

    .line 578
    :cond_18
    move v14, v7

    .line 579
    :goto_e
    if-eqz v13, :cond_19

    .line 580
    .line 581
    new-instance v15, Landroid/util/Size;

    .line 582
    .line 583
    invoke-interface {v13, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 584
    .line 585
    .line 586
    move-result-object v18

    .line 587
    check-cast v18, Ljava/lang/Number;

    .line 588
    .line 589
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Number;->intValue()I

    .line 590
    .line 591
    .line 592
    move-result v8

    .line 593
    invoke-interface {v13, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 594
    .line 595
    .line 596
    move-result-object v13

    .line 597
    check-cast v13, Ljava/lang/Number;

    .line 598
    .line 599
    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    .line 600
    .line 601
    .line 602
    move-result v13

    .line 603
    invoke-direct {v15, v8, v13}, Landroid/util/Size;-><init>(II)V

    .line 604
    .line 605
    .line 606
    move-object v13, v15

    .line 607
    goto :goto_f

    .line 608
    :cond_19
    const/4 v13, 0x0

    .line 609
    :goto_f
    const-string v8, "invertImage"

    .line 610
    .line 611
    invoke-virtual {v1, v8}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 612
    .line 613
    .line 614
    move-result-object v8

    .line 615
    check-cast v8, Ljava/lang/Boolean;

    .line 616
    .line 617
    if-eqz v8, :cond_1a

    .line 618
    .line 619
    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    .line 620
    .line 621
    .line 622
    move-result v8

    .line 623
    goto :goto_10

    .line 624
    :cond_1a
    move v8, v7

    .line 625
    :goto_10
    const-string v15, "initialZoom"

    .line 626
    .line 627
    invoke-virtual {v1, v15}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 628
    .line 629
    .line 630
    move-result-object v1

    .line 631
    move-object/from16 v18, v1

    .line 632
    .line 633
    check-cast v18, Ljava/lang/Double;

    .line 634
    .line 635
    invoke-virtual {v0, v9, v14}, Lgr0;->a(Ljava/util/List;Z)Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions;

    .line 636
    .line 637
    .line 638
    move-result-object v1

    .line 639
    iget-object v9, v0, Lgr0;->Z:Lcf1;

    .line 640
    .line 641
    invoke-virtual {v9}, Lcf1;->getValue()Ljava/lang/Object;

    .line 642
    .line 643
    .line 644
    move-result-object v9

    .line 645
    check-cast v9, Landroid/hardware/camera2/CameraManager;

    .line 646
    .line 647
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 648
    .line 649
    .line 650
    if-nez v3, :cond_1b

    .line 651
    .line 652
    move v14, v7

    .line 653
    goto :goto_11

    .line 654
    :cond_1b
    move v14, v6

    .line 655
    :goto_11
    if-ne v4, v5, :cond_1d

    .line 656
    .line 657
    if-nez v3, :cond_1c

    .line 658
    .line 659
    sget-object v3, Leh;->b:Leh;

    .line 660
    .line 661
    :goto_12
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 662
    .line 663
    .line 664
    move-object v14, v3

    .line 665
    goto :goto_13

    .line 666
    :cond_1c
    sget-object v3, Leh;->c:Leh;

    .line 667
    .line 668
    goto :goto_12

    .line 669
    :cond_1d
    new-instance v3, Ljava/util/LinkedHashSet;

    .line 670
    .line 671
    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    .line 672
    .line 673
    .line 674
    new-instance v5, Lel0;

    .line 675
    .line 676
    invoke-direct {v5, v14}, Lel0;-><init>(I)V

    .line 677
    .line 678
    .line 679
    invoke-virtual {v3, v5}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    .line 680
    .line 681
    .line 682
    new-instance v5, Lcr0;

    .line 683
    .line 684
    invoke-direct {v5, v4, v9}, Lcr0;-><init>(ILandroid/hardware/camera2/CameraManager;)V

    .line 685
    .line 686
    .line 687
    invoke-virtual {v3, v5}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    .line 688
    .line 689
    .line 690
    new-instance v4, Leh;

    .line 691
    .line 692
    invoke-direct {v4, v3}, Leh;-><init>(Ljava/util/LinkedHashSet;)V

    .line 693
    .line 694
    .line 695
    move-object v14, v4

    .line 696
    :goto_13
    if-eqz v11, :cond_1f

    .line 697
    .line 698
    if-eq v11, v6, :cond_1e

    .line 699
    .line 700
    sget-object v3, Ldw;->UNRESTRICTED:Ldw;

    .line 701
    .line 702
    goto :goto_14

    .line 703
    :cond_1e
    sget-object v3, Ldw;->NORMAL:Ldw;

    .line 704
    .line 705
    goto :goto_14

    .line 706
    :cond_1f
    sget-object v3, Ldw;->NO_DUPLICATES:Ldw;

    .line 707
    .line 708
    :goto_14
    iget-object v4, v0, Lgr0;->f0:Lbr0;

    .line 709
    .line 710
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 711
    .line 712
    .line 713
    iget-object v5, v0, Lgr0;->g0:Ldr0;

    .line 714
    .line 715
    iget-object v0, v0, Lgr0;->h0:Ldr0;

    .line 716
    .line 717
    new-instance v15, Lfr0;

    .line 718
    .line 719
    invoke-direct {v15, v2, v7}, Lfr0;-><init>(Lg60;I)V

    .line 720
    .line 721
    .line 722
    new-instance v9, Lfr0;

    .line 723
    .line 724
    invoke-direct {v9, v2, v6}, Lfr0;-><init>(Lg60;I)V

    .line 725
    .line 726
    .line 727
    int-to-long v11, v12

    .line 728
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 729
    .line 730
    .line 731
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 732
    .line 733
    .line 734
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 735
    .line 736
    .line 737
    iput-object v3, v4, Lbr0;->u:Ldw;

    .line 738
    .line 739
    iput-wide v11, v4, Lbr0;->v:J

    .line 740
    .line 741
    iput-object v5, v4, Lbr0;->r:Ldr0;

    .line 742
    .line 743
    iput-boolean v10, v4, Lbr0;->w:Z

    .line 744
    .line 745
    iput-boolean v8, v4, Lbr0;->t:Z

    .line 746
    .line 747
    iget-object v2, v4, Lbr0;->i:Lml0;

    .line 748
    .line 749
    if-eqz v2, :cond_20

    .line 750
    .line 751
    invoke-virtual {v2}, Lml0;->a()Ltf;

    .line 752
    .line 753
    .line 754
    move-result-object v2

    .line 755
    goto :goto_15

    .line 756
    :cond_20
    const/4 v2, 0x0

    .line 757
    :goto_15
    if-eqz v2, :cond_21

    .line 758
    .line 759
    iget-object v2, v4, Lbr0;->j:Ljx0;

    .line 760
    .line 761
    if-eqz v2, :cond_21

    .line 762
    .line 763
    iget-object v2, v4, Lbr0;->k:Lio/flutter/view/TextureRegistry$SurfaceProducer;

    .line 764
    .line 765
    if-eqz v2, :cond_21

    .line 766
    .line 767
    iget-boolean v2, v4, Lbr0;->x:Z

    .line 768
    .line 769
    if-nez v2, :cond_21

    .line 770
    .line 771
    new-instance v0, Lf2;

    .line 772
    .line 773
    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    .line 774
    .line 775
    .line 776
    invoke-virtual {v9, v0}, Lfr0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 777
    .line 778
    .line 779
    return-void

    .line 780
    :cond_21
    iput-boolean v7, v4, Lbr0;->x:Z

    .line 781
    .line 782
    const/4 v2, 0x0

    .line 783
    iput-object v2, v4, Lbr0;->m:Ljava/util/List;

    .line 784
    .line 785
    iget-object v2, v4, Lbr0;->f:Ll90;

    .line 786
    .line 787
    invoke-interface {v2, v1}, Ll90;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 788
    .line 789
    .line 790
    move-result-object v1

    .line 791
    check-cast v1, Lcom/google/mlkit/vision/barcode/BarcodeScanner;

    .line 792
    .line 793
    iput-object v1, v4, Lbr0;->l:Lcom/google/mlkit/vision/barcode/BarcodeScanner;

    .line 794
    .line 795
    sget-object v1, Lpx0;->b:Lpx0;

    .line 796
    .line 797
    iget-object v1, v4, Lbr0;->a:Lm40;

    .line 798
    .line 799
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 800
    .line 801
    .line 802
    sget-object v2, Lpx0;->b:Lpx0;

    .line 803
    .line 804
    iget-object v2, v2, Lpx0;->a:Lol0;

    .line 805
    .line 806
    iget-object v3, v2, Lol0;->a:Ljava/lang/Object;

    .line 807
    .line 808
    monitor-enter v3

    .line 809
    :try_start_5
    sget-object v8, Lzo;->a:Ljava/lang/Object;

    .line 810
    .line 811
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 812
    .line 813
    const/16 v10, 0x22

    .line 814
    .line 815
    if-lt v8, v10, :cond_22

    .line 816
    .line 817
    invoke-static {v1}, Lyo;->f(Landroid/content/Context;)I

    .line 818
    .line 819
    .line 820
    move-result v8

    .line 821
    goto :goto_16

    .line 822
    :cond_22
    move v8, v7

    .line 823
    :goto_16
    sget-object v10, Lpl0;->a:Ljava/util/LinkedHashMap;

    .line 824
    .line 825
    monitor-enter v10
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 826
    :try_start_6
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 827
    .line 828
    .line 829
    move-result-object v8

    .line 830
    invoke-virtual {v10, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 831
    .line 832
    .line 833
    move-result-object v11

    .line 834
    if-nez v11, :cond_23

    .line 835
    .line 836
    new-instance v11, Lrl0;

    .line 837
    .line 838
    invoke-direct {v11}, Lrl0;-><init>()V

    .line 839
    .line 840
    .line 841
    invoke-interface {v10, v8, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 842
    .line 843
    .line 844
    goto :goto_17

    .line 845
    :catchall_0
    move-exception v0

    .line 846
    goto/16 :goto_1b

    .line 847
    .line 848
    :cond_23
    :goto_17
    check-cast v11, Lrl0;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 849
    .line 850
    :try_start_7
    monitor-exit v10

    .line 851
    iput-object v11, v2, Lol0;->f:Lrl0;

    .line 852
    .line 853
    iget-object v8, v2, Lol0;->c:Lma0;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 854
    .line 855
    if-eqz v8, :cond_24

    .line 856
    .line 857
    :goto_18
    monitor-exit v3

    .line 858
    goto :goto_1a

    .line 859
    :cond_24
    :try_start_8
    new-instance v8, Lzi;

    .line 860
    .line 861
    iget-object v11, v2, Lol0;->b:Lnl0;

    .line 862
    .line 863
    invoke-direct {v8, v1, v11}, Lzi;-><init>(Lm40;Lnl0;)V

    .line 864
    .line 865
    .line 866
    iget-object v11, v2, Lol0;->d:Lkn0;

    .line 867
    .line 868
    instance-of v12, v11, Lma0;

    .line 869
    .line 870
    if-eqz v12, :cond_25

    .line 871
    .line 872
    check-cast v11, Lma0;

    .line 873
    .line 874
    goto :goto_19

    .line 875
    :cond_25
    new-instance v12, Lma0;

    .line 876
    .line 877
    invoke-direct {v12, v11}, Lma0;-><init>(Lkn0;)V

    .line 878
    .line 879
    .line 880
    move-object v11, v12

    .line 881
    :goto_19
    new-instance v12, Lh;

    .line 882
    .line 883
    const/16 v7, 0xc

    .line 884
    .line 885
    invoke-direct {v12, v7, v8}, Lh;-><init>(ILjava/lang/Object;)V

    .line 886
    .line 887
    .line 888
    new-instance v7, Lep;

    .line 889
    .line 890
    const/16 v10, 0x14

    .line 891
    .line 892
    invoke-direct {v7, v10, v12}, Lep;-><init>(ILjava/lang/Object;)V

    .line 893
    .line 894
    .line 895
    invoke-static {}, Lxw;->a()Lxw;

    .line 896
    .line 897
    .line 898
    move-result-object v10

    .line 899
    invoke-static {v11, v7, v10}, Lct1;->f(Lkn0;Lh5;Ljava/util/concurrent/Executor;)Ljk;

    .line 900
    .line 901
    .line 902
    move-result-object v7

    .line 903
    new-instance v10, Lhp;

    .line 904
    .line 905
    invoke-direct {v10, v2, v8, v1, v6}, Lhp;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 906
    .line 907
    .line 908
    new-instance v1, Lep;

    .line 909
    .line 910
    const/16 v6, 0x15

    .line 911
    .line 912
    invoke-direct {v1, v6, v10}, Lep;-><init>(ILjava/lang/Object;)V

    .line 913
    .line 914
    .line 915
    invoke-static {}, Lxw;->a()Lxw;

    .line 916
    .line 917
    .line 918
    move-result-object v6

    .line 919
    new-instance v8, Lmr1;

    .line 920
    .line 921
    const/16 v10, 0xb

    .line 922
    .line 923
    invoke-direct {v8, v10, v1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 924
    .line 925
    .line 926
    invoke-static {v7, v8, v6}, Lct1;->f(Lkn0;Lh5;Ljava/util/concurrent/Executor;)Ljk;

    .line 927
    .line 928
    .line 929
    move-result-object v1

    .line 930
    iput-object v1, v2, Lol0;->c:Lma0;

    .line 931
    .line 932
    new-instance v6, Lv21;

    .line 933
    .line 934
    const/16 v7, 0x11

    .line 935
    .line 936
    invoke-direct {v6, v7, v2}, Lv21;-><init>(ILjava/lang/Object;)V

    .line 937
    .line 938
    .line 939
    invoke-static {}, Lxw;->a()Lxw;

    .line 940
    .line 941
    .line 942
    move-result-object v2

    .line 943
    new-instance v7, Lna0;

    .line 944
    .line 945
    const/4 v8, 0x0

    .line 946
    invoke-direct {v7, v8, v1, v6}, Lna0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 947
    .line 948
    .line 949
    invoke-virtual {v1, v7, v2}, Lma0;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 950
    .line 951
    .line 952
    invoke-static {v1}, Lct1;->d(Lkn0;)Lkn0;

    .line 953
    .line 954
    .line 955
    move-result-object v8
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 956
    goto :goto_18

    .line 957
    :goto_1a
    new-instance v1, Llp;

    .line 958
    .line 959
    const/4 v2, 0x7

    .line 960
    invoke-direct {v1, v2}, Llp;-><init>(I)V

    .line 961
    .line 962
    .line 963
    new-instance v2, Lox0;

    .line 964
    .line 965
    invoke-direct {v2, v1}, Lox0;-><init>(Ljava/lang/Object;)V

    .line 966
    .line 967
    .line 968
    invoke-static {}, Lxw;->a()Lxw;

    .line 969
    .line 970
    .line 971
    move-result-object v1

    .line 972
    new-instance v3, Lmr1;

    .line 973
    .line 974
    const/16 v10, 0xb

    .line 975
    .line 976
    invoke-direct {v3, v10, v2}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 977
    .line 978
    .line 979
    invoke-static {v8, v3, v1}, Lct1;->f(Lkn0;Lh5;Ljava/util/concurrent/Executor;)Ljk;

    .line 980
    .line 981
    .line 982
    move-result-object v11

    .line 983
    iget-object v1, v4, Lbr0;->a:Lm40;

    .line 984
    .line 985
    invoke-static {v1}, Lzu1;->c(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    .line 986
    .line 987
    .line 988
    move-result-object v1

    .line 989
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 990
    .line 991
    .line 992
    move-object v12, v9

    .line 993
    new-instance v9, Lrq0;

    .line 994
    .line 995
    move-object/from16 v20, v0

    .line 996
    .line 997
    move-object v10, v4

    .line 998
    move-object/from16 v19, v5

    .line 999
    .line 1000
    invoke-direct/range {v9 .. v20}, Lrq0;-><init>(Lbr0;Ljk;Lfr0;Landroid/util/Size;Leh;Lfr0;ZZLjava/lang/Double;Ldr0;Ldr0;)V

    .line 1001
    .line 1002
    .line 1003
    invoke-virtual {v11, v9, v1}, Lma0;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 1004
    .line 1005
    .line 1006
    return-void

    .line 1007
    :catchall_1
    move-exception v0

    .line 1008
    goto :goto_1c

    .line 1009
    :goto_1b
    :try_start_9
    monitor-exit v10

    .line 1010
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 1011
    :goto_1c
    monitor-exit v3

    .line 1012
    throw v0

    .line 1013
    :sswitch_7
    const-string v4, "pause"

    .line 1014
    .line 1015
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1016
    .line 1017
    .line 1018
    move-result v3

    .line 1019
    if-nez v3, :cond_26

    .line 1020
    .line 1021
    goto/16 :goto_29

    .line 1022
    .line 1023
    :cond_26
    const-string v3, "force"

    .line 1024
    .line 1025
    invoke-virtual {v1, v3}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1026
    .line 1027
    .line 1028
    move-result-object v1

    .line 1029
    check-cast v1, Ljava/lang/Boolean;

    .line 1030
    .line 1031
    if-eqz v1, :cond_27

    .line 1032
    .line 1033
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 1034
    .line 1035
    .line 1036
    move-result v1

    .line 1037
    goto :goto_1d

    .line 1038
    :cond_27
    const/4 v1, 0x0

    .line 1039
    :goto_1d
    :try_start_a
    iget-object v0, v0, Lgr0;->f0:Lbr0;

    .line 1040
    .line 1041
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1042
    .line 1043
    .line 1044
    if-nez v1, :cond_2b

    .line 1045
    .line 1046
    iget-boolean v1, v0, Lbr0;->x:Z

    .line 1047
    .line 1048
    if-nez v1, :cond_2a

    .line 1049
    .line 1050
    iget-object v1, v0, Lbr0;->i:Lml0;

    .line 1051
    .line 1052
    if-nez v1, :cond_28

    .line 1053
    .line 1054
    iget-object v1, v0, Lbr0;->j:Ljx0;

    .line 1055
    .line 1056
    if-nez v1, :cond_28

    .line 1057
    .line 1058
    move v1, v6

    .line 1059
    goto :goto_1e

    .line 1060
    :cond_28
    const/4 v1, 0x0

    .line 1061
    :goto_1e
    if-nez v1, :cond_29

    .line 1062
    .line 1063
    goto :goto_1f

    .line 1064
    :cond_29
    new-instance v0, Lg2;

    .line 1065
    .line 1066
    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    .line 1067
    .line 1068
    .line 1069
    throw v0

    .line 1070
    :cond_2a
    new-instance v0, Le2;

    .line 1071
    .line 1072
    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    .line 1073
    .line 1074
    .line 1075
    throw v0

    .line 1076
    :cond_2b
    :goto_1f
    iget-object v1, v0, Lbr0;->e:Liw;

    .line 1077
    .line 1078
    invoke-virtual {v1}, Liw;->e()V

    .line 1079
    .line 1080
    .line 1081
    iget-object v1, v0, Lbr0;->q:Lv6;

    .line 1082
    .line 1083
    if-eqz v1, :cond_2e

    .line 1084
    .line 1085
    iget-boolean v3, v1, Lv6;->c:Z

    .line 1086
    .line 1087
    if-nez v3, :cond_2c

    .line 1088
    .line 1089
    goto :goto_20

    .line 1090
    :cond_2c
    iget-object v3, v1, Lv6;->a:Landroid/hardware/SensorManager;

    .line 1091
    .line 1092
    if-eqz v3, :cond_2d

    .line 1093
    .line 1094
    invoke-virtual {v3, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 1095
    .line 1096
    .line 1097
    :cond_2d
    const/4 v8, 0x0

    .line 1098
    iput-boolean v8, v1, Lv6;->c:Z

    .line 1099
    .line 1100
    :cond_2e
    :goto_20
    const/4 v1, 0x0

    .line 1101
    iput-object v1, v0, Lbr0;->q:Lv6;

    .line 1102
    .line 1103
    iget-object v1, v0, Lbr0;->h:Lpx0;

    .line 1104
    .line 1105
    if-eqz v1, :cond_2f

    .line 1106
    .line 1107
    iget-object v1, v1, Lpx0;->a:Lol0;

    .line 1108
    .line 1109
    invoke-virtual {v1}, Lol0;->g()V

    .line 1110
    .line 1111
    .line 1112
    :cond_2f
    iput-boolean v6, v0, Lbr0;->x:Z

    .line 1113
    .line 1114
    const/4 v1, 0x0

    .line 1115
    invoke-virtual {v2, v1}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_6

    .line 1116
    .line 1117
    .line 1118
    goto/16 :goto_2a

    .line 1119
    .line 1120
    :catch_6
    move-exception v0

    .line 1121
    instance-of v1, v0, Le2;

    .line 1122
    .line 1123
    if-nez v1, :cond_30

    .line 1124
    .line 1125
    instance-of v1, v0, Lg2;

    .line 1126
    .line 1127
    if-eqz v1, :cond_31

    .line 1128
    .line 1129
    :cond_30
    const/4 v1, 0x0

    .line 1130
    goto :goto_21

    .line 1131
    :cond_31
    throw v0

    .line 1132
    :goto_21
    invoke-virtual {v2, v1}, Lg60;->d(Ljava/lang/Object;)V

    .line 1133
    .line 1134
    .line 1135
    goto/16 :goto_2a

    .line 1136
    .line 1137
    :sswitch_8
    const-string v4, "analyzeImage"

    .line 1138
    .line 1139
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1140
    .line 1141
    .line 1142
    move-result v3

    .line 1143
    if-nez v3, :cond_32

    .line 1144
    .line 1145
    goto/16 :goto_29

    .line 1146
    .line 1147
    :cond_32
    iput-object v2, v0, Lgr0;->c0:Lg60;

    .line 1148
    .line 1149
    const-string v2, "formats"

    .line 1150
    .line 1151
    invoke-virtual {v1, v2}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1152
    .line 1153
    .line 1154
    move-result-object v2

    .line 1155
    check-cast v2, Ljava/util/List;

    .line 1156
    .line 1157
    const-string v3, "filePath"

    .line 1158
    .line 1159
    invoke-virtual {v1, v3}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1160
    .line 1161
    .line 1162
    move-result-object v1

    .line 1163
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1164
    .line 1165
    .line 1166
    check-cast v1, Ljava/lang/String;

    .line 1167
    .line 1168
    iget-object v3, v0, Lgr0;->f0:Lbr0;

    .line 1169
    .line 1170
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1171
    .line 1172
    .line 1173
    new-instance v4, Ljava/io/File;

    .line 1174
    .line 1175
    invoke-direct {v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1176
    .line 1177
    .line 1178
    invoke-static {v4}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    .line 1179
    .line 1180
    .line 1181
    move-result-object v1

    .line 1182
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1183
    .line 1184
    .line 1185
    const/4 v8, 0x0

    .line 1186
    invoke-virtual {v0, v2, v8}, Lgr0;->a(Ljava/util/List;Z)Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions;

    .line 1187
    .line 1188
    .line 1189
    move-result-object v2

    .line 1190
    iget-object v4, v0, Lgr0;->b0:Ldr0;

    .line 1191
    .line 1192
    iget-object v0, v0, Lgr0;->a0:Ldr0;

    .line 1193
    .line 1194
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1195
    .line 1196
    .line 1197
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1198
    .line 1199
    .line 1200
    :try_start_b
    iget-object v5, v3, Lbr0;->a:Lm40;

    .line 1201
    .line 1202
    invoke-static {v5, v1}, Lcom/google/mlkit/vision/common/InputImage;->fromFilePath(Landroid/content/Context;Landroid/net/Uri;)Lcom/google/mlkit/vision/common/InputImage;

    .line 1203
    .line 1204
    .line 1205
    move-result-object v1

    .line 1206
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_7

    .line 1207
    .line 1208
    .line 1209
    iget-object v3, v3, Lbr0;->f:Ll90;

    .line 1210
    .line 1211
    invoke-interface {v3, v2}, Ll90;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1212
    .line 1213
    .line 1214
    move-result-object v2

    .line 1215
    check-cast v2, Lcom/google/mlkit/vision/barcode/BarcodeScanner;

    .line 1216
    .line 1217
    invoke-interface {v2, v1}, Lcom/google/mlkit/vision/barcode/BarcodeScanner;->process(Lcom/google/mlkit/vision/common/InputImage;)Llf1;

    .line 1218
    .line 1219
    .line 1220
    move-result-object v1

    .line 1221
    new-instance v3, Ltq0;

    .line 1222
    .line 1223
    invoke-direct {v3, v6, v4}, Ltq0;-><init>(ILl90;)V

    .line 1224
    .line 1225
    .line 1226
    new-instance v4, Lep;

    .line 1227
    .line 1228
    const/16 v5, 0x1a

    .line 1229
    .line 1230
    invoke-direct {v4, v5, v3}, Lep;-><init>(ILjava/lang/Object;)V

    .line 1231
    .line 1232
    .line 1233
    check-cast v1, Lso2;

    .line 1234
    .line 1235
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1236
    .line 1237
    .line 1238
    sget-object v3, Lnf1;->a:Lni0;

    .line 1239
    .line 1240
    invoke-virtual {v1, v3, v4}, Lso2;->d(Ljava/util/concurrent/Executor;Lbu0;)Lso2;

    .line 1241
    .line 1242
    .line 1243
    new-instance v4, Lep;

    .line 1244
    .line 1245
    const/16 v5, 0x1b

    .line 1246
    .line 1247
    invoke-direct {v4, v5, v0}, Lep;-><init>(ILjava/lang/Object;)V

    .line 1248
    .line 1249
    .line 1250
    invoke-virtual {v1, v3, v4}, Lso2;->c(Ljava/util/concurrent/Executor;Lzt0;)Lso2;

    .line 1251
    .line 1252
    .line 1253
    new-instance v0, Lep;

    .line 1254
    .line 1255
    const/16 v3, 0x1c

    .line 1256
    .line 1257
    invoke-direct {v0, v3, v2}, Lep;-><init>(ILjava/lang/Object;)V

    .line 1258
    .line 1259
    .line 1260
    invoke-virtual {v1, v0}, Lso2;->b(Lxt0;)Lso2;

    .line 1261
    .line 1262
    .line 1263
    goto/16 :goto_2a

    .line 1264
    .line 1265
    :catch_7
    const-string v1, "The provided file is not an image."

    .line 1266
    .line 1267
    invoke-virtual {v0, v1}, Ldr0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1268
    .line 1269
    .line 1270
    goto/16 :goto_2a

    .line 1271
    .line 1272
    :sswitch_9
    const-string v4, "stop"

    .line 1273
    .line 1274
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1275
    .line 1276
    .line 1277
    move-result v3

    .line 1278
    if-nez v3, :cond_33

    .line 1279
    .line 1280
    goto/16 :goto_29

    .line 1281
    .line 1282
    :cond_33
    const-string v3, "force"

    .line 1283
    .line 1284
    invoke-virtual {v1, v3}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1285
    .line 1286
    .line 1287
    move-result-object v1

    .line 1288
    check-cast v1, Ljava/lang/Boolean;

    .line 1289
    .line 1290
    if-eqz v1, :cond_34

    .line 1291
    .line 1292
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 1293
    .line 1294
    .line 1295
    move-result v7

    .line 1296
    goto :goto_22

    .line 1297
    :cond_34
    const/4 v7, 0x0

    .line 1298
    :goto_22
    :try_start_c
    iget-object v0, v0, Lgr0;->f0:Lbr0;

    .line 1299
    .line 1300
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1301
    .line 1302
    .line 1303
    invoke-virtual {v0, v7}, Lbr0;->e(Z)V
    :try_end_c
    .catch Lg2; {:try_start_c .. :try_end_c} :catch_8

    .line 1304
    .line 1305
    .line 1306
    const/4 v1, 0x0

    .line 1307
    :try_start_d
    invoke-virtual {v2, v1}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_d
    .catch Lg2; {:try_start_d .. :try_end_d} :catch_9

    .line 1308
    .line 1309
    .line 1310
    goto/16 :goto_2a

    .line 1311
    .line 1312
    :catch_8
    const/4 v1, 0x0

    .line 1313
    :catch_9
    invoke-virtual {v2, v1}, Lg60;->d(Ljava/lang/Object;)V

    .line 1314
    .line 1315
    .line 1316
    goto/16 :goto_2a

    .line 1317
    .line 1318
    :sswitch_a
    const-string v4, "getSupportedLenses"

    .line 1319
    .line 1320
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1321
    .line 1322
    .line 1323
    move-result v3

    .line 1324
    if-nez v3, :cond_35

    .line 1325
    .line 1326
    goto/16 :goto_29

    .line 1327
    .line 1328
    :cond_35
    const-string v3, "facing"

    .line 1329
    .line 1330
    invoke-virtual {v1, v3}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1331
    .line 1332
    .line 1333
    move-result-object v1

    .line 1334
    check-cast v1, Ljava/lang/Integer;

    .line 1335
    .line 1336
    :try_start_e
    iget-object v0, v0, Lgr0;->Z:Lcf1;

    .line 1337
    .line 1338
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 1339
    .line 1340
    .line 1341
    move-result-object v0

    .line 1342
    check-cast v0, Landroid/hardware/camera2/CameraManager;

    .line 1343
    .line 1344
    invoke-static {v0, v1}, Lag2;->a(Landroid/hardware/camera2/CameraManager;Ljava/lang/Integer;)Ljava/util/LinkedHashSet;

    .line 1345
    .line 1346
    .line 1347
    move-result-object v0

    .line 1348
    invoke-static {v0}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 1349
    .line 1350
    .line 1351
    move-result-object v0

    .line 1352
    invoke-virtual {v2, v0}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_a

    .line 1353
    .line 1354
    .line 1355
    goto/16 :goto_2a

    .line 1356
    .line 1357
    :catch_a
    move-exception v0

    .line 1358
    const-string v1, "MOBILE_SCANNER_GENERIC_ERROR"

    .line 1359
    .line 1360
    invoke-virtual {v0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    .line 1361
    .line 1362
    .line 1363
    move-result-object v0

    .line 1364
    if-nez v0, :cond_36

    .line 1365
    .line 1366
    const-string v0, "An unknown error occurred."

    .line 1367
    .line 1368
    :cond_36
    const/4 v3, 0x0

    .line 1369
    invoke-virtual {v2, v1, v0, v3}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1370
    .line 1371
    .line 1372
    goto/16 :goto_2a

    .line 1373
    .line 1374
    :sswitch_b
    const-string v1, "toggleTorch"

    .line 1375
    .line 1376
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1377
    .line 1378
    .line 1379
    move-result v1

    .line 1380
    if-nez v1, :cond_37

    .line 1381
    .line 1382
    goto/16 :goto_29

    .line 1383
    .line 1384
    :cond_37
    iget-object v0, v0, Lgr0;->f0:Lbr0;

    .line 1385
    .line 1386
    if-eqz v0, :cond_42

    .line 1387
    .line 1388
    iget-object v1, v0, Lbr0;->i:Lml0;

    .line 1389
    .line 1390
    if-eqz v1, :cond_42

    .line 1391
    .line 1392
    invoke-virtual {v1}, Lml0;->a()Ltf;

    .line 1393
    .line 1394
    .line 1395
    move-result-object v3

    .line 1396
    check-cast v3, Lw1;

    .line 1397
    .line 1398
    iget-object v3, v3, Lw1;->W:Ltf;

    .line 1399
    .line 1400
    invoke-interface {v3}, Ltf;->j()Z

    .line 1401
    .line 1402
    .line 1403
    move-result v3

    .line 1404
    if-nez v3, :cond_38

    .line 1405
    .line 1406
    goto/16 :goto_28

    .line 1407
    .line 1408
    :cond_38
    iget-object v3, v0, Lbr0;->q:Lv6;

    .line 1409
    .line 1410
    if-eqz v3, :cond_39

    .line 1411
    .line 1412
    move v8, v6

    .line 1413
    goto :goto_23

    .line 1414
    :cond_39
    const/4 v8, 0x0

    .line 1415
    :goto_23
    if-eqz v3, :cond_3c

    .line 1416
    .line 1417
    iget-boolean v4, v3, Lv6;->c:Z

    .line 1418
    .line 1419
    if-nez v4, :cond_3a

    .line 1420
    .line 1421
    goto :goto_24

    .line 1422
    :cond_3a
    iget-object v4, v3, Lv6;->a:Landroid/hardware/SensorManager;

    .line 1423
    .line 1424
    if-eqz v4, :cond_3b

    .line 1425
    .line 1426
    invoke-virtual {v4, v3}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 1427
    .line 1428
    .line 1429
    :cond_3b
    const/4 v4, 0x0

    .line 1430
    iput-boolean v4, v3, Lv6;->c:Z

    .line 1431
    .line 1432
    :cond_3c
    :goto_24
    const/4 v3, 0x0

    .line 1433
    iput-object v3, v0, Lbr0;->q:Lv6;

    .line 1434
    .line 1435
    invoke-virtual {v1}, Lml0;->a()Ltf;

    .line 1436
    .line 1437
    .line 1438
    move-result-object v3

    .line 1439
    check-cast v3, Lw1;

    .line 1440
    .line 1441
    iget-object v3, v3, Lw1;->W:Ltf;

    .line 1442
    .line 1443
    invoke-interface {v3}, Ltf;->g()Lyr0;

    .line 1444
    .line 1445
    .line 1446
    move-result-object v3

    .line 1447
    invoke-virtual {v3}, Lyr0;->d()Ljava/lang/Object;

    .line 1448
    .line 1449
    .line 1450
    move-result-object v3

    .line 1451
    check-cast v3, Ljava/lang/Integer;

    .line 1452
    .line 1453
    if-nez v3, :cond_3d

    .line 1454
    .line 1455
    goto :goto_25

    .line 1456
    :cond_3d
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 1457
    .line 1458
    .line 1459
    move-result v4

    .line 1460
    if-nez v4, :cond_3e

    .line 1461
    .line 1462
    invoke-virtual {v1}, Lml0;->p()Lje;

    .line 1463
    .line 1464
    .line 1465
    move-result-object v3

    .line 1466
    check-cast v3, Lv1;

    .line 1467
    .line 1468
    iget-object v3, v3, Lv1;->c:Lje;

    .line 1469
    .line 1470
    invoke-interface {v3, v6}, Lje;->k(Z)Lkn0;

    .line 1471
    .line 1472
    .line 1473
    move-result-object v3

    .line 1474
    goto :goto_27

    .line 1475
    :cond_3e
    :goto_25
    if-nez v3, :cond_3f

    .line 1476
    .line 1477
    goto :goto_26

    .line 1478
    :cond_3f
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 1479
    .line 1480
    .line 1481
    move-result v3

    .line 1482
    if-ne v3, v6, :cond_40

    .line 1483
    .line 1484
    invoke-virtual {v1}, Lml0;->p()Lje;

    .line 1485
    .line 1486
    .line 1487
    move-result-object v3

    .line 1488
    check-cast v3, Lv1;

    .line 1489
    .line 1490
    iget-object v3, v3, Lv1;->c:Lje;

    .line 1491
    .line 1492
    const/4 v4, 0x0

    .line 1493
    invoke-interface {v3, v4}, Lje;->k(Z)Lkn0;

    .line 1494
    .line 1495
    .line 1496
    move-result-object v3

    .line 1497
    goto :goto_27

    .line 1498
    :cond_40
    :goto_26
    const/4 v3, 0x0

    .line 1499
    :goto_27
    if-eqz v8, :cond_42

    .line 1500
    .line 1501
    new-instance v4, Ld1;

    .line 1502
    .line 1503
    const/16 v5, 0x17

    .line 1504
    .line 1505
    invoke-direct {v4, v5, v0, v1}, Ld1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 1506
    .line 1507
    .line 1508
    if-nez v3, :cond_41

    .line 1509
    .line 1510
    invoke-virtual {v4}, Ld1;->a()Ljava/lang/Object;

    .line 1511
    .line 1512
    .line 1513
    goto :goto_28

    .line 1514
    :cond_41
    new-instance v1, Lux;

    .line 1515
    .line 1516
    const/16 v5, 0x9

    .line 1517
    .line 1518
    invoke-direct {v1, v5, v3, v4}, Lux;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 1519
    .line 1520
    .line 1521
    iget-object v0, v0, Lbr0;->a:Lm40;

    .line 1522
    .line 1523
    invoke-static {v0}, Lzu1;->c(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    .line 1524
    .line 1525
    .line 1526
    move-result-object v0

    .line 1527
    invoke-interface {v3, v1, v0}, Lkn0;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 1528
    .line 1529
    .line 1530
    :cond_42
    :goto_28
    const/4 v1, 0x0

    .line 1531
    invoke-virtual {v2, v1}, Lg60;->d(Ljava/lang/Object;)V

    .line 1532
    .line 1533
    .line 1534
    return-void

    .line 1535
    :sswitch_c
    const-string v1, "resetScale"

    .line 1536
    .line 1537
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1538
    .line 1539
    .line 1540
    move-result v1

    .line 1541
    if-nez v1, :cond_44

    .line 1542
    .line 1543
    :cond_43
    :goto_29
    invoke-virtual {v2}, Lg60;->b()V

    .line 1544
    .line 1545
    .line 1546
    return-void

    .line 1547
    :cond_44
    :try_start_f
    iget-object v0, v0, Lgr0;->f0:Lbr0;

    .line 1548
    .line 1549
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1550
    .line 1551
    .line 1552
    iget-object v0, v0, Lbr0;->i:Lml0;

    .line 1553
    .line 1554
    if-eqz v0, :cond_45

    .line 1555
    .line 1556
    invoke-virtual {v0}, Lml0;->p()Lje;

    .line 1557
    .line 1558
    .line 1559
    move-result-object v0

    .line 1560
    check-cast v0, Lv1;

    .line 1561
    .line 1562
    invoke-virtual {v0, v5}, Lv1;->g(F)Lkn0;

    .line 1563
    .line 1564
    .line 1565
    const/4 v1, 0x0

    .line 1566
    invoke-virtual {v2, v1}, Lg60;->d(Ljava/lang/Object;)V

    .line 1567
    .line 1568
    .line 1569
    goto :goto_2a

    .line 1570
    :cond_45
    new-instance v0, Lpo1;

    .line 1571
    .line 1572
    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    .line 1573
    .line 1574
    .line 1575
    throw v0
    :try_end_f
    .catch Lpo1; {:try_start_f .. :try_end_f} :catch_b

    .line 1576
    :catch_b
    const-string v0, "MOBILE_SCANNER_SET_SCALE_WHEN_STOPPED_ERROR"

    .line 1577
    .line 1578
    const-string v1, "The zoom scale cannot be changed when the camera is stopped."

    .line 1579
    .line 1580
    const/4 v3, 0x0

    .line 1581
    invoke-virtual {v2, v0, v1, v3}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1582
    .line 1583
    .line 1584
    :goto_2a
    return-void

    .line 1585
    :sswitch_data_0
    .sparse-switch
        -0x649d0ac5 -> :sswitch_c
        -0x2716e2f8 -> :sswitch_b
        -0x188bc1bc -> :sswitch_a
        0x360802 -> :sswitch_9
        0xfecb6f -> :sswitch_8
        0x65825f6 -> :sswitch_7
        0x68ac462 -> :sswitch_6
        0x68ac491 -> :sswitch_5
        0x414ef28f -> :sswitch_4
        0x4843630e -> :sswitch_3
        0x52fd1596 -> :sswitch_2
        0x53aeca08 -> :sswitch_1
        0x78a16a76 -> :sswitch_0
    .end sparse-switch
.end method
