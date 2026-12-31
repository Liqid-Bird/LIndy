.class public abstract Ldm0;
.super Landroid/appwidget/AppWidgetProvider;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public a:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, -0x1

    .line 5
    iput v0, p0, Ldm0;->a:I

    .line 6
    .line 7
    return-void
.end method

.method public static h(Landroid/content/Context;Landroid/widget/RemoteViews;Ljava/lang/String;)V
    .locals 3

    .line 1
    const-string v0, "content"

    .line 2
    .line 3
    invoke-static {p0, v0}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/16 v1, 0x8

    .line 8
    .line 9
    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 10
    .line 11
    .line 12
    const-string v0, "msg"

    .line 13
    .line 14
    invoke-static {p0, v0}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    const/4 v2, 0x0

    .line 19
    invoke-virtual {p1, v1, v2}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 20
    .line 21
    .line 22
    invoke-static {p0, v0}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    invoke-virtual {p1, p0, p2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 27
    .line 28
    .line 29
    return-void
.end method

.method public static j(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    const-string v1, "id"

    .line 13
    .line 14
    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    return p0
.end method


# virtual methods
.method public final a(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)Landroid/widget/RemoteViews;
    .locals 50

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    invoke-static {v1}, Lhf2;->b(Landroid/content/Context;)Lorg/json/JSONObject;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    invoke-virtual {v0}, Ldm0;->e()I

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    invoke-virtual {v0}, Ldm0;->d()I

    .line 14
    .line 15
    .line 16
    move-result v4

    .line 17
    invoke-virtual/range {p2 .. p3}, Landroid/appwidget/AppWidgetManager;->getAppWidgetOptions(I)Landroid/os/Bundle;

    .line 18
    .line 19
    .line 20
    move-result-object v5

    .line 21
    const-string v6, "appWidgetMinWidth"

    .line 22
    .line 23
    const/4 v7, 0x0

    .line 24
    invoke-virtual {v5, v6, v7}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    .line 25
    .line 26
    .line 27
    move-result v6

    .line 28
    const-string v8, "appWidgetMaxHeight"

    .line 29
    .line 30
    invoke-virtual {v5, v8, v7}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    .line 31
    .line 32
    .line 33
    move-result v5

    .line 34
    if-lez v6, :cond_0

    .line 35
    .line 36
    move v3, v6

    .line 37
    :cond_0
    if-lez v5, :cond_1

    .line 38
    .line 39
    move v4, v5

    .line 40
    :cond_1
    new-instance v5, Landroid/widget/RemoteViews;

    .line 41
    .line 42
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v6

    .line 46
    invoke-virtual {v0}, Ldm0;->f()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v8

    .line 50
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 51
    .line 52
    .line 53
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 54
    .line 55
    .line 56
    move-result-object v9

    .line 57
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v10

    .line 61
    const-string v11, "layout"

    .line 62
    .line 63
    invoke-virtual {v9, v8, v11, v10}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    .line 65
    .line 66
    move-result v8

    .line 67
    invoke-direct {v5, v6, v8}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 68
    .line 69
    .line 70
    const-wide v8, 0x3fd6666666666666L    # 0.35

    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    const-string v6, "tint"

    .line 76
    .line 77
    invoke-virtual {v2, v6, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    .line 78
    .line 79
    .line 80
    move-result-wide v8

    .line 81
    double-to-float v8, v8

    .line 82
    const-string v9, "look"

    .line 83
    .line 84
    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 85
    .line 86
    .line 87
    move-result-object v9

    .line 88
    const-string v10, "fg"

    .line 89
    .line 90
    const-string v11, ""

    .line 91
    .line 92
    if-eqz v9, :cond_2

    .line 93
    .line 94
    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v13

    .line 98
    goto :goto_0

    .line 99
    :cond_2
    const/4 v13, 0x0

    .line 100
    :goto_0
    if-eqz v13, :cond_4

    .line 101
    .line 102
    :try_start_0
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    .line 103
    .line 104
    .line 105
    move-result v15

    .line 106
    if-nez v15, :cond_3

    .line 107
    .line 108
    goto :goto_1

    .line 109
    :cond_3
    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 110
    .line 111
    .line 112
    move-result v13
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 113
    goto :goto_2

    .line 114
    :catch_0
    :cond_4
    :goto_1
    const/4 v13, -0x1

    .line 115
    :goto_2
    iput v13, v0, Ldm0;->a:I

    .line 116
    .line 117
    const/4 v13, 0x1

    .line 118
    if-eqz v9, :cond_6

    .line 119
    .line 120
    const-string v15, "glass"

    .line 121
    .line 122
    invoke-virtual {v9, v15, v13}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 123
    .line 124
    .line 125
    move-result v15

    .line 126
    if-eqz v15, :cond_5

    .line 127
    .line 128
    goto :goto_3

    .line 129
    :cond_5
    move/from16 p3, v7

    .line 130
    .line 131
    goto :goto_4

    .line 132
    :cond_6
    :goto_3
    move/from16 p3, v13

    .line 133
    .line 134
    :goto_4
    const-wide/high16 v14, 0x4038000000000000L    # 24.0

    .line 135
    .line 136
    const-string v12, "r"

    .line 137
    .line 138
    move/from16 v17, v8

    .line 139
    .line 140
    if-eqz v9, :cond_7

    .line 141
    .line 142
    invoke-virtual {v9, v12, v14, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    .line 143
    .line 144
    .line 145
    move-result-wide v7

    .line 146
    double-to-float v7, v7

    .line 147
    goto :goto_5

    .line 148
    :cond_7
    const/high16 v7, 0x41c00000    # 24.0f

    .line 149
    .line 150
    :goto_5
    const-string v8, "bg"

    .line 151
    .line 152
    invoke-static {v1, v8}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 153
    .line 154
    .line 155
    move-result v14

    .line 156
    const/high16 v20, 0x40000000    # 2.0f

    .line 157
    .line 158
    const/high16 v22, 0x44200000    # 640.0f

    .line 159
    .line 160
    const/high16 v24, 0x3f000000    # 0.5f

    .line 161
    .line 162
    if-eqz p3, :cond_12

    .line 163
    .line 164
    invoke-static {v2}, Lhf2;->a(Lorg/json/JSONObject;)I

    .line 165
    .line 166
    .line 167
    move-result v10

    .line 168
    move/from16 v12, v17

    .line 169
    .line 170
    move/from16 v17, v14

    .line 171
    .line 172
    if-eqz v9, :cond_8

    .line 173
    .line 174
    float-to-double v13, v12

    .line 175
    invoke-virtual {v9, v6, v13, v14}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    .line 176
    .line 177
    .line 178
    move-result-wide v12

    .line 179
    double-to-float v6, v12

    .line 180
    move v12, v6

    .line 181
    :cond_8
    const/4 v6, 0x2

    .line 182
    const-string v13, "level"

    .line 183
    .line 184
    if-eqz v9, :cond_9

    .line 185
    .line 186
    invoke-virtual {v2, v13, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 187
    .line 188
    .line 189
    move-result v14

    .line 190
    invoke-virtual {v9, v13, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 191
    .line 192
    .line 193
    move-result v9

    .line 194
    goto :goto_6

    .line 195
    :cond_9
    invoke-virtual {v2, v13, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 196
    .line 197
    .line 198
    move-result v9

    .line 199
    :goto_6
    const-string v13, "neutral"

    .line 200
    .line 201
    const/4 v14, 0x0

    .line 202
    invoke-virtual {v2, v13, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 203
    .line 204
    .line 205
    move-result v13

    .line 206
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 207
    .line 208
    .line 209
    move-result-object v14

    .line 210
    invoke-virtual {v14}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 211
    .line 212
    .line 213
    move-result-object v14

    .line 214
    iget v14, v14, Landroid/util/DisplayMetrics;->density:F

    .line 215
    .line 216
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    .line 217
    .line 218
    .line 219
    move-result v6

    .line 220
    int-to-float v6, v6

    .line 221
    mul-float/2addr v6, v14

    .line 222
    div-float v6, v22, v6

    .line 223
    .line 224
    const/high16 v15, 0x3f800000    # 1.0f

    .line 225
    .line 226
    invoke-static {v15, v6}, Ljava/lang/Math;->min(FF)F

    .line 227
    .line 228
    .line 229
    move-result v6

    .line 230
    mul-float/2addr v6, v14

    .line 231
    int-to-float v3, v3

    .line 232
    mul-float/2addr v3, v6

    .line 233
    float-to-int v3, v3

    .line 234
    const/16 v14, 0x8

    .line 235
    .line 236
    invoke-static {v14, v3}, Ljava/lang/Math;->max(II)I

    .line 237
    .line 238
    .line 239
    move-result v3

    .line 240
    int-to-float v15, v4

    .line 241
    mul-float/2addr v15, v6

    .line 242
    float-to-int v15, v15

    .line 243
    invoke-static {v14, v15}, Ljava/lang/Math;->max(II)I

    .line 244
    .line 245
    .line 246
    move-result v15

    .line 247
    int-to-float v14, v3

    .line 248
    move/from16 v19, v6

    .line 249
    .line 250
    int-to-float v6, v15

    .line 251
    move/from16 v37, v10

    .line 252
    .line 253
    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 254
    .line 255
    invoke-static {v3, v15, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 256
    .line 257
    .line 258
    move-result-object v3

    .line 259
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 260
    .line 261
    .line 262
    new-instance v10, Landroid/graphics/Canvas;

    .line 263
    .line 264
    invoke-direct {v10, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 265
    .line 266
    .line 267
    new-instance v15, Landroid/graphics/RectF;

    .line 268
    .line 269
    move-object/from16 v22, v3

    .line 270
    .line 271
    const/4 v3, 0x0

    .line 272
    invoke-direct {v15, v3, v3, v14, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 273
    .line 274
    .line 275
    move/from16 v25, v3

    .line 276
    .line 277
    mul-float v3, v7, v19

    .line 278
    .line 279
    move/from16 v33, v6

    .line 280
    .line 281
    new-instance v6, Landroid/graphics/Paint;

    .line 282
    .line 283
    move/from16 v29, v12

    .line 284
    .line 285
    const/4 v12, 0x1

    .line 286
    invoke-direct {v6, v12}, Landroid/graphics/Paint;-><init>(I)V

    .line 287
    .line 288
    .line 289
    move/from16 v38, v13

    .line 290
    .line 291
    const/4 v12, 0x0

    .line 292
    invoke-virtual {v10, v15, v12}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;)I

    .line 293
    .line 294
    .line 295
    move-result v13

    .line 296
    cmpg-float v12, v29, v25

    .line 297
    .line 298
    if-gez v12, :cond_a

    .line 299
    .line 300
    const/16 v27, 0x0

    .line 301
    .line 302
    goto :goto_7

    .line 303
    :cond_a
    const/high16 v27, 0x3f800000    # 1.0f

    .line 304
    .line 305
    cmpl-float v12, v29, v27

    .line 306
    .line 307
    if-lez v12, :cond_b

    .line 308
    .line 309
    const/high16 v27, 0x3f800000    # 1.0f

    .line 310
    .line 311
    goto :goto_7

    .line 312
    :cond_b
    move/from16 v27, v29

    .line 313
    .line 314
    :goto_7
    const v12, 0x3ea3d70a    # 0.32f

    .line 315
    .line 316
    .line 317
    mul-float v27, v27, v12

    .line 318
    .line 319
    const v12, 0x3dcccccd    # 0.1f

    .line 320
    .line 321
    .line 322
    add-float v27, v27, v12

    .line 323
    .line 324
    const/high16 v29, 0x437f0000    # 255.0f

    .line 325
    .line 326
    mul-float v27, v27, v29

    .line 327
    .line 328
    new-instance v29, Landroid/graphics/LinearGradient;

    .line 329
    .line 330
    const v39, 0x3f4ccccd    # 0.8f

    .line 331
    .line 332
    .line 333
    move/from16 v40, v12

    .line 334
    .line 335
    mul-float v12, v27, v39

    .line 336
    .line 337
    float-to-int v12, v12

    .line 338
    move-object/from16 v41, v2

    .line 339
    .line 340
    const/16 v0, 0xff

    .line 341
    .line 342
    const/4 v2, 0x0

    .line 343
    invoke-static {v12, v2, v0}, Lrg2;->a(III)I

    .line 344
    .line 345
    .line 346
    move-result v12

    .line 347
    invoke-static {v12, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    .line 348
    .line 349
    .line 350
    move-result v34

    .line 351
    const v12, 0x3f99999a    # 1.2f

    .line 352
    .line 353
    .line 354
    mul-float v12, v12, v27

    .line 355
    .line 356
    float-to-int v12, v12

    .line 357
    invoke-static {v12, v2, v0}, Lrg2;->a(III)I

    .line 358
    .line 359
    .line 360
    move-result v12

    .line 361
    invoke-static {v12, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    .line 362
    .line 363
    .line 364
    move-result v35

    .line 365
    sget-object v36, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 366
    .line 367
    const/16 v30, 0x0

    .line 368
    .line 369
    const/16 v31, 0x0

    .line 370
    .line 371
    const/16 v32, 0x0

    .line 372
    .line 373
    invoke-direct/range {v29 .. v36}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 374
    .line 375
    .line 376
    move-object/from16 v2, v29

    .line 377
    .line 378
    move/from16 v0, v33

    .line 379
    .line 380
    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 381
    .line 382
    .line 383
    invoke-virtual {v10, v15, v6}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 384
    .line 385
    .line 386
    if-nez v38, :cond_d

    .line 387
    .line 388
    new-instance v42, Landroid/graphics/RadialGradient;

    .line 389
    .line 390
    const v12, 0x3da3d70a    # 0.08f

    .line 391
    .line 392
    .line 393
    mul-float v43, v14, v12

    .line 394
    .line 395
    invoke-static {v14, v0}, Ljava/lang/Math;->max(FF)F

    .line 396
    .line 397
    .line 398
    move-result v12

    .line 399
    const v27, 0x3f733333    # 0.95f

    .line 400
    .line 401
    .line 402
    mul-float v45, v12, v27

    .line 403
    .line 404
    const/4 v12, 0x1

    .line 405
    if-lt v9, v12, :cond_c

    .line 406
    .line 407
    const/16 v12, 0x34

    .line 408
    .line 409
    :goto_8
    move/from16 v35, v0

    .line 410
    .line 411
    const/4 v0, 0x0

    .line 412
    const/16 v2, 0xff

    .line 413
    .line 414
    goto :goto_9

    .line 415
    :cond_c
    const/16 v12, 0x22

    .line 416
    .line 417
    goto :goto_8

    .line 418
    :goto_9
    invoke-static {v12, v0, v2}, Lrg2;->a(III)I

    .line 419
    .line 420
    .line 421
    move-result v12

    .line 422
    invoke-static/range {v37 .. v37}, Landroid/graphics/Color;->red(I)I

    .line 423
    .line 424
    .line 425
    move-result v0

    .line 426
    invoke-static/range {v37 .. v37}, Landroid/graphics/Color;->green(I)I

    .line 427
    .line 428
    .line 429
    move-result v2

    .line 430
    move/from16 v32, v14

    .line 431
    .line 432
    invoke-static/range {v37 .. v37}, Landroid/graphics/Color;->blue(I)I

    .line 433
    .line 434
    .line 435
    move-result v14

    .line 436
    invoke-static {v12, v0, v2, v14}, Landroid/graphics/Color;->argb(IIII)I

    .line 437
    .line 438
    .line 439
    move-result v46

    .line 440
    const/16 v0, 0xff

    .line 441
    .line 442
    const/4 v14, 0x0

    .line 443
    invoke-static {v14, v14, v0}, Lrg2;->a(III)I

    .line 444
    .line 445
    .line 446
    move-result v2

    .line 447
    invoke-static/range {v37 .. v37}, Landroid/graphics/Color;->red(I)I

    .line 448
    .line 449
    .line 450
    move-result v0

    .line 451
    invoke-static/range {v37 .. v37}, Landroid/graphics/Color;->green(I)I

    .line 452
    .line 453
    .line 454
    move-result v12

    .line 455
    invoke-static/range {v37 .. v37}, Landroid/graphics/Color;->blue(I)I

    .line 456
    .line 457
    .line 458
    move-result v14

    .line 459
    invoke-static {v2, v0, v12, v14}, Landroid/graphics/Color;->argb(IIII)I

    .line 460
    .line 461
    .line 462
    move-result v47

    .line 463
    const/16 v44, 0x0

    .line 464
    .line 465
    move-object/from16 v48, v36

    .line 466
    .line 467
    invoke-direct/range {v42 .. v48}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    .line 468
    .line 469
    .line 470
    move-object/from16 v0, v42

    .line 471
    .line 472
    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 473
    .line 474
    .line 475
    invoke-virtual {v10, v15, v6}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 476
    .line 477
    .line 478
    goto :goto_a

    .line 479
    :cond_d
    move/from16 v35, v0

    .line 480
    .line 481
    move/from16 v32, v14

    .line 482
    .line 483
    :goto_a
    new-instance v42, Landroid/graphics/LinearGradient;

    .line 484
    .line 485
    mul-float v46, v35, v24

    .line 486
    .line 487
    const/4 v12, 0x1

    .line 488
    if-lt v9, v12, :cond_e

    .line 489
    .line 490
    const/16 v0, 0x3e

    .line 491
    .line 492
    goto :goto_b

    .line 493
    :cond_e
    const/16 v0, 0x26

    .line 494
    .line 495
    :goto_b
    invoke-static {v0}, Ll82;->a(I)I

    .line 496
    .line 497
    .line 498
    move-result v47

    .line 499
    const/16 v16, 0x0

    .line 500
    .line 501
    invoke-static/range {v16 .. v16}, Ll82;->a(I)I

    .line 502
    .line 503
    .line 504
    move-result v48

    .line 505
    const/16 v43, 0x0

    .line 506
    .line 507
    const/16 v44, 0x0

    .line 508
    .line 509
    const/16 v45, 0x0

    .line 510
    .line 511
    move-object/from16 v49, v36

    .line 512
    .line 513
    invoke-direct/range {v42 .. v49}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 514
    .line 515
    .line 516
    move-object/from16 v0, v42

    .line 517
    .line 518
    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 519
    .line 520
    .line 521
    const/16 v30, 0x0

    .line 522
    .line 523
    const/16 v31, 0x0

    .line 524
    .line 525
    move-object/from16 v34, v6

    .line 526
    .line 527
    move-object/from16 v29, v10

    .line 528
    .line 529
    move/from16 v33, v46

    .line 530
    .line 531
    invoke-virtual/range {v29 .. v34}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 532
    .line 533
    .line 534
    move-object/from16 v2, v29

    .line 535
    .line 536
    move/from16 v0, v32

    .line 537
    .line 538
    const/4 v10, 0x3

    .line 539
    const/4 v12, 0x1

    .line 540
    if-lt v9, v12, :cond_10

    .line 541
    .line 542
    new-instance v29, Landroid/graphics/LinearGradient;

    .line 543
    .line 544
    mul-float v30, v0, v40

    .line 545
    .line 546
    const v12, 0x3f19999a    # 0.6f

    .line 547
    .line 548
    .line 549
    mul-float v32, v0, v12

    .line 550
    .line 551
    const/16 v16, 0x0

    .line 552
    .line 553
    invoke-static/range {v16 .. v16}, Ll82;->a(I)I

    .line 554
    .line 555
    .line 556
    move-result v12

    .line 557
    const/4 v14, 0x2

    .line 558
    if-lt v9, v14, :cond_f

    .line 559
    .line 560
    const/16 v27, 0x22

    .line 561
    .line 562
    goto :goto_c

    .line 563
    :cond_f
    const/16 v14, 0x14

    .line 564
    .line 565
    move/from16 v27, v14

    .line 566
    .line 567
    :goto_c
    invoke-static/range {v27 .. v27}, Ll82;->a(I)I

    .line 568
    .line 569
    .line 570
    move-result v14

    .line 571
    move/from16 v24, v0

    .line 572
    .line 573
    invoke-static/range {v16 .. v16}, Ll82;->a(I)I

    .line 574
    .line 575
    .line 576
    move-result v0

    .line 577
    filled-new-array {v12, v14, v0}, [I

    .line 578
    .line 579
    .line 580
    move-result-object v34

    .line 581
    new-array v0, v10, [F

    .line 582
    .line 583
    fill-array-data v0, :array_0

    .line 584
    .line 585
    .line 586
    const/16 v31, 0x0

    .line 587
    .line 588
    move/from16 v33, v35

    .line 589
    .line 590
    move-object/from16 v35, v0

    .line 591
    .line 592
    invoke-direct/range {v29 .. v36}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 593
    .line 594
    .line 595
    move-object/from16 v0, v29

    .line 596
    .line 597
    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 598
    .line 599
    .line 600
    invoke-virtual {v2, v15, v6}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 601
    .line 602
    .line 603
    goto :goto_d

    .line 604
    :cond_10
    move/from16 v24, v0

    .line 605
    .line 606
    move/from16 v33, v35

    .line 607
    .line 608
    :goto_d
    new-instance v29, Landroid/graphics/LinearGradient;

    .line 609
    .line 610
    const v0, 0x3f3851ec    # 0.72f

    .line 611
    .line 612
    .line 613
    mul-float v31, v33, v0

    .line 614
    .line 615
    const/16 v0, 0xff

    .line 616
    .line 617
    const/4 v14, 0x0

    .line 618
    invoke-static {v14, v14, v0}, Lrg2;->a(III)I

    .line 619
    .line 620
    .line 621
    move-result v12

    .line 622
    invoke-static {v12, v14, v14, v14}, Landroid/graphics/Color;->argb(IIII)I

    .line 623
    .line 624
    .line 625
    move-result v34

    .line 626
    const/16 v12, 0x2e

    .line 627
    .line 628
    invoke-static {v12, v14, v0}, Lrg2;->a(III)I

    .line 629
    .line 630
    .line 631
    move-result v15

    .line 632
    invoke-static {v15, v14, v14, v14}, Landroid/graphics/Color;->argb(IIII)I

    .line 633
    .line 634
    .line 635
    move-result v35

    .line 636
    const/16 v30, 0x0

    .line 637
    .line 638
    const/16 v32, 0x0

    .line 639
    .line 640
    invoke-direct/range {v29 .. v36}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 641
    .line 642
    .line 643
    move-object/from16 v0, v29

    .line 644
    .line 645
    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 646
    .line 647
    .line 648
    move-object/from16 v29, v2

    .line 649
    .line 650
    move-object/from16 v34, v6

    .line 651
    .line 652
    move/from16 v32, v24

    .line 653
    .line 654
    invoke-virtual/range {v29 .. v34}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 655
    .line 656
    .line 657
    move-object/from16 v6, v29

    .line 658
    .line 659
    move/from16 v0, v32

    .line 660
    .line 661
    move/from16 v2, v33

    .line 662
    .line 663
    move-object/from16 v14, v34

    .line 664
    .line 665
    const/4 v15, 0x0

    .line 666
    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 667
    .line 668
    .line 669
    move/from16 v24, v12

    .line 670
    .line 671
    new-instance v12, Landroid/graphics/PorterDuffXfermode;

    .line 672
    .line 673
    sget-object v10, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    .line 674
    .line 675
    invoke-direct {v12, v10}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    .line 676
    .line 677
    .line 678
    invoke-virtual {v14, v12}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 679
    .line 680
    .line 681
    const/4 v10, -0x1

    .line 682
    invoke-virtual {v14, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 683
    .line 684
    .line 685
    const/4 v10, 0x0

    .line 686
    invoke-static {v10, v10, v0, v2, v3}, Lbh2;->a(FFFFF)Landroid/graphics/Path;

    .line 687
    .line 688
    .line 689
    move-result-object v10

    .line 690
    invoke-virtual {v6, v10, v14}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 691
    .line 692
    .line 693
    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 694
    .line 695
    .line 696
    invoke-virtual {v6, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 697
    .line 698
    .line 699
    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    .line 700
    .line 701
    invoke-virtual {v14, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 702
    .line 703
    .line 704
    const v10, 0x3fa66666    # 1.3f

    .line 705
    .line 706
    .line 707
    mul-float v12, v19, v10

    .line 708
    .line 709
    div-float v13, v12, v20

    .line 710
    .line 711
    invoke-virtual {v14, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 712
    .line 713
    .line 714
    new-instance v29, Landroid/graphics/LinearGradient;

    .line 715
    .line 716
    const/16 v15, 0xeb

    .line 717
    .line 718
    invoke-static {v15}, Ll82;->a(I)I

    .line 719
    .line 720
    .line 721
    move-result v15

    .line 722
    move/from16 p2, v10

    .line 723
    .line 724
    invoke-static/range {v24 .. v24}, Ll82;->a(I)I

    .line 725
    .line 726
    .line 727
    move-result v10

    .line 728
    const/16 v19, 0xa0

    .line 729
    .line 730
    invoke-static/range {v19 .. v19}, Ll82;->a(I)I

    .line 731
    .line 732
    .line 733
    move-result v0

    .line 734
    filled-new-array {v15, v10, v0}, [I

    .line 735
    .line 736
    .line 737
    move-result-object v34

    .line 738
    const/4 v0, 0x3

    .line 739
    new-array v0, v0, [F

    .line 740
    .line 741
    fill-array-data v0, :array_1

    .line 742
    .line 743
    .line 744
    const/16 v31, 0x0

    .line 745
    .line 746
    move-object/from16 v35, v0

    .line 747
    .line 748
    invoke-direct/range {v29 .. v36}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 749
    .line 750
    .line 751
    move-object/from16 v2, v29

    .line 752
    .line 753
    move/from16 v0, v32

    .line 754
    .line 755
    invoke-virtual {v14, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 756
    .line 757
    .line 758
    sub-float v2, v0, v13

    .line 759
    .line 760
    sub-float v10, v33, v13

    .line 761
    .line 762
    sub-float v15, v3, v13

    .line 763
    .line 764
    invoke-static {v13, v13, v2, v10, v15}, Lbh2;->a(FFFFF)Landroid/graphics/Path;

    .line 765
    .line 766
    .line 767
    move-result-object v2

    .line 768
    invoke-virtual {v6, v2, v14}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 769
    .line 770
    .line 771
    const v2, 0x3ff33333    # 1.9f

    .line 772
    .line 773
    .line 774
    mul-float/2addr v2, v12

    .line 775
    mul-float v10, v12, v39

    .line 776
    .line 777
    invoke-virtual {v14, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 778
    .line 779
    .line 780
    new-instance v29, Landroid/graphics/LinearGradient;

    .line 781
    .line 782
    const/16 v10, 0x50

    .line 783
    .line 784
    invoke-static {v10}, Ll82;->a(I)I

    .line 785
    .line 786
    .line 787
    move-result v34

    .line 788
    const/16 v16, 0x0

    .line 789
    .line 790
    invoke-static/range {v16 .. v16}, Ll82;->a(I)I

    .line 791
    .line 792
    .line 793
    move-result v35

    .line 794
    const/16 v32, 0x0

    .line 795
    .line 796
    invoke-direct/range {v29 .. v36}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 797
    .line 798
    .line 799
    move-object/from16 v10, v29

    .line 800
    .line 801
    invoke-virtual {v14, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 802
    .line 803
    .line 804
    sub-float v10, v0, v2

    .line 805
    .line 806
    sub-float v13, v33, v2

    .line 807
    .line 808
    sub-float v15, v3, v2

    .line 809
    .line 810
    invoke-static {v2, v2, v10, v13, v15}, Lbh2;->a(FFFFF)Landroid/graphics/Path;

    .line 811
    .line 812
    .line 813
    move-result-object v2

    .line 814
    invoke-virtual {v6, v2, v14}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 815
    .line 816
    .line 817
    const/4 v2, 0x2

    .line 818
    if-lt v9, v2, :cond_11

    .line 819
    .line 820
    const v2, 0x40333333    # 2.8f

    .line 821
    .line 822
    .line 823
    mul-float/2addr v2, v12

    .line 824
    mul-float v12, v12, p2

    .line 825
    .line 826
    invoke-virtual {v14, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 827
    .line 828
    .line 829
    new-instance v29, Landroid/graphics/LinearGradient;

    .line 830
    .line 831
    const/16 v9, 0x5a

    .line 832
    .line 833
    const/16 v10, 0xd7

    .line 834
    .line 835
    const/16 v12, 0x60

    .line 836
    .line 837
    const/16 v13, 0xff

    .line 838
    .line 839
    invoke-static {v12, v9, v10, v13}, Landroid/graphics/Color;->argb(IIII)I

    .line 840
    .line 841
    .line 842
    move-result v9

    .line 843
    const/16 v16, 0x0

    .line 844
    .line 845
    invoke-static/range {v16 .. v16}, Ll82;->a(I)I

    .line 846
    .line 847
    .line 848
    move-result v10

    .line 849
    invoke-static/range {v16 .. v16}, Ll82;->a(I)I

    .line 850
    .line 851
    .line 852
    move-result v12

    .line 853
    const/16 v15, 0x78

    .line 854
    .line 855
    move/from16 v32, v0

    .line 856
    .line 857
    const/16 v0, 0xaf

    .line 858
    .line 859
    move/from16 p2, v3

    .line 860
    .line 861
    const/16 v3, 0x56

    .line 862
    .line 863
    invoke-static {v3, v13, v15, v0}, Landroid/graphics/Color;->argb(IIII)I

    .line 864
    .line 865
    .line 866
    move-result v0

    .line 867
    filled-new-array {v9, v10, v12, v0}, [I

    .line 868
    .line 869
    .line 870
    move-result-object v34

    .line 871
    const/4 v0, 0x4

    .line 872
    new-array v0, v0, [F

    .line 873
    .line 874
    fill-array-data v0, :array_2

    .line 875
    .line 876
    .line 877
    const/16 v30, 0x0

    .line 878
    .line 879
    const/16 v31, 0x0

    .line 880
    .line 881
    move-object/from16 v35, v0

    .line 882
    .line 883
    invoke-direct/range {v29 .. v36}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 884
    .line 885
    .line 886
    move-object/from16 v0, v29

    .line 887
    .line 888
    invoke-virtual {v14, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 889
    .line 890
    .line 891
    sub-float v0, v32, v2

    .line 892
    .line 893
    sub-float v3, v33, v2

    .line 894
    .line 895
    sub-float v9, p2, v2

    .line 896
    .line 897
    invoke-static {v2, v2, v0, v3, v9}, Lbh2;->a(FFFFF)Landroid/graphics/Path;

    .line 898
    .line 899
    .line 900
    move-result-object v0

    .line 901
    invoke-virtual {v6, v0, v14}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 902
    .line 903
    .line 904
    :cond_11
    const/4 v12, 0x0

    .line 905
    invoke-virtual {v14, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 906
    .line 907
    .line 908
    move/from16 v37, v4

    .line 909
    .line 910
    move/from16 v24, v7

    .line 911
    .line 912
    move-object v15, v12

    .line 913
    move-object/from16 v3, v22

    .line 914
    .line 915
    :goto_e
    move/from16 v0, v17

    .line 916
    .line 917
    goto/16 :goto_1c

    .line 918
    .line 919
    :cond_12
    move-object/from16 v41, v2

    .line 920
    .line 921
    move/from16 v17, v14

    .line 922
    .line 923
    invoke-static/range {v41 .. v41}, Lhf2;->a(Lorg/json/JSONObject;)I

    .line 924
    .line 925
    .line 926
    move-result v0

    .line 927
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 928
    .line 929
    .line 930
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 931
    .line 932
    .line 933
    move-result-object v2

    .line 934
    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 935
    .line 936
    .line 937
    move-result-object v2

    .line 938
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 939
    .line 940
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    .line 941
    .line 942
    .line 943
    move-result v6

    .line 944
    int-to-float v6, v6

    .line 945
    mul-float/2addr v6, v2

    .line 946
    div-float v6, v22, v6

    .line 947
    .line 948
    const/high16 v15, 0x3f800000    # 1.0f

    .line 949
    .line 950
    invoke-static {v15, v6}, Ljava/lang/Math;->min(FF)F

    .line 951
    .line 952
    .line 953
    move-result v6

    .line 954
    mul-float/2addr v6, v2

    .line 955
    int-to-float v2, v3

    .line 956
    mul-float/2addr v2, v6

    .line 957
    float-to-int v2, v2

    .line 958
    const/16 v14, 0x8

    .line 959
    .line 960
    invoke-static {v14, v2}, Ljava/lang/Math;->max(II)I

    .line 961
    .line 962
    .line 963
    move-result v2

    .line 964
    int-to-float v3, v4

    .line 965
    mul-float/2addr v3, v6

    .line 966
    float-to-int v3, v3

    .line 967
    invoke-static {v14, v3}, Ljava/lang/Math;->max(II)I

    .line 968
    .line 969
    .line 970
    move-result v3

    .line 971
    int-to-float v13, v2

    .line 972
    int-to-float v14, v3

    .line 973
    sget-object v15, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 974
    .line 975
    invoke-static {v2, v3, v15}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 976
    .line 977
    .line 978
    move-result-object v3

    .line 979
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 980
    .line 981
    .line 982
    new-instance v2, Landroid/graphics/Canvas;

    .line 983
    .line 984
    invoke-direct {v2, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 985
    .line 986
    .line 987
    new-instance v15, Landroid/graphics/RectF;

    .line 988
    .line 989
    move/from16 v22, v0

    .line 990
    .line 991
    const/4 v0, 0x0

    .line 992
    invoke-direct {v15, v0, v0, v13, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 993
    .line 994
    .line 995
    move-object/from16 v38, v3

    .line 996
    .line 997
    move/from16 v37, v4

    .line 998
    .line 999
    const-wide/high16 v3, 0x4038000000000000L    # 24.0

    .line 1000
    .line 1001
    invoke-virtual {v9, v12, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    .line 1002
    .line 1003
    .line 1004
    move-result-wide v3

    .line 1005
    double-to-float v0, v3

    .line 1006
    mul-float/2addr v0, v6

    .line 1007
    new-instance v3, Landroid/graphics/Paint;

    .line 1008
    .line 1009
    const/4 v12, 0x1

    .line 1010
    invoke-direct {v3, v12}, Landroid/graphics/Paint;-><init>(I)V

    .line 1011
    .line 1012
    .line 1013
    invoke-virtual {v9, v8, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1014
    .line 1015
    .line 1016
    move-result-object v4

    .line 1017
    const/16 v12, 0x1c

    .line 1018
    .line 1019
    move-object/from16 v18, v4

    .line 1020
    .line 1021
    const/16 v4, 0x1e

    .line 1022
    .line 1023
    move/from16 v19, v6

    .line 1024
    .line 1025
    const/16 v6, 0xe6

    .line 1026
    .line 1027
    invoke-static {v6, v12, v12, v4}, Landroid/graphics/Color;->argb(IIII)I

    .line 1028
    .line 1029
    .line 1030
    move-result v12

    .line 1031
    if-eqz v18, :cond_14

    .line 1032
    .line 1033
    :try_start_1
    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->length()I

    .line 1034
    .line 1035
    .line 1036
    move-result v6

    .line 1037
    if-nez v6, :cond_13

    .line 1038
    .line 1039
    goto :goto_f

    .line 1040
    :cond_13
    invoke-static/range {v18 .. v18}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 1041
    .line 1042
    .line 1043
    move-result v12
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1044
    :catch_1
    :cond_14
    :goto_f
    move/from16 v34, v12

    .line 1045
    .line 1046
    const-string v6, "bg2"

    .line 1047
    .line 1048
    invoke-virtual {v9, v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1049
    .line 1050
    .line 1051
    move-result-object v6

    .line 1052
    if-eqz v6, :cond_16

    .line 1053
    .line 1054
    :try_start_2
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 1055
    .line 1056
    .line 1057
    move-result v12

    .line 1058
    if-nez v12, :cond_15

    .line 1059
    .line 1060
    goto :goto_11

    .line 1061
    :cond_15
    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 1062
    .line 1063
    .line 1064
    move-result v6
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_2

    .line 1065
    move/from16 v35, v6

    .line 1066
    .line 1067
    :goto_10
    const/4 v12, 0x0

    .line 1068
    goto :goto_12

    .line 1069
    :catch_2
    :cond_16
    :goto_11
    move/from16 v35, v34

    .line 1070
    .line 1071
    goto :goto_10

    .line 1072
    :goto_12
    invoke-virtual {v2, v15, v12}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;)I

    .line 1073
    .line 1074
    .line 1075
    move-result v6

    .line 1076
    new-instance v29, Landroid/graphics/LinearGradient;

    .line 1077
    .line 1078
    sget-object v48, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 1079
    .line 1080
    const/16 v30, 0x0

    .line 1081
    .line 1082
    const/16 v31, 0x0

    .line 1083
    .line 1084
    const/16 v32, 0x0

    .line 1085
    .line 1086
    move/from16 v33, v14

    .line 1087
    .line 1088
    move-object/from16 v36, v48

    .line 1089
    .line 1090
    invoke-direct/range {v29 .. v36}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 1091
    .line 1092
    .line 1093
    move-object/from16 v14, v29

    .line 1094
    .line 1095
    move/from16 v12, v33

    .line 1096
    .line 1097
    invoke-virtual {v3, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1098
    .line 1099
    .line 1100
    invoke-virtual {v2, v15, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1101
    .line 1102
    .line 1103
    const-string v14, "glow"

    .line 1104
    .line 1105
    const/4 v4, 0x0

    .line 1106
    invoke-virtual {v9, v14, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 1107
    .line 1108
    .line 1109
    move-result v14

    .line 1110
    if-lez v14, :cond_17

    .line 1111
    .line 1112
    new-instance v42, Landroid/graphics/RadialGradient;

    .line 1113
    .line 1114
    mul-float v43, v13, v24

    .line 1115
    .line 1116
    const v16, 0x3f866666    # 1.05f

    .line 1117
    .line 1118
    .line 1119
    mul-float v44, v12, v16

    .line 1120
    .line 1121
    invoke-static {v13, v12}, Ljava/lang/Math;->max(FF)F

    .line 1122
    .line 1123
    .line 1124
    move-result v16

    .line 1125
    const v24, 0x3f666666    # 0.9f

    .line 1126
    .line 1127
    .line 1128
    mul-float v45, v16, v24

    .line 1129
    .line 1130
    move/from16 v32, v13

    .line 1131
    .line 1132
    const/16 v13, 0xff

    .line 1133
    .line 1134
    invoke-static {v14, v4, v13}, Lrg2;->a(III)I

    .line 1135
    .line 1136
    .line 1137
    move-result v14

    .line 1138
    invoke-static/range {v22 .. v22}, Landroid/graphics/Color;->red(I)I

    .line 1139
    .line 1140
    .line 1141
    move-result v13

    .line 1142
    invoke-static/range {v22 .. v22}, Landroid/graphics/Color;->green(I)I

    .line 1143
    .line 1144
    .line 1145
    move-result v4

    .line 1146
    move/from16 v24, v7

    .line 1147
    .line 1148
    invoke-static/range {v22 .. v22}, Landroid/graphics/Color;->blue(I)I

    .line 1149
    .line 1150
    .line 1151
    move-result v7

    .line 1152
    invoke-static {v14, v13, v4, v7}, Landroid/graphics/Color;->argb(IIII)I

    .line 1153
    .line 1154
    .line 1155
    move-result v46

    .line 1156
    invoke-static/range {v22 .. v22}, Landroid/graphics/Color;->red(I)I

    .line 1157
    .line 1158
    .line 1159
    move-result v4

    .line 1160
    invoke-static/range {v22 .. v22}, Landroid/graphics/Color;->green(I)I

    .line 1161
    .line 1162
    .line 1163
    move-result v7

    .line 1164
    invoke-static/range {v22 .. v22}, Landroid/graphics/Color;->blue(I)I

    .line 1165
    .line 1166
    .line 1167
    move-result v13

    .line 1168
    const/4 v14, 0x0

    .line 1169
    invoke-static {v14, v4, v7, v13}, Landroid/graphics/Color;->argb(IIII)I

    .line 1170
    .line 1171
    .line 1172
    move-result v47

    .line 1173
    invoke-direct/range {v42 .. v48}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    .line 1174
    .line 1175
    .line 1176
    move-object/from16 v4, v42

    .line 1177
    .line 1178
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1179
    .line 1180
    .line 1181
    invoke-virtual {v2, v15, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1182
    .line 1183
    .line 1184
    goto :goto_13

    .line 1185
    :cond_17
    move v14, v4

    .line 1186
    move/from16 v24, v7

    .line 1187
    .line 1188
    move/from16 v32, v13

    .line 1189
    .line 1190
    :goto_13
    const-string v4, "shine"

    .line 1191
    .line 1192
    invoke-virtual {v9, v4, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 1193
    .line 1194
    .line 1195
    move-result v4

    .line 1196
    if-lez v4, :cond_18

    .line 1197
    .line 1198
    new-instance v42, Landroid/graphics/LinearGradient;

    .line 1199
    .line 1200
    const v7, 0x3ee66666    # 0.45f

    .line 1201
    .line 1202
    .line 1203
    mul-float v46, v12, v7

    .line 1204
    .line 1205
    const/16 v13, 0xff

    .line 1206
    .line 1207
    invoke-static {v4, v14, v13}, Lrg2;->a(III)I

    .line 1208
    .line 1209
    .line 1210
    move-result v4

    .line 1211
    invoke-static {v4, v13, v13, v13}, Landroid/graphics/Color;->argb(IIII)I

    .line 1212
    .line 1213
    .line 1214
    move-result v47

    .line 1215
    move-object/from16 v49, v48

    .line 1216
    .line 1217
    invoke-static {v14, v13, v13, v13}, Landroid/graphics/Color;->argb(IIII)I

    .line 1218
    .line 1219
    .line 1220
    move-result v48

    .line 1221
    const/16 v43, 0x0

    .line 1222
    .line 1223
    const/16 v44, 0x0

    .line 1224
    .line 1225
    const/16 v45, 0x0

    .line 1226
    .line 1227
    invoke-direct/range {v42 .. v49}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 1228
    .line 1229
    .line 1230
    move-object/from16 v4, v42

    .line 1231
    .line 1232
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1233
    .line 1234
    .line 1235
    const/16 v30, 0x0

    .line 1236
    .line 1237
    const/16 v31, 0x0

    .line 1238
    .line 1239
    move-object/from16 v29, v2

    .line 1240
    .line 1241
    move-object/from16 v34, v3

    .line 1242
    .line 1243
    move/from16 v33, v46

    .line 1244
    .line 1245
    invoke-virtual/range {v29 .. v34}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1246
    .line 1247
    .line 1248
    move-object/from16 v3, v29

    .line 1249
    .line 1250
    move-object/from16 v4, v34

    .line 1251
    .line 1252
    :goto_14
    move/from16 v2, v32

    .line 1253
    .line 1254
    const/4 v15, 0x0

    .line 1255
    goto :goto_15

    .line 1256
    :cond_18
    move-object v4, v3

    .line 1257
    move-object v3, v2

    .line 1258
    goto :goto_14

    .line 1259
    :goto_15
    invoke-virtual {v4, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1260
    .line 1261
    .line 1262
    const-string v7, "dots"

    .line 1263
    .line 1264
    const/4 v14, 0x0

    .line 1265
    invoke-virtual {v9, v7, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 1266
    .line 1267
    .line 1268
    move-result v7

    .line 1269
    if-eqz v7, :cond_1c

    .line 1270
    .line 1271
    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1272
    .line 1273
    .line 1274
    move-result-object v7

    .line 1275
    if-eqz v7, :cond_1a

    .line 1276
    .line 1277
    :try_start_3
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 1278
    .line 1279
    .line 1280
    move-result v10

    .line 1281
    if-nez v10, :cond_19

    .line 1282
    .line 1283
    goto :goto_16

    .line 1284
    :cond_19
    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 1285
    .line 1286
    .line 1287
    move-result v10
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_3

    .line 1288
    goto :goto_17

    .line 1289
    :catch_3
    :cond_1a
    :goto_16
    const/4 v10, -0x1

    .line 1290
    :goto_17
    invoke-static {v10}, Landroid/graphics/Color;->red(I)I

    .line 1291
    .line 1292
    .line 1293
    move-result v7

    .line 1294
    invoke-static {v10}, Landroid/graphics/Color;->green(I)I

    .line 1295
    .line 1296
    .line 1297
    move-result v13

    .line 1298
    invoke-static {v10}, Landroid/graphics/Color;->blue(I)I

    .line 1299
    .line 1300
    .line 1301
    move-result v10

    .line 1302
    const/16 v14, 0x1e

    .line 1303
    .line 1304
    invoke-static {v14, v7, v13, v10}, Landroid/graphics/Color;->argb(IIII)I

    .line 1305
    .line 1306
    .line 1307
    move-result v7

    .line 1308
    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 1309
    .line 1310
    .line 1311
    const/high16 v7, 0x40e00000    # 7.0f

    .line 1312
    .line 1313
    mul-float v7, v7, v19

    .line 1314
    .line 1315
    const v10, 0x3f59999a    # 0.85f

    .line 1316
    .line 1317
    .line 1318
    mul-float v10, v10, v19

    .line 1319
    .line 1320
    div-float v13, v7, v20

    .line 1321
    .line 1322
    move v14, v13

    .line 1323
    :goto_18
    cmpg-float v15, v14, v12

    .line 1324
    .line 1325
    if-gez v15, :cond_1c

    .line 1326
    .line 1327
    move v15, v13

    .line 1328
    :goto_19
    cmpg-float v18, v15, v2

    .line 1329
    .line 1330
    if-gez v18, :cond_1b

    .line 1331
    .line 1332
    invoke-virtual {v3, v15, v14, v10, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1333
    .line 1334
    .line 1335
    add-float/2addr v15, v7

    .line 1336
    goto :goto_19

    .line 1337
    :cond_1b
    add-float/2addr v14, v7

    .line 1338
    goto :goto_18

    .line 1339
    :cond_1c
    new-instance v7, Landroid/graphics/PorterDuffXfermode;

    .line 1340
    .line 1341
    sget-object v10, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    .line 1342
    .line 1343
    invoke-direct {v7, v10}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    .line 1344
    .line 1345
    .line 1346
    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 1347
    .line 1348
    .line 1349
    const/4 v10, -0x1

    .line 1350
    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 1351
    .line 1352
    .line 1353
    const/4 v10, 0x0

    .line 1354
    invoke-static {v10, v10, v2, v12, v0}, Lbh2;->a(FFFFF)Landroid/graphics/Path;

    .line 1355
    .line 1356
    .line 1357
    move-result-object v7

    .line 1358
    invoke-virtual {v3, v7, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1359
    .line 1360
    .line 1361
    const/4 v15, 0x0

    .line 1362
    invoke-virtual {v4, v15}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 1363
    .line 1364
    .line 1365
    invoke-virtual {v3, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1366
    .line 1367
    .line 1368
    const-string v6, "edge"

    .line 1369
    .line 1370
    invoke-virtual {v9, v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1371
    .line 1372
    .line 1373
    move-result-object v6

    .line 1374
    if-eqz v6, :cond_1e

    .line 1375
    .line 1376
    :try_start_4
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 1377
    .line 1378
    .line 1379
    move-result v7

    .line 1380
    if-nez v7, :cond_1d

    .line 1381
    .line 1382
    goto :goto_1a

    .line 1383
    :cond_1d
    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 1384
    .line 1385
    .line 1386
    move-result v14
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_4

    .line 1387
    goto :goto_1b

    .line 1388
    :catch_4
    :cond_1e
    :goto_1a
    const/4 v14, 0x0

    .line 1389
    :goto_1b
    invoke-static {v14}, Landroid/graphics/Color;->alpha(I)I

    .line 1390
    .line 1391
    .line 1392
    move-result v6

    .line 1393
    if-lez v6, :cond_1f

    .line 1394
    .line 1395
    const/high16 v27, 0x3f800000    # 1.0f

    .line 1396
    .line 1397
    mul-float v6, v19, v27

    .line 1398
    .line 1399
    div-float v7, v6, v20

    .line 1400
    .line 1401
    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    .line 1402
    .line 1403
    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1404
    .line 1405
    .line 1406
    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1407
    .line 1408
    .line 1409
    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 1410
    .line 1411
    .line 1412
    sub-float v13, v2, v7

    .line 1413
    .line 1414
    sub-float v14, v12, v7

    .line 1415
    .line 1416
    sub-float/2addr v0, v7

    .line 1417
    invoke-static {v7, v7, v13, v14, v0}, Lbh2;->a(FFFFF)Landroid/graphics/Path;

    .line 1418
    .line 1419
    .line 1420
    move-result-object v0

    .line 1421
    invoke-virtual {v3, v0, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1422
    .line 1423
    .line 1424
    :cond_1f
    move-object/from16 v3, v38

    .line 1425
    .line 1426
    goto/16 :goto_e

    .line 1427
    .line 1428
    :goto_1c
    invoke-virtual {v5, v0, v3}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    .line 1429
    .line 1430
    .line 1431
    invoke-static {v1, v8}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 1432
    .line 1433
    .line 1434
    move-result v0

    .line 1435
    if-eqz p3, :cond_20

    .line 1436
    .line 1437
    new-instance v2, Ljava/lang/StringBuilder;

    .line 1438
    .line 1439
    const-string v3, "lindy-glass:"

    .line 1440
    .line 1441
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1442
    .line 1443
    .line 1444
    move/from16 v7, v24

    .line 1445
    .line 1446
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 1447
    .line 1448
    .line 1449
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1450
    .line 1451
    .line 1452
    move-result-object v12

    .line 1453
    goto :goto_1d

    .line 1454
    :cond_20
    move-object v12, v15

    .line 1455
    :goto_1d
    invoke-virtual {v5, v0, v12}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    .line 1456
    .line 1457
    .line 1458
    const-string v0, "stamp"

    .line 1459
    .line 1460
    invoke-static {v1, v0}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 1461
    .line 1462
    .line 1463
    move-result v2

    .line 1464
    const-string v3, "ts"

    .line 1465
    .line 1466
    const-wide/16 v6, 0x0

    .line 1467
    .line 1468
    move-object/from16 v4, v41

    .line 1469
    .line 1470
    invoke-virtual {v4, v3, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    .line 1471
    .line 1472
    .line 1473
    move-result-wide v8

    .line 1474
    cmp-long v3, v8, v6

    .line 1475
    .line 1476
    if-nez v3, :cond_21

    .line 1477
    .line 1478
    goto :goto_20

    .line 1479
    :cond_21
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 1480
    .line 1481
    .line 1482
    move-result-object v3

    .line 1483
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 1484
    .line 1485
    .line 1486
    move-result-object v6

    .line 1487
    invoke-virtual {v6, v8, v9}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1488
    .line 1489
    .line 1490
    const/4 v12, 0x1

    .line 1491
    invoke-virtual {v3, v12}, Ljava/util/Calendar;->get(I)I

    .line 1492
    .line 1493
    .line 1494
    move-result v7

    .line 1495
    invoke-virtual {v6, v12}, Ljava/util/Calendar;->get(I)I

    .line 1496
    .line 1497
    .line 1498
    move-result v10

    .line 1499
    if-ne v7, v10, :cond_22

    .line 1500
    .line 1501
    const/4 v7, 0x6

    .line 1502
    invoke-virtual {v3, v7}, Ljava/util/Calendar;->get(I)I

    .line 1503
    .line 1504
    .line 1505
    move-result v3

    .line 1506
    invoke-virtual {v6, v7}, Ljava/util/Calendar;->get(I)I

    .line 1507
    .line 1508
    .line 1509
    move-result v6

    .line 1510
    if-ne v3, v6, :cond_22

    .line 1511
    .line 1512
    move v13, v12

    .line 1513
    goto :goto_1e

    .line 1514
    :cond_22
    const/4 v13, 0x0

    .line 1515
    :goto_1e
    new-instance v3, Ljava/text/SimpleDateFormat;

    .line 1516
    .line 1517
    if-eqz v13, :cond_23

    .line 1518
    .line 1519
    const-string v6, "HH:mm"

    .line 1520
    .line 1521
    goto :goto_1f

    .line 1522
    :cond_23
    const-string v6, "dd.MM."

    .line 1523
    .line 1524
    :goto_1f
    sget-object v7, Ljava/util/Locale;->GERMANY:Ljava/util/Locale;

    .line 1525
    .line 1526
    invoke-direct {v3, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1527
    .line 1528
    .line 1529
    new-instance v6, Ljava/util/Date;

    .line 1530
    .line 1531
    invoke-direct {v6, v8, v9}, Ljava/util/Date;-><init>(J)V

    .line 1532
    .line 1533
    .line 1534
    invoke-virtual {v3, v6}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    .line 1535
    .line 1536
    .line 1537
    move-result-object v11

    .line 1538
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1539
    .line 1540
    .line 1541
    :goto_20
    invoke-virtual {v5, v2, v11}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 1542
    .line 1543
    .line 1544
    const-string v2, "in"

    .line 1545
    .line 1546
    const/4 v14, 0x0

    .line 1547
    invoke-virtual {v4, v2, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 1548
    .line 1549
    .line 1550
    move-result v3

    .line 1551
    const-string v6, "msg"

    .line 1552
    .line 1553
    if-eqz v3, :cond_24

    .line 1554
    .line 1555
    const-string v2, "content"

    .line 1556
    .line 1557
    invoke-static {v1, v2}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 1558
    .line 1559
    .line 1560
    move-result v2

    .line 1561
    invoke-virtual {v5, v2, v14}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 1562
    .line 1563
    .line 1564
    invoke-static {v1, v6}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 1565
    .line 1566
    .line 1567
    move-result v2

    .line 1568
    const/16 v14, 0x8

    .line 1569
    .line 1570
    invoke-virtual {v5, v2, v14}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 1571
    .line 1572
    .line 1573
    move-object/from16 v3, p0

    .line 1574
    .line 1575
    move/from16 v2, v37

    .line 1576
    .line 1577
    invoke-virtual {v3, v1, v5, v4, v2}, Ldm0;->b(Landroid/content/Context;Landroid/widget/RemoteViews;Lorg/json/JSONObject;I)V

    .line 1578
    .line 1579
    .line 1580
    :goto_21
    const/16 v28, 0xff

    .line 1581
    .line 1582
    goto :goto_23

    .line 1583
    :cond_24
    move-object/from16 v3, p0

    .line 1584
    .line 1585
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 1586
    .line 1587
    .line 1588
    move-result v2

    .line 1589
    if-eqz v2, :cond_25

    .line 1590
    .line 1591
    const-string v2, "Bitte in LIndy anmelden"

    .line 1592
    .line 1593
    goto :goto_22

    .line 1594
    :cond_25
    const-string v2, "\u00d6ffne LIndy einmal"

    .line 1595
    .line 1596
    :goto_22
    invoke-static {v1, v5, v2}, Ldm0;->h(Landroid/content/Context;Landroid/widget/RemoteViews;Ljava/lang/String;)V

    .line 1597
    .line 1598
    .line 1599
    goto :goto_21

    .line 1600
    :goto_23
    invoke-static/range {v28 .. v28}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1601
    .line 1602
    .line 1603
    move-result-object v2

    .line 1604
    new-instance v4, Lbv0;

    .line 1605
    .line 1606
    const-string v7, "title"

    .line 1607
    .line 1608
    invoke-direct {v4, v7, v2}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1609
    .line 1610
    .line 1611
    const/16 v7, 0xbf

    .line 1612
    .line 1613
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1614
    .line 1615
    .line 1616
    move-result-object v7

    .line 1617
    new-instance v8, Lbv0;

    .line 1618
    .line 1619
    invoke-direct {v8, v0, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1620
    .line 1621
    .line 1622
    const/16 v21, 0xe6

    .line 1623
    .line 1624
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1625
    .line 1626
    .line 1627
    move-result-object v0

    .line 1628
    new-instance v7, Lbv0;

    .line 1629
    .line 1630
    invoke-direct {v7, v6, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1631
    .line 1632
    .line 1633
    new-instance v6, Lbv0;

    .line 1634
    .line 1635
    const-string v9, "ds"

    .line 1636
    .line 1637
    invoke-direct {v6, v9, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1638
    .line 1639
    .line 1640
    const/16 v9, 0xcc

    .line 1641
    .line 1642
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1643
    .line 1644
    .line 1645
    move-result-object v9

    .line 1646
    new-instance v10, Lbv0;

    .line 1647
    .line 1648
    const-string v11, "none"

    .line 1649
    .line 1650
    invoke-direct {v10, v11, v9}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1651
    .line 1652
    .line 1653
    new-instance v9, Lbv0;

    .line 1654
    .line 1655
    const-string v11, "tk"

    .line 1656
    .line 1657
    invoke-direct {v9, v11, v2}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1658
    .line 1659
    .line 1660
    new-instance v11, Lbv0;

    .line 1661
    .line 1662
    const-string v12, "tn"

    .line 1663
    .line 1664
    invoke-direct {v11, v12, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1665
    .line 1666
    .line 1667
    const/16 v12, 0xd9

    .line 1668
    .line 1669
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1670
    .line 1671
    .line 1672
    move-result-object v12

    .line 1673
    new-instance v13, Lbv0;

    .line 1674
    .line 1675
    const-string v14, "t2"

    .line 1676
    .line 1677
    invoke-direct {v13, v14, v12}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1678
    .line 1679
    .line 1680
    new-instance v14, Lbv0;

    .line 1681
    .line 1682
    const-string v15, "t3"

    .line 1683
    .line 1684
    invoke-direct {v14, v15, v12}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1685
    .line 1686
    .line 1687
    new-instance v15, Lbv0;

    .line 1688
    .line 1689
    move-object/from16 v22, v4

    .line 1690
    .line 1691
    const-string v4, "qt"

    .line 1692
    .line 1693
    invoke-direct {v15, v4, v2}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1694
    .line 1695
    .line 1696
    new-instance v4, Lbv0;

    .line 1697
    .line 1698
    move-object/from16 v25, v6

    .line 1699
    .line 1700
    const-string v6, "qs"

    .line 1701
    .line 1702
    invoke-direct {v4, v6, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1703
    .line 1704
    .line 1705
    new-instance v0, Lbv0;

    .line 1706
    .line 1707
    const-string v6, "qpt"

    .line 1708
    .line 1709
    invoke-direct {v0, v6, v2}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1710
    .line 1711
    .line 1712
    new-instance v2, Lbv0;

    .line 1713
    .line 1714
    const-string v6, "r0c"

    .line 1715
    .line 1716
    invoke-direct {v2, v6, v12}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1717
    .line 1718
    .line 1719
    new-instance v6, Lbv0;

    .line 1720
    .line 1721
    move-object/from16 v33, v0

    .line 1722
    .line 1723
    const-string v0, "r1c"

    .line 1724
    .line 1725
    invoke-direct {v6, v0, v12}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1726
    .line 1727
    .line 1728
    new-instance v0, Lbv0;

    .line 1729
    .line 1730
    move-object/from16 v34, v2

    .line 1731
    .line 1732
    const-string v2, "r2c"

    .line 1733
    .line 1734
    invoke-direct {v0, v2, v12}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1735
    .line 1736
    .line 1737
    new-instance v2, Lbv0;

    .line 1738
    .line 1739
    move-object/from16 v36, v0

    .line 1740
    .line 1741
    const-string v0, "r3c"

    .line 1742
    .line 1743
    invoke-direct {v2, v0, v12}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1744
    .line 1745
    .line 1746
    move-object/from16 v37, v2

    .line 1747
    .line 1748
    move-object/from16 v32, v4

    .line 1749
    .line 1750
    move-object/from16 v35, v6

    .line 1751
    .line 1752
    move-object/from16 v24, v7

    .line 1753
    .line 1754
    move-object/from16 v23, v8

    .line 1755
    .line 1756
    move-object/from16 v27, v9

    .line 1757
    .line 1758
    move-object/from16 v26, v10

    .line 1759
    .line 1760
    move-object/from16 v28, v11

    .line 1761
    .line 1762
    move-object/from16 v29, v13

    .line 1763
    .line 1764
    move-object/from16 v30, v14

    .line 1765
    .line 1766
    move-object/from16 v31, v15

    .line 1767
    .line 1768
    filled-new-array/range {v22 .. v37}, [Lbv0;

    .line 1769
    .line 1770
    .line 1771
    move-result-object v0

    .line 1772
    invoke-static {v0}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 1773
    .line 1774
    .line 1775
    move-result-object v0

    .line 1776
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 1777
    .line 1778
    .line 1779
    move-result-object v0

    .line 1780
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 1781
    .line 1782
    .line 1783
    move-result-object v0

    .line 1784
    :cond_26
    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 1785
    .line 1786
    .line 1787
    move-result v2

    .line 1788
    if-eqz v2, :cond_27

    .line 1789
    .line 1790
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1791
    .line 1792
    .line 1793
    move-result-object v2

    .line 1794
    check-cast v2, Ljava/util/Map$Entry;

    .line 1795
    .line 1796
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 1797
    .line 1798
    .line 1799
    move-result-object v4

    .line 1800
    check-cast v4, Ljava/lang/String;

    .line 1801
    .line 1802
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 1803
    .line 1804
    .line 1805
    move-result-object v2

    .line 1806
    check-cast v2, Ljava/lang/Number;

    .line 1807
    .line 1808
    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    .line 1809
    .line 1810
    .line 1811
    move-result v2

    .line 1812
    invoke-static {v1, v4}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 1813
    .line 1814
    .line 1815
    move-result v4

    .line 1816
    if-eqz v4, :cond_26

    .line 1817
    .line 1818
    iget v6, v3, Ldm0;->a:I

    .line 1819
    .line 1820
    invoke-static {v6}, Landroid/graphics/Color;->red(I)I

    .line 1821
    .line 1822
    .line 1823
    move-result v6

    .line 1824
    iget v7, v3, Ldm0;->a:I

    .line 1825
    .line 1826
    invoke-static {v7}, Landroid/graphics/Color;->green(I)I

    .line 1827
    .line 1828
    .line 1829
    move-result v7

    .line 1830
    iget v8, v3, Ldm0;->a:I

    .line 1831
    .line 1832
    invoke-static {v8}, Landroid/graphics/Color;->blue(I)I

    .line 1833
    .line 1834
    .line 1835
    move-result v8

    .line 1836
    invoke-static {v2, v6, v7, v8}, Landroid/graphics/Color;->argb(IIII)I

    .line 1837
    .line 1838
    .line 1839
    move-result v2

    .line 1840
    invoke-virtual {v5, v4, v2}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 1841
    .line 1842
    .line 1843
    goto :goto_24

    .line 1844
    :cond_27
    const-string v0, "qpb"

    .line 1845
    .line 1846
    invoke-static {v1, v0}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 1847
    .line 1848
    .line 1849
    move-result v0

    .line 1850
    if-eqz v0, :cond_28

    .line 1851
    .line 1852
    const-string v2, "setColorFilter"

    .line 1853
    .line 1854
    iget v4, v3, Ldm0;->a:I

    .line 1855
    .line 1856
    invoke-virtual {v5, v0, v2, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 1857
    .line 1858
    .line 1859
    :cond_28
    const-string v0, "root"

    .line 1860
    .line 1861
    invoke-static {v1, v0}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 1862
    .line 1863
    .line 1864
    move-result v0

    .line 1865
    invoke-virtual {v3}, Ldm0;->c()Ljava/lang/String;

    .line 1866
    .line 1867
    .line 1868
    move-result-object v2

    .line 1869
    invoke-virtual {v3}, Ldm0;->g()I

    .line 1870
    .line 1871
    .line 1872
    move-result v3

    .line 1873
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1874
    .line 1875
    .line 1876
    new-instance v4, Landroid/content/Intent;

    .line 1877
    .line 1878
    const-class v6, Lat/noah/mindy_glass/MainActivity;

    .line 1879
    .line 1880
    invoke-direct {v4, v1, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1881
    .line 1882
    .line 1883
    const-string v6, "at.lindy.WIDGET_ACTION"

    .line 1884
    .line 1885
    invoke-virtual {v4, v6}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1886
    .line 1887
    .line 1888
    const-string v6, "lindy_action"

    .line 1889
    .line 1890
    invoke-virtual {v4, v6, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1891
    .line 1892
    .line 1893
    const/high16 v2, 0x34000000

    .line 1894
    .line 1895
    invoke-virtual {v4, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1896
    .line 1897
    .line 1898
    const/high16 v2, 0xc000000

    .line 1899
    .line 1900
    invoke-static {v1, v3, v4, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 1901
    .line 1902
    .line 1903
    move-result-object v1

    .line 1904
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1905
    .line 1906
    .line 1907
    invoke-virtual {v5, v0, v1}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 1908
    .line 1909
    .line 1910
    return-object v5

    .line 1911
    :array_0
    .array-data 4
        0x3e4ccccd    # 0.2f
        0x3f000000    # 0.5f
        0x3f4ccccd    # 0.8f
    .end array-data

    .line 1912
    .line 1913
    .line 1914
    .line 1915
    .line 1916
    .line 1917
    .line 1918
    .line 1919
    .line 1920
    .line 1921
    :array_1
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    .line 1922
    .line 1923
    .line 1924
    .line 1925
    .line 1926
    .line 1927
    .line 1928
    .line 1929
    .line 1930
    .line 1931
    :array_2
    .array-data 4
        0x0
        0x3e8f5c29    # 0.28f
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public abstract b(Landroid/content/Context;Landroid/widget/RemoteViews;Lorg/json/JSONObject;I)V
.end method

.method public abstract c()Ljava/lang/String;
.end method

.method public abstract d()I
.end method

.method public abstract e()I
.end method

.method public abstract f()Ljava/lang/String;
.end method

.method public abstract g()I
.end method

.method public final i(Landroid/content/Context;Landroid/widget/RemoteViews;Lorg/json/JSONArray;IIZ)I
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
    move-object/from16 v3, p3

    .line 8
    .line 9
    const/4 v4, 0x0

    .line 10
    move v5, v4

    .line 11
    move v6, v5

    .line 12
    :goto_0
    const/4 v7, 0x4

    .line 13
    if-ge v5, v7, :cond_8

    .line 14
    .line 15
    new-instance v7, Ljava/lang/StringBuilder;

    .line 16
    .line 17
    const-string v8, "r"

    .line 18
    .line 19
    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v7

    .line 29
    invoke-static {v1, v7}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 30
    .line 31
    .line 32
    move-result v7

    .line 33
    const/4 v9, 0x0

    .line 34
    move/from16 v10, p4

    .line 35
    .line 36
    if-ge v5, v10, :cond_0

    .line 37
    .line 38
    if-eqz v3, :cond_0

    .line 39
    .line 40
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 41
    .line 42
    .line 43
    move-result-object v9

    .line 44
    :cond_0
    const/16 v11, 0x8

    .line 45
    .line 46
    if-nez v9, :cond_1

    .line 47
    .line 48
    invoke-virtual {v2, v7, v11}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 49
    .line 50
    .line 51
    move v15, v4

    .line 52
    move v4, v5

    .line 53
    goto/16 :goto_5

    .line 54
    .line 55
    :cond_1
    add-int/lit8 v6, v6, 0x1

    .line 56
    .line 57
    invoke-virtual {v2, v7, v4}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 58
    .line 59
    .line 60
    const-string v7, "bc"

    .line 61
    .line 62
    const-string v12, ""

    .line 63
    .line 64
    invoke-virtual {v9, v7, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v7

    .line 68
    if-eqz v7, :cond_3

    .line 69
    .line 70
    :try_start_0
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 71
    .line 72
    .line 73
    move-result v13

    .line 74
    if-nez v13, :cond_2

    .line 75
    .line 76
    goto :goto_1

    .line 77
    :cond_2
    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 78
    .line 79
    .line 80
    move-result v7
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 81
    goto :goto_2

    .line 82
    :catch_0
    :cond_3
    :goto_1
    move/from16 v7, p5

    .line 83
    .line 84
    :goto_2
    new-instance v13, Ljava/lang/StringBuilder;

    .line 85
    .line 86
    invoke-direct {v13, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    const-string v14, "b"

    .line 93
    .line 94
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v13

    .line 101
    invoke-static {v1, v13}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 102
    .line 103
    .line 104
    move-result v13

    .line 105
    const-string v15, "setColorFilter"

    .line 106
    .line 107
    invoke-virtual {v2, v13, v15, v7}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 108
    .line 109
    .line 110
    new-instance v13, Ljava/lang/StringBuilder;

    .line 111
    .line 112
    invoke-direct {v13, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    const-string v15, "h"

    .line 119
    .line 120
    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v13

    .line 127
    invoke-static {v1, v13}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 128
    .line 129
    .line 130
    move-result v13

    .line 131
    invoke-virtual {v9, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v11

    .line 135
    invoke-virtual {v2, v13, v11}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 136
    .line 137
    .line 138
    new-instance v11, Ljava/lang/StringBuilder;

    .line 139
    .line 140
    invoke-direct {v11, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 144
    .line 145
    .line 146
    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
    .line 148
    .line 149
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v11

    .line 153
    invoke-static {v1, v11}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 154
    .line 155
    .line 156
    move-result v11

    .line 157
    invoke-static {v7}, Landroid/graphics/Color;->red(I)I

    .line 158
    .line 159
    .line 160
    move-result v13

    .line 161
    move/from16 v16, v5

    .line 162
    .line 163
    int-to-double v4, v13

    .line 164
    const-wide v17, 0x3fcb367a0f9096bcL    # 0.2126

    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    mul-double v4, v4, v17

    .line 170
    .line 171
    invoke-static {v7}, Landroid/graphics/Color;->green(I)I

    .line 172
    .line 173
    .line 174
    move-result v13

    .line 175
    move-wide/from16 v17, v4

    .line 176
    .line 177
    int-to-double v3, v13

    .line 178
    const-wide v19, 0x3fe6e2eb1c432ca5L    # 0.7152

    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    mul-double v3, v3, v19

    .line 184
    .line 185
    add-double v3, v3, v17

    .line 186
    .line 187
    invoke-static {v7}, Landroid/graphics/Color;->blue(I)I

    .line 188
    .line 189
    .line 190
    move-result v5

    .line 191
    move-wide/from16 v17, v3

    .line 192
    .line 193
    int-to-double v3, v5

    .line 194
    const-wide v19, 0x3fb27bb2fec56d5dL    # 0.0722

    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    mul-double v3, v3, v19

    .line 200
    .line 201
    add-double v3, v3, v17

    .line 202
    .line 203
    const-wide v17, 0x406fe00000000000L    # 255.0

    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    div-double v3, v3, v17

    .line 209
    .line 210
    const-wide v17, 0x3fe3d70a3d70a3d7L    # 0.62

    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    cmpl-double v3, v3, v17

    .line 216
    .line 217
    if-lez v3, :cond_4

    .line 218
    .line 219
    const-string v3, "#FF111111"

    .line 220
    .line 221
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 222
    .line 223
    .line 224
    move-result v3

    .line 225
    goto :goto_3

    .line 226
    :cond_4
    const/4 v3, -0x1

    .line 227
    :goto_3
    invoke-virtual {v2, v11, v3}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 228
    .line 229
    .line 230
    new-instance v3, Ljava/lang/StringBuilder;

    .line 231
    .line 232
    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 233
    .line 234
    .line 235
    move/from16 v4, v16

    .line 236
    .line 237
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 238
    .line 239
    .line 240
    const-string v5, "a"

    .line 241
    .line 242
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 243
    .line 244
    .line 245
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object v3

    .line 249
    invoke-static {v1, v3}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 250
    .line 251
    .line 252
    move-result v3

    .line 253
    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 254
    .line 255
    .line 256
    move-result-object v7

    .line 257
    invoke-virtual {v2, v3, v7}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 258
    .line 259
    .line 260
    new-instance v3, Ljava/lang/StringBuilder;

    .line 261
    .line 262
    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 263
    .line 264
    .line 265
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 266
    .line 267
    .line 268
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    .line 270
    .line 271
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 272
    .line 273
    .line 274
    move-result-object v3

    .line 275
    invoke-static {v1, v3}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 276
    .line 277
    .line 278
    move-result v3

    .line 279
    const-string v5, "dim"

    .line 280
    .line 281
    const/4 v15, 0x0

    .line 282
    invoke-virtual {v9, v5, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 283
    .line 284
    .line 285
    move-result v5

    .line 286
    iget v7, v0, Ldm0;->a:I

    .line 287
    .line 288
    if-eqz v5, :cond_5

    .line 289
    .line 290
    invoke-static {v7}, Landroid/graphics/Color;->red(I)I

    .line 291
    .line 292
    .line 293
    move-result v5

    .line 294
    iget v7, v0, Ldm0;->a:I

    .line 295
    .line 296
    invoke-static {v7}, Landroid/graphics/Color;->green(I)I

    .line 297
    .line 298
    .line 299
    move-result v7

    .line 300
    iget v11, v0, Ldm0;->a:I

    .line 301
    .line 302
    invoke-static {v11}, Landroid/graphics/Color;->blue(I)I

    .line 303
    .line 304
    .line 305
    move-result v11

    .line 306
    const/16 v13, 0xaf

    .line 307
    .line 308
    invoke-static {v13, v5, v7, v11}, Landroid/graphics/Color;->argb(IIII)I

    .line 309
    .line 310
    .line 311
    move-result v7

    .line 312
    :cond_5
    invoke-virtual {v2, v3, v7}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 313
    .line 314
    .line 315
    if-eqz p6, :cond_7

    .line 316
    .line 317
    new-instance v3, Ljava/lang/StringBuilder;

    .line 318
    .line 319
    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 320
    .line 321
    .line 322
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 323
    .line 324
    .line 325
    const-string v5, "c"

    .line 326
    .line 327
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 328
    .line 329
    .line 330
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 331
    .line 332
    .line 333
    move-result-object v3

    .line 334
    invoke-static {v1, v3}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 335
    .line 336
    .line 337
    move-result v3

    .line 338
    invoke-virtual {v9, v14, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 339
    .line 340
    .line 341
    move-result-object v5

    .line 342
    invoke-virtual {v2, v3, v5}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 343
    .line 344
    .line 345
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 346
    .line 347
    .line 348
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 349
    .line 350
    .line 351
    move-result v5

    .line 352
    if-nez v5, :cond_6

    .line 353
    .line 354
    const/16 v11, 0x8

    .line 355
    .line 356
    goto :goto_4

    .line 357
    :cond_6
    move v11, v15

    .line 358
    :goto_4
    invoke-virtual {v2, v3, v11}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 359
    .line 360
    .line 361
    :cond_7
    :goto_5
    add-int/lit8 v5, v4, 0x1

    .line 362
    .line 363
    move-object/from16 v3, p3

    .line 364
    .line 365
    move v4, v15

    .line 366
    goto/16 :goto_0

    .line 367
    .line 368
    :cond_8
    return v6
.end method

.method public final onAppWidgetOptionsChanged(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;ILandroid/os/Bundle;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p1, p2, p3}, Ldm0;->a(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)Landroid/widget/RemoteViews;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-virtual {p2, p3, p0}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    array-length v0, p3

    .line 11
    const/4 v1, 0x0

    .line 12
    :goto_0
    if-ge v1, v0, :cond_0

    .line 13
    .line 14
    aget v2, p3, v1

    .line 15
    .line 16
    invoke-virtual {p0, p1, p2, v2}, Ldm0;->a(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)Landroid/widget/RemoteViews;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    invoke-virtual {p2, v2, v3}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    .line 21
    .line 22
    .line 23
    add-int/lit8 v1, v1, 0x1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    return-void
.end method
