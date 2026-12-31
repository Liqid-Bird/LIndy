.class public final Lhf;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lpd;

.field public final b:Lxm;

.field public final c:Lz60;

.field public final d:Lbh;

.field public final e:Lqo1;

.field public final f:Ltf1;

.field public final g:Lcg;

.field public final h:Lbj;

.field public final i:Lao;

.field public final j:Ld50;

.field public final k:Landroid/hardware/camera2/params/DynamicRangeProfiles;


# direct methods
.method public constructor <init>(Lpd;Lxm;Lz60;Lbh;Lqo1;Ltf1;Lcg;Lbj;Lao;)V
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
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object p1, p0, Lhf;->a:Lpd;

    .line 20
    .line 21
    iput-object p2, p0, Lhf;->b:Lxm;

    .line 22
    .line 23
    iput-object p3, p0, Lhf;->c:Lz60;

    .line 24
    .line 25
    iput-object p4, p0, Lhf;->d:Lbh;

    .line 26
    .line 27
    iput-object p5, p0, Lhf;->e:Lqo1;

    .line 28
    .line 29
    iput-object p6, p0, Lhf;->f:Ltf1;

    .line 30
    .line 31
    iput-object p7, p0, Lhf;->g:Lcg;

    .line 32
    .line 33
    iput-object p8, p0, Lhf;->h:Lbj;

    .line 34
    .line 35
    iput-object p9, p0, Lhf;->i:Lao;

    .line 36
    .line 37
    new-instance p1, Ld50;

    .line 38
    .line 39
    const/4 p2, 0x4

    .line 40
    invoke-direct {p1, p2}, Ld50;-><init>(I)V

    .line 41
    .line 42
    .line 43
    iput-object p1, p0, Lhf;->j:Ld50;

    .line 44
    .line 45
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 46
    .line 47
    const/4 p2, 0x0

    .line 48
    const/16 p3, 0x21

    .line 49
    .line 50
    if-lt p1, p3, :cond_1

    .line 51
    .line 52
    if-eqz p7, :cond_1

    .line 53
    .line 54
    invoke-static {p7}, Lgb2;->a(Lcg;)Lmr1;

    .line 55
    .line 56
    .line 57
    move-result-object p4

    .line 58
    if-eqz p4, :cond_1

    .line 59
    .line 60
    if-lt p1, p3, :cond_0

    .line 61
    .line 62
    iget-object p1, p4, Lmr1;->W:Ljava/lang/Object;

    .line 63
    .line 64
    check-cast p1, Ley;

    .line 65
    .line 66
    invoke-interface {p1}, Ley;->b()Landroid/hardware/camera2/params/DynamicRangeProfiles;

    .line 67
    .line 68
    .line 69
    move-result-object p2

    .line 70
    goto :goto_0

    .line 71
    :cond_0
    const-string p0, "DynamicRangesCompat can only be converted to DynamicRangeProfiles on API 33 or higher. is not supported on API "

    .line 72
    .line 73
    const-string p2, " (requires API 33)"

    .line 74
    .line 75
    invoke-static {p0, p2, p1}, Lgp;->k(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 80
    .line 81
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    throw p1

    .line 89
    :cond_1
    :goto_0
    iput-object p2, p0, Lhf;->k:Landroid/hardware/camera2/params/DynamicRangeProfiles;

    .line 90
    .line 91
    return-void
.end method


# virtual methods
.method public final a(ILb61;ZLxd0;Ljava/lang/Integer;Ljava/util/Map;Ljava/util/Map;)Lgf;
    .locals 36

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v8, p1

    .line 4
    .line 5
    move-object/from16 v1, p2

    .line 6
    .line 7
    sget-object v2, Lmo2;->h0:Lmo2;

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 11
    .line 12
    .line 13
    move-result-object v4

    .line 14
    invoke-virtual/range {p6 .. p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    invoke-virtual/range {p7 .. p7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    const/4 v6, 0x2

    .line 21
    if-ne v8, v6, :cond_0

    .line 22
    .line 23
    const/4 v7, 0x1

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    move v7, v3

    .line 26
    :goto_0
    new-instance v9, Ljava/util/LinkedHashMap;

    .line 27
    .line 28
    invoke-direct {v9}, Ljava/util/LinkedHashMap;-><init>()V

    .line 29
    .line 30
    .line 31
    new-instance v10, Ljava/util/ArrayList;

    .line 32
    .line 33
    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 34
    .line 35
    .line 36
    move v11, v7

    .line 37
    new-instance v7, Ljava/util/LinkedHashMap;

    .line 38
    .line 39
    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 40
    .line 41
    .line 42
    new-instance v13, Ljava/util/LinkedHashMap;

    .line 43
    .line 44
    invoke-direct {v13}, Ljava/util/LinkedHashMap;-><init>()V

    .line 45
    .line 46
    .line 47
    const-string v12, "CXCP"

    .line 48
    .line 49
    if-eqz v1, :cond_1e

    .line 50
    .line 51
    iget-object v15, v1, Lb61;->g:Lkj;

    .line 52
    .line 53
    iget-object v3, v0, Lhf;->i:Lao;

    .line 54
    .line 55
    if-eqz v3, :cond_1

    .line 56
    .line 57
    iget-object v5, v3, Lao;->W:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast v5, Lag;

    .line 60
    .line 61
    iget-object v5, v5, Lag;->a:Lm5;

    .line 62
    .line 63
    iget-object v14, v1, Lb61;->c:Ljava/util/List;

    .line 64
    .line 65
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 66
    .line 67
    .line 68
    invoke-static {v14}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 69
    .line 70
    .line 71
    move-result-object v14

    .line 72
    iput-object v14, v5, Lm5;->a:Ljava/lang/Object;

    .line 73
    .line 74
    iget-object v3, v3, Lao;->X:Ljava/lang/Object;

    .line 75
    .line 76
    check-cast v3, Lao;

    .line 77
    .line 78
    iget-object v3, v3, Lao;->X:Ljava/lang/Object;

    .line 79
    .line 80
    check-cast v3, Lm5;

    .line 81
    .line 82
    iget-object v5, v1, Lb61;->d:Ljava/util/List;

    .line 83
    .line 84
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    .line 86
    .line 87
    invoke-static {v5}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 88
    .line 89
    .line 90
    move-result-object v5

    .line 91
    iput-object v5, v3, Lm5;->a:Ljava/lang/Object;

    .line 92
    .line 93
    :cond_1
    iget v3, v15, Lkj;->c:I

    .line 94
    .line 95
    const/4 v5, -0x1

    .line 96
    if-eq v3, v5, :cond_2

    .line 97
    .line 98
    goto :goto_1

    .line 99
    :cond_2
    const/4 v3, 0x1

    .line 100
    :goto_1
    iget-object v14, v0, Lhf;->f:Ltf1;

    .line 101
    .line 102
    new-instance v5, Ln11;

    .line 103
    .line 104
    invoke-direct {v5, v3}, Ln11;-><init>(I)V

    .line 105
    .line 106
    .line 107
    invoke-interface {v14, v5}, Ltf1;->b(Ln11;)Ljava/util/Map;

    .line 108
    .line 109
    .line 110
    move-result-object v5

    .line 111
    invoke-interface {v7, v5}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 112
    .line 113
    .line 114
    iget-object v5, v15, Lkj;->b:Lhu0;

    .line 115
    .line 116
    invoke-static {v5}, Lvw1;->b(Lio;)Ljava/util/LinkedHashMap;

    .line 117
    .line 118
    .line 119
    move-result-object v5

    .line 120
    invoke-interface {v7, v5}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 121
    .line 122
    .line 123
    if-ne v8, v6, :cond_3

    .line 124
    .line 125
    sget-object v5, Lkg;->a:Lzp0;

    .line 126
    .line 127
    invoke-virtual/range {p5 .. p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 128
    .line 129
    .line 130
    move-object/from16 v14, p5

    .line 131
    .line 132
    invoke-interface {v7, v5, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    :cond_3
    new-instance v5, Lzc;

    .line 136
    .line 137
    iget-object v5, v1, Lb61;->g:Lkj;

    .line 138
    .line 139
    iget-object v5, v5, Lkj;->b:Lhu0;

    .line 140
    .line 141
    sget-object v14, Lzc;->f0:Lf7;

    .line 142
    .line 143
    const/4 v15, 0x0

    .line 144
    invoke-interface {v5, v14, v15}, Lio;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object v5

    .line 148
    check-cast v5, Ljava/lang/String;

    .line 149
    .line 150
    iget-object v14, v1, Lb61;->a:Ljava/util/ArrayList;

    .line 151
    .line 152
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    .line 153
    .line 154
    .line 155
    move-result v15

    .line 156
    move-object/from16 v18, v2

    .line 157
    .line 158
    const/4 v2, 0x0

    .line 159
    const/4 v6, 0x0

    .line 160
    :goto_2
    if-ge v6, v15, :cond_1c

    .line 161
    .line 162
    invoke-virtual {v14, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 163
    .line 164
    .line 165
    move-result-object v19

    .line 166
    add-int/lit8 v6, v6, 0x1

    .line 167
    .line 168
    move/from16 v20, v3

    .line 169
    .line 170
    move-object/from16 v3, v19

    .line 171
    .line 172
    check-cast v3, Lf8;

    .line 173
    .line 174
    move-object/from16 p5, v5

    .line 175
    .line 176
    iget-object v5, v3, Lf8;->a:Lnv;

    .line 177
    .line 178
    move/from16 v19, v6

    .line 179
    .line 180
    iget v6, v3, Lf8;->d:I

    .line 181
    .line 182
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 183
    .line 184
    .line 185
    if-nez p5, :cond_4

    .line 186
    .line 187
    const/16 v21, 0x0

    .line 188
    .line 189
    goto :goto_3

    .line 190
    :cond_4
    move-object/from16 v21, p5

    .line 191
    .line 192
    :goto_3
    iget-object v8, v3, Lf8;->e:Lay;

    .line 193
    .line 194
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 195
    .line 196
    .line 197
    move/from16 v22, v11

    .line 198
    .line 199
    iget v11, v3, Lf8;->c:I

    .line 200
    .line 201
    move-object/from16 v23, v14

    .line 202
    .line 203
    sget v14, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 204
    .line 205
    move/from16 v24, v15

    .line 206
    .line 207
    const/16 v15, 0x21

    .line 208
    .line 209
    if-lt v14, v15, :cond_7

    .line 210
    .line 211
    new-instance v15, Lwu0;

    .line 212
    .line 213
    move-object/from16 v26, v2

    .line 214
    .line 215
    const-wide/16 v1, 0x1

    .line 216
    .line 217
    invoke-direct {v15, v1, v2}, Lwu0;-><init>(J)V

    .line 218
    .line 219
    .line 220
    iget-object v1, v0, Lhf;->k:Landroid/hardware/camera2/params/DynamicRangeProfiles;

    .line 221
    .line 222
    if-eqz v1, :cond_6

    .line 223
    .line 224
    invoke-static {v8, v1}, Lcy;->a(Lay;Landroid/hardware/camera2/params/DynamicRangeProfiles;)Ljava/lang/Long;

    .line 225
    .line 226
    .line 227
    move-result-object v1

    .line 228
    if-eqz v1, :cond_5

    .line 229
    .line 230
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 231
    .line 232
    .line 233
    move-result-wide v1

    .line 234
    new-instance v8, Lwu0;

    .line 235
    .line 236
    invoke-direct {v8, v1, v2}, Lwu0;-><init>(J)V

    .line 237
    .line 238
    .line 239
    move-object/from16 v29, v8

    .line 240
    .line 241
    goto :goto_4

    .line 242
    :cond_5
    invoke-static {}, Lnf2;->f()Z

    .line 243
    .line 244
    .line 245
    move-result v1

    .line 246
    if-eqz v1, :cond_6

    .line 247
    .line 248
    new-instance v1, Ljava/lang/StringBuilder;

    .line 249
    .line 250
    const-string v2, "Requested dynamic range is not supported. Defaulting to STANDARD dynamic range profile.\nRequested dynamic range:\n "

    .line 251
    .line 252
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 253
    .line 254
    .line 255
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 256
    .line 257
    .line 258
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 259
    .line 260
    .line 261
    move-result-object v1

    .line 262
    invoke-static {v12, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    .line 264
    .line 265
    :cond_6
    move-object/from16 v29, v15

    .line 266
    .line 267
    goto :goto_4

    .line 268
    :cond_7
    move-object/from16 v26, v2

    .line 269
    .line 270
    const/16 v29, 0x0

    .line 271
    .line 272
    :goto_4
    iget-object v1, v5, Lnv;->h:Landroid/util/Size;

    .line 273
    .line 274
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 275
    .line 276
    .line 277
    iget v2, v5, Lnv;->i:I

    .line 278
    .line 279
    if-nez v21, :cond_8

    .line 280
    .line 281
    const/16 v34, 0x0

    .line 282
    .line 283
    goto :goto_5

    .line 284
    :cond_8
    invoke-static/range {v21 .. v21}, Lqf;->a(Ljava/lang/String;)V

    .line 285
    .line 286
    .line 287
    move-object/from16 v34, v21

    .line 288
    .line 289
    :goto_5
    if-eqz v11, :cond_a

    .line 290
    .line 291
    const/4 v8, 0x1

    .line 292
    if-eq v11, v8, :cond_9

    .line 293
    .line 294
    const/16 v30, 0x0

    .line 295
    .line 296
    goto :goto_7

    .line 297
    :cond_9
    new-instance v11, Lxu0;

    .line 298
    .line 299
    const/4 v15, 0x2

    .line 300
    invoke-direct {v11, v15}, Lxu0;-><init>(I)V

    .line 301
    .line 302
    .line 303
    :goto_6
    move-object/from16 v30, v11

    .line 304
    .line 305
    goto :goto_7

    .line 306
    :cond_a
    const/4 v8, 0x1

    .line 307
    new-instance v11, Lxu0;

    .line 308
    .line 309
    invoke-direct {v11, v8}, Lxu0;-><init>(I)V

    .line 310
    .line 311
    .line 312
    goto :goto_6

    .line 313
    :goto_7
    if-eqz p3, :cond_d

    .line 314
    .line 315
    iget-object v8, v3, Lf8;->a:Lnv;

    .line 316
    .line 317
    iget-object v8, v8, Lnv;->j:Ljava/lang/Class;

    .line 318
    .line 319
    const-class v11, Landroid/media/MediaCodec;

    .line 320
    .line 321
    invoke-static {v8, v11}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 322
    .line 323
    .line 324
    move-result v11

    .line 325
    if-eqz v11, :cond_b

    .line 326
    .line 327
    sget-object v8, Lmo2;->l0:Lmo2;

    .line 328
    .line 329
    :goto_8
    move-object/from16 v35, v8

    .line 330
    .line 331
    goto :goto_9

    .line 332
    :cond_b
    const-class v11, Landroid/view/SurfaceHolder;

    .line 333
    .line 334
    invoke-static {v8, v11}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 335
    .line 336
    .line 337
    move-result v11

    .line 338
    if-eqz v11, :cond_c

    .line 339
    .line 340
    sget-object v8, Lmo2;->i0:Lmo2;

    .line 341
    .line 342
    goto :goto_8

    .line 343
    :cond_c
    const-class v11, Landroid/graphics/SurfaceTexture;

    .line 344
    .line 345
    invoke-static {v8, v11}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 346
    .line 347
    .line 348
    move-result v8

    .line 349
    if-eqz v8, :cond_d

    .line 350
    .line 351
    sget-object v8, Lmo2;->j0:Lmo2;

    .line 352
    .line 353
    goto :goto_8

    .line 354
    :cond_d
    move-object/from16 v35, v18

    .line 355
    .line 356
    :goto_9
    if-nez v22, :cond_14

    .line 357
    .line 358
    iget-object v8, v0, Lhf;->g:Lcg;

    .line 359
    .line 360
    move-object/from16 v11, p6

    .line 361
    .line 362
    invoke-interface {v11, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 363
    .line 364
    .line 365
    move-result-object v15

    .line 366
    check-cast v15, Ljava/lang/Long;

    .line 367
    .line 368
    move-object/from16 v33, v1

    .line 369
    .line 370
    move/from16 v27, v2

    .line 371
    .line 372
    if-eqz v15, :cond_e

    .line 373
    .line 374
    invoke-virtual {v15}, Ljava/lang/Number;->longValue()J

    .line 375
    .line 376
    .line 377
    move-result-wide v1

    .line 378
    new-instance v15, Lyu0;

    .line 379
    .line 380
    invoke-direct {v15, v1, v2}, Lyu0;-><init>(J)V

    .line 381
    .line 382
    .line 383
    :goto_a
    const/16 v1, 0x21

    .line 384
    .line 385
    goto :goto_b

    .line 386
    :cond_e
    const/4 v15, 0x0

    .line 387
    goto :goto_a

    .line 388
    :goto_b
    if-lt v14, v1, :cond_11

    .line 389
    .line 390
    if-eqz v15, :cond_11

    .line 391
    .line 392
    if-eqz v8, :cond_11

    .line 393
    .line 394
    invoke-static {}, Ll1;->f()Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 395
    .line 396
    .line 397
    move-result-object v1

    .line 398
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 399
    .line 400
    .line 401
    check-cast v8, Lfc;

    .line 402
    .line 403
    invoke-virtual {v8, v1}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 404
    .line 405
    .line 406
    move-result-object v1

    .line 407
    check-cast v1, [J

    .line 408
    .line 409
    if-eqz v1, :cond_11

    .line 410
    .line 411
    move-object v2, v7

    .line 412
    iget-wide v7, v15, Lyu0;->a:J

    .line 413
    .line 414
    array-length v14, v1

    .line 415
    move-object/from16 v21, v1

    .line 416
    .line 417
    const/4 v1, 0x0

    .line 418
    :goto_c
    if-ge v1, v14, :cond_10

    .line 419
    .line 420
    aget-wide v31, v21, v1

    .line 421
    .line 422
    cmp-long v25, v7, v31

    .line 423
    .line 424
    if-nez v25, :cond_f

    .line 425
    .line 426
    goto :goto_d

    .line 427
    :cond_f
    add-int/lit8 v1, v1, 0x1

    .line 428
    .line 429
    goto :goto_c

    .line 430
    :cond_10
    const/4 v1, -0x1

    .line 431
    :goto_d
    if-ltz v1, :cond_12

    .line 432
    .line 433
    goto :goto_e

    .line 434
    :cond_11
    move-object v2, v7

    .line 435
    :cond_12
    invoke-static {}, Lnf2;->i()Z

    .line 436
    .line 437
    .line 438
    move-result v1

    .line 439
    if-eqz v1, :cond_13

    .line 440
    .line 441
    new-instance v1, Ljava/lang/StringBuilder;

    .line 442
    .line 443
    const-string v7, "Expected stream use case for "

    .line 444
    .line 445
    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 446
    .line 447
    .line 448
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 449
    .line 450
    .line 451
    const-string v7, ", "

    .line 452
    .line 453
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    .line 455
    .line 456
    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 457
    .line 458
    .line 459
    const-string v7, " cannot be set!"

    .line 460
    .line 461
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 462
    .line 463
    .line 464
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 465
    .line 466
    .line 467
    move-result-object v1

    .line 468
    invoke-static {v12, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 469
    .line 470
    .line 471
    :cond_13
    const/4 v15, 0x0

    .line 472
    :goto_e
    move-object/from16 v31, v15

    .line 473
    .line 474
    goto :goto_f

    .line 475
    :cond_14
    move-object/from16 v11, p6

    .line 476
    .line 477
    move-object/from16 v33, v1

    .line 478
    .line 479
    move/from16 v27, v2

    .line 480
    .line 481
    move-object v2, v7

    .line 482
    const/16 v31, 0x0

    .line 483
    .line 484
    :goto_f
    if-nez v22, :cond_16

    .line 485
    .line 486
    move-object/from16 v1, p7

    .line 487
    .line 488
    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 489
    .line 490
    .line 491
    move-result-object v7

    .line 492
    check-cast v7, Ljava/lang/Long;

    .line 493
    .line 494
    if-eqz v7, :cond_15

    .line 495
    .line 496
    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    .line 497
    .line 498
    .line 499
    move-result-wide v7

    .line 500
    new-instance v14, Lzu0;

    .line 501
    .line 502
    invoke-direct {v14, v7, v8}, Lzu0;-><init>(J)V

    .line 503
    .line 504
    .line 505
    goto :goto_10

    .line 506
    :cond_15
    const/4 v14, 0x0

    .line 507
    :goto_10
    move-object/from16 v32, v14

    .line 508
    .line 509
    goto :goto_11

    .line 510
    :cond_16
    move-object/from16 v1, p7

    .line 511
    .line 512
    const/16 v32, 0x0

    .line 513
    .line 514
    :goto_11
    const/16 v28, 0x220

    .line 515
    .line 516
    invoke-static/range {v27 .. v35}, Lo00;->h(IILwu0;Lxu0;Lyu0;Lzu0;Landroid/util/Size;Ljava/lang/String;Lmo2;)Lvu0;

    .line 517
    .line 518
    .line 519
    move-result-object v7

    .line 520
    iget-object v3, v3, Lf8;->b:Ljava/util/List;

    .line 521
    .line 522
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 523
    .line 524
    .line 525
    invoke-static {v5, v3}, Lfm;->t(Ljava/lang/Object;Ljava/util/Collection;)Ljava/util/ArrayList;

    .line 526
    .line 527
    .line 528
    move-result-object v3

    .line 529
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 530
    .line 531
    .line 532
    move-result v8

    .line 533
    const/4 v14, 0x0

    .line 534
    :goto_12
    if-ge v14, v8, :cond_1b

    .line 535
    .line 536
    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 537
    .line 538
    .line 539
    move-result-object v15

    .line 540
    add-int/lit8 v14, v14, 0x1

    .line 541
    .line 542
    check-cast v15, Lnv;

    .line 543
    .line 544
    new-instance v1, Lbi;

    .line 545
    .line 546
    move-object/from16 v21, v2

    .line 547
    .line 548
    invoke-static {v7}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 549
    .line 550
    .line 551
    move-result-object v2

    .line 552
    invoke-direct {v1, v2}, Lbi;-><init>(Ljava/util/List;)V

    .line 553
    .line 554
    .line 555
    invoke-interface {v13, v1, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 556
    .line 557
    .line 558
    const/4 v2, -0x1

    .line 559
    if-eq v6, v2, :cond_18

    .line 560
    .line 561
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 562
    .line 563
    .line 564
    move-result-object v2

    .line 565
    invoke-virtual {v9, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 566
    .line 567
    .line 568
    move-result-object v2

    .line 569
    check-cast v2, Ljava/util/List;

    .line 570
    .line 571
    if-nez v2, :cond_17

    .line 572
    .line 573
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 574
    .line 575
    .line 576
    move-result-object v2

    .line 577
    filled-new-array {v1}, [Lbi;

    .line 578
    .line 579
    .line 580
    move-result-object v25

    .line 581
    move-object/from16 v27, v3

    .line 582
    .line 583
    invoke-static/range {v25 .. v25}, Lgm;->d([Ljava/lang/Object;)Ljava/util/ArrayList;

    .line 584
    .line 585
    .line 586
    move-result-object v3

    .line 587
    invoke-interface {v9, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 588
    .line 589
    .line 590
    goto :goto_13

    .line 591
    :cond_17
    move-object/from16 v27, v3

    .line 592
    .line 593
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 594
    .line 595
    .line 596
    goto :goto_13

    .line 597
    :cond_18
    move-object/from16 v27, v3

    .line 598
    .line 599
    :goto_13
    invoke-static {v15, v5}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 600
    .line 601
    .line 602
    move-result v2

    .line 603
    if-eqz v2, :cond_19

    .line 604
    .line 605
    iget-object v2, v0, Lhf;->e:Lqo1;

    .line 606
    .line 607
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 608
    .line 609
    .line 610
    move-object/from16 v3, p2

    .line 611
    .line 612
    invoke-interface {v2, v15, v3}, Lqo1;->d(Lnv;Lb61;)Z

    .line 613
    .line 614
    .line 615
    move-result v2

    .line 616
    if-eqz v2, :cond_1a

    .line 617
    .line 618
    move-object/from16 v26, v1

    .line 619
    .line 620
    move-object/from16 v2, v21

    .line 621
    .line 622
    move-object/from16 v3, v27

    .line 623
    .line 624
    move-object/from16 v1, p7

    .line 625
    .line 626
    goto :goto_12

    .line 627
    :cond_19
    move-object/from16 v3, p2

    .line 628
    .line 629
    :cond_1a
    move-object/from16 v1, p7

    .line 630
    .line 631
    move-object/from16 v2, v21

    .line 632
    .line 633
    move-object/from16 v3, v27

    .line 634
    .line 635
    goto :goto_12

    .line 636
    :cond_1b
    move/from16 v8, p1

    .line 637
    .line 638
    move-object/from16 v1, p2

    .line 639
    .line 640
    move-object/from16 v5, p5

    .line 641
    .line 642
    move-object v7, v2

    .line 643
    move/from16 v6, v19

    .line 644
    .line 645
    move/from16 v3, v20

    .line 646
    .line 647
    move/from16 v11, v22

    .line 648
    .line 649
    move-object/from16 v14, v23

    .line 650
    .line 651
    move/from16 v15, v24

    .line 652
    .line 653
    move-object/from16 v2, v26

    .line 654
    .line 655
    goto/16 :goto_2

    .line 656
    .line 657
    :cond_1c
    move-object/from16 v26, v2

    .line 658
    .line 659
    move/from16 v20, v3

    .line 660
    .line 661
    move-object/from16 v21, v7

    .line 662
    .line 663
    move/from16 v22, v11

    .line 664
    .line 665
    move-object v3, v1

    .line 666
    iget-object v1, v3, Lb61;->i:Landroid/hardware/camera2/params/InputConfiguration;

    .line 667
    .line 668
    if-eqz v1, :cond_1d

    .line 669
    .line 670
    if-eqz v26, :cond_1d

    .line 671
    .line 672
    new-instance v1, Ljh0;

    .line 673
    .line 674
    move-object/from16 v2, v26

    .line 675
    .line 676
    iget-object v5, v2, Lbi;->a:Ljava/util/List;

    .line 677
    .line 678
    invoke-static {v5}, Lfm;->w(Ljava/util/List;)Ljava/lang/Object;

    .line 679
    .line 680
    .line 681
    move-result-object v5

    .line 682
    check-cast v5, Lvu0;

    .line 683
    .line 684
    iget v5, v5, Lvu0;->b:I

    .line 685
    .line 686
    invoke-direct {v1, v2, v5}, Ljh0;-><init>(Lbi;I)V

    .line 687
    .line 688
    .line 689
    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 690
    .line 691
    .line 692
    :cond_1d
    move/from16 v6, v20

    .line 693
    .line 694
    goto :goto_14

    .line 695
    :cond_1e
    move-object v3, v1

    .line 696
    move-object/from16 v21, v7

    .line 697
    .line 698
    move/from16 v22, v11

    .line 699
    .line 700
    const/4 v6, 0x1

    .line 701
    :goto_14
    iget-object v1, v0, Lhf;->d:Lbh;

    .line 702
    .line 703
    invoke-virtual {v1}, Lbh;->a()Lrz0;

    .line 704
    .line 705
    .line 706
    move-result-object v2

    .line 707
    const-class v5, Landroidx/camera/camera2/compat/quirk/CaptureSessionStuckQuirk;

    .line 708
    .line 709
    invoke-virtual {v2, v5}, Lrz0;->a(Ljava/lang/Class;)Z

    .line 710
    .line 711
    .line 712
    move-result v2

    .line 713
    if-eqz v2, :cond_1f

    .line 714
    .line 715
    invoke-static {v12}, Lnf2;->e(Ljava/lang/String;)Z

    .line 716
    .line 717
    .line 718
    move-result v2

    .line 719
    if-eqz v2, :cond_1f

    .line 720
    .line 721
    const-string v2, "CameraPipe should be enabling CaptureSessionStuckQuirk by default"

    .line 722
    .line 723
    invoke-static {v12, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 724
    .line 725
    .line 726
    :cond_1f
    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 727
    .line 728
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 729
    .line 730
    .line 731
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 732
    .line 733
    .line 734
    move-result-object v5

    .line 735
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 736
    .line 737
    .line 738
    invoke-virtual {v2, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 739
    .line 740
    .line 741
    move-result-object v2

    .line 742
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 743
    .line 744
    .line 745
    const-string v5, "cph"

    .line 746
    .line 747
    const/4 v7, 0x0

    .line 748
    invoke-static {v2, v5, v7}, Lgd1;->o(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 749
    .line 750
    .line 751
    move-result v26

    .line 752
    iget-object v2, v0, Lhf;->j:Ld50;

    .line 753
    .line 754
    iget-object v2, v2, Ld50;->W:Ljava/lang/Object;

    .line 755
    .line 756
    check-cast v2, Landroidx/camera/camera2/compat/quirk/CloseCameraDeviceOnCameraGraphCloseQuirk;

    .line 757
    .line 758
    if-eqz v2, :cond_22

    .line 759
    .line 760
    sget-boolean v2, Landroidx/camera/camera2/compat/quirk/CloseCameraDeviceOnCameraGraphCloseQuirk;->c:Z

    .line 761
    .line 762
    if-nez v2, :cond_21

    .line 763
    .line 764
    sget-boolean v2, Landroidx/camera/camera2/compat/quirk/CloseCameraDeviceOnCameraGraphCloseQuirk;->e:Z

    .line 765
    .line 766
    if-eqz v2, :cond_20

    .line 767
    .line 768
    sget-boolean v2, Landroidx/camera/camera2/compat/quirk/CloseCameraDeviceOnCameraGraphCloseQuirk;->a:Z

    .line 769
    .line 770
    if-nez v2, :cond_20

    .line 771
    .line 772
    sget-boolean v2, Landroidx/camera/camera2/compat/quirk/CloseCameraDeviceOnCameraGraphCloseQuirk;->b:Z

    .line 773
    .line 774
    if-nez v2, :cond_20

    .line 775
    .line 776
    goto :goto_15

    .line 777
    :cond_20
    const/16 v27, 0x1

    .line 778
    .line 779
    goto :goto_16

    .line 780
    :cond_21
    :goto_15
    move/from16 v27, v22

    .line 781
    .line 782
    goto :goto_16

    .line 783
    :cond_22
    const/16 v27, 0x0

    .line 784
    .line 785
    :goto_16
    if-eqz v22, :cond_24

    .line 786
    .line 787
    const-class v2, Landroidx/camera/camera2/compat/quirk/DisableAbortCapturesOnStopWithSessionProcessorQuirk;

    .line 788
    .line 789
    invoke-static {}, Llw;->a()Lrz0;

    .line 790
    .line 791
    .line 792
    move-result-object v5

    .line 793
    invoke-virtual {v5, v2}, Lrz0;->b(Ljava/lang/Class;)Lnz0;

    .line 794
    .line 795
    .line 796
    move-result-object v2

    .line 797
    if-eqz v2, :cond_24

    .line 798
    .line 799
    :cond_23
    :goto_17
    const/16 v24, 0x0

    .line 800
    .line 801
    goto :goto_18

    .line 802
    :cond_24
    const-class v2, Landroidx/camera/camera2/compat/quirk/DisableAbortCapturesOnStopQuirk;

    .line 803
    .line 804
    invoke-static {}, Llw;->a()Lrz0;

    .line 805
    .line 806
    .line 807
    move-result-object v5

    .line 808
    invoke-virtual {v5, v2}, Lrz0;->b(Ljava/lang/Class;)Lnz0;

    .line 809
    .line 810
    .line 811
    move-result-object v2

    .line 812
    if-eqz v2, :cond_25

    .line 813
    .line 814
    goto :goto_17

    .line 815
    :cond_25
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 816
    .line 817
    const/16 v5, 0x1e

    .line 818
    .line 819
    if-lt v2, v5, :cond_23

    .line 820
    .line 821
    const/16 v24, 0x1

    .line 822
    .line 823
    :goto_18
    invoke-virtual {v1}, Lbh;->a()Lrz0;

    .line 824
    .line 825
    .line 826
    move-result-object v1

    .line 827
    const-class v2, Landroidx/camera/camera2/compat/quirk/QuickSuccessiveImageCaptureFailsRepeatingRequestQuirk;

    .line 828
    .line 829
    invoke-virtual {v1, v2}, Lrz0;->a(Ljava/lang/Class;)Z

    .line 830
    .line 831
    .line 832
    move-result v1

    .line 833
    new-instance v2, Lff;

    .line 834
    .line 835
    sget-object v5, Lef;->AT_LEAST:Lef;

    .line 836
    .line 837
    invoke-direct {v2, v1, v5}, Lff;-><init>(ILef;)V

    .line 838
    .line 839
    .line 840
    new-instance v23, Ldf;

    .line 841
    .line 842
    const/16 v28, 0x9

    .line 843
    .line 844
    move-object/from16 v25, v2

    .line 845
    .line 846
    invoke-direct/range {v23 .. v28}, Ldf;-><init>(ZLff;IZI)V

    .line 847
    .line 848
    .line 849
    if-eqz v3, :cond_28

    .line 850
    .line 851
    iget-object v1, v3, Lb61;->g:Lkj;

    .line 852
    .line 853
    iget-object v2, v1, Lkj;->b:Lhu0;

    .line 854
    .line 855
    sget-object v5, Lbk1;->P:Lf7;

    .line 856
    .line 857
    invoke-virtual {v2, v5, v4}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 858
    .line 859
    .line 860
    move-result-object v2

    .line 861
    check-cast v2, Ljava/lang/Integer;

    .line 862
    .line 863
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 864
    .line 865
    .line 866
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 867
    .line 868
    .line 869
    move-result v2

    .line 870
    iget-object v1, v1, Lkj;->b:Lhu0;

    .line 871
    .line 872
    sget-object v5, Lbk1;->Q:Lf7;

    .line 873
    .line 874
    invoke-virtual {v1, v5, v4}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 875
    .line 876
    .line 877
    move-result-object v1

    .line 878
    check-cast v1, Ljava/lang/Integer;

    .line 879
    .line 880
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 881
    .line 882
    .line 883
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 884
    .line 885
    .line 886
    move-result v1

    .line 887
    const/4 v8, 0x1

    .line 888
    if-eq v2, v8, :cond_29

    .line 889
    .line 890
    if-ne v1, v8, :cond_26

    .line 891
    .line 892
    goto :goto_19

    .line 893
    :cond_26
    const/4 v15, 0x2

    .line 894
    if-ne v2, v15, :cond_27

    .line 895
    .line 896
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 897
    .line 898
    .line 899
    move-result-object v4

    .line 900
    goto :goto_19

    .line 901
    :cond_27
    if-ne v1, v15, :cond_28

    .line 902
    .line 903
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 904
    .line 905
    .line 906
    move-result-object v4

    .line 907
    goto :goto_19

    .line 908
    :cond_28
    const/4 v4, 0x0

    .line 909
    :cond_29
    :goto_19
    if-eqz v3, :cond_2a

    .line 910
    .line 911
    iget-object v1, v3, Lb61;->g:Lkj;

    .line 912
    .line 913
    invoke-virtual {v1}, Lkj;->a()Landroid/util/Range;

    .line 914
    .line 915
    .line 916
    move-result-object v1

    .line 917
    goto :goto_1a

    .line 918
    :cond_2a
    const/4 v1, 0x0

    .line 919
    :goto_1a
    sget-object v2, Lh8;->h:Landroid/util/Range;

    .line 920
    .line 921
    invoke-static {v1, v2}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 922
    .line 923
    .line 924
    move-result v2

    .line 925
    if-nez v2, :cond_2b

    .line 926
    .line 927
    goto :goto_1b

    .line 928
    :cond_2b
    const/4 v1, 0x0

    .line 929
    :goto_1b
    new-instance v2, Luo0;

    .line 930
    .line 931
    invoke-direct {v2}, Luo0;-><init>()V

    .line 932
    .line 933
    .line 934
    if-eqz v22, :cond_2c

    .line 935
    .line 936
    sget-object v5, Lkg;->c:Lzp0;

    .line 937
    .line 938
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 939
    .line 940
    invoke-virtual {v2, v5, v7}, Luo0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 941
    .line 942
    .line 943
    :cond_2c
    if-eqz v4, :cond_2d

    .line 944
    .line 945
    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    .line 946
    .line 947
    .line 948
    move-result v5

    .line 949
    sget-object v7, Landroid/hardware/camera2/CaptureRequest;->CONTROL_VIDEO_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 950
    .line 951
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 952
    .line 953
    .line 954
    move-result-object v5

    .line 955
    invoke-virtual {v2, v7, v5}, Luo0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 956
    .line 957
    .line 958
    :cond_2d
    sget-object v5, Lkg;->b:Lzp0;

    .line 959
    .line 960
    const-string v7, "android.hardware.camera2.CaptureRequest.setTag.CX"

    .line 961
    .line 962
    invoke-virtual {v2, v5, v7}, Luo0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 963
    .line 964
    .line 965
    if-eqz v1, :cond_2e

    .line 966
    .line 967
    sget-object v5, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 968
    .line 969
    invoke-virtual {v2, v5, v1}, Luo0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 970
    .line 971
    .line 972
    :cond_2e
    invoke-virtual {v2}, Luo0;->b()Luo0;

    .line 973
    .line 974
    .line 975
    move-result-object v2

    .line 976
    if-eqz v1, :cond_2f

    .line 977
    .line 978
    sget-object v5, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 979
    .line 980
    move-object/from16 v7, v21

    .line 981
    .line 982
    invoke-interface {v7, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 983
    .line 984
    .line 985
    goto :goto_1c

    .line 986
    :cond_2f
    move-object/from16 v7, v21

    .line 987
    .line 988
    :goto_1c
    if-eqz v4, :cond_30

    .line 989
    .line 990
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_VIDEO_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 991
    .line 992
    invoke-interface {v7, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 993
    .line 994
    .line 995
    :cond_30
    if-eqz v3, :cond_36

    .line 996
    .line 997
    new-instance v1, Lzc;

    .line 998
    .line 999
    iget-object v1, v3, Lb61;->g:Lkj;

    .line 1000
    .line 1001
    iget-object v1, v1, Lkj;->b:Lhu0;

    .line 1002
    .line 1003
    sget-object v4, Lzc;->f0:Lf7;

    .line 1004
    .line 1005
    const/4 v15, 0x0

    .line 1006
    invoke-interface {v1, v4, v15}, Lio;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1007
    .line 1008
    .line 1009
    move-result-object v1

    .line 1010
    move-object v15, v1

    .line 1011
    check-cast v15, Ljava/lang/String;

    .line 1012
    .line 1013
    iget-object v1, v3, Lb61;->b:Lf8;

    .line 1014
    .line 1015
    if-eqz v1, :cond_35

    .line 1016
    .line 1017
    iget-object v3, v1, Lf8;->a:Lnv;

    .line 1018
    .line 1019
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1020
    .line 1021
    .line 1022
    if-nez v15, :cond_31

    .line 1023
    .line 1024
    const/4 v15, 0x0

    .line 1025
    :cond_31
    iget v1, v1, Lf8;->c:I

    .line 1026
    .line 1027
    iget-object v4, v3, Lnv;->h:Landroid/util/Size;

    .line 1028
    .line 1029
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1030
    .line 1031
    .line 1032
    iget v5, v3, Lnv;->i:I

    .line 1033
    .line 1034
    if-nez v15, :cond_32

    .line 1035
    .line 1036
    const/16 v31, 0x0

    .line 1037
    .line 1038
    goto :goto_1d

    .line 1039
    :cond_32
    invoke-static {v15}, Lqf;->a(Ljava/lang/String;)V

    .line 1040
    .line 1041
    .line 1042
    move-object/from16 v31, v15

    .line 1043
    .line 1044
    :goto_1d
    if-eqz v1, :cond_34

    .line 1045
    .line 1046
    const/4 v8, 0x1

    .line 1047
    if-eq v1, v8, :cond_33

    .line 1048
    .line 1049
    const/16 v27, 0x0

    .line 1050
    .line 1051
    goto :goto_1f

    .line 1052
    :cond_33
    new-instance v15, Lxu0;

    .line 1053
    .line 1054
    const/4 v1, 0x2

    .line 1055
    invoke-direct {v15, v1}, Lxu0;-><init>(I)V

    .line 1056
    .line 1057
    .line 1058
    :goto_1e
    move-object/from16 v27, v15

    .line 1059
    .line 1060
    goto :goto_1f

    .line 1061
    :cond_34
    const/4 v8, 0x1

    .line 1062
    new-instance v15, Lxu0;

    .line 1063
    .line 1064
    invoke-direct {v15, v8}, Lxu0;-><init>(I)V

    .line 1065
    .line 1066
    .line 1067
    goto :goto_1e

    .line 1068
    :goto_1f
    const/16 v29, 0x0

    .line 1069
    .line 1070
    const/16 v25, 0x3e8

    .line 1071
    .line 1072
    const/16 v26, 0x0

    .line 1073
    .line 1074
    const/16 v28, 0x0

    .line 1075
    .line 1076
    const/16 v32, 0x0

    .line 1077
    .line 1078
    move-object/from16 v30, v4

    .line 1079
    .line 1080
    move/from16 v24, v5

    .line 1081
    .line 1082
    invoke-static/range {v24 .. v32}, Lo00;->h(IILwu0;Lxu0;Lyu0;Lzu0;Landroid/util/Size;Ljava/lang/String;Lmo2;)Lvu0;

    .line 1083
    .line 1084
    .line 1085
    move-result-object v1

    .line 1086
    new-instance v15, Lbi;

    .line 1087
    .line 1088
    invoke-static {v1}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 1089
    .line 1090
    .line 1091
    move-result-object v1

    .line 1092
    invoke-direct {v15, v1}, Lbi;-><init>(Ljava/util/List;)V

    .line 1093
    .line 1094
    .line 1095
    invoke-interface {v13, v15, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1096
    .line 1097
    .line 1098
    goto :goto_20

    .line 1099
    :cond_35
    const/4 v15, 0x0

    .line 1100
    :goto_20
    move-object v5, v15

    .line 1101
    goto :goto_21

    .line 1102
    :cond_36
    const/4 v5, 0x0

    .line 1103
    :goto_21
    iget-object v1, v0, Lhf;->h:Lbj;

    .line 1104
    .line 1105
    if-eqz v1, :cond_38

    .line 1106
    .line 1107
    sget-object v3, Ljc;->a:Lf7;

    .line 1108
    .line 1109
    iget-object v1, v1, Lbj;->V:Lhu0;

    .line 1110
    .line 1111
    sget-object v3, Ljc;->a:Lf7;

    .line 1112
    .line 1113
    const/4 v15, 0x0

    .line 1114
    invoke-virtual {v1, v3, v15}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1115
    .line 1116
    .line 1117
    move-result-object v1

    .line 1118
    if-nez v1, :cond_37

    .line 1119
    .line 1120
    goto :goto_22

    .line 1121
    :cond_37
    invoke-static {}, Lox0;->a()V

    .line 1122
    .line 1123
    .line 1124
    return-object v15

    .line 1125
    :cond_38
    const/4 v15, 0x0

    .line 1126
    :goto_22
    iget-object v1, v0, Lhf;->c:Lz60;

    .line 1127
    .line 1128
    iget-object v1, v1, Lz60;->b:Ljava/lang/String;

    .line 1129
    .line 1130
    invoke-virtual {v13}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    .line 1131
    .line 1132
    .line 1133
    move-result-object v3

    .line 1134
    invoke-static {v3}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 1135
    .line 1136
    .line 1137
    move-result-object v3

    .line 1138
    invoke-virtual {v9}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 1139
    .line 1140
    .line 1141
    move-result-object v4

    .line 1142
    invoke-static {v4}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 1143
    .line 1144
    .line 1145
    move-result-object v4

    .line 1146
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1147
    .line 1148
    .line 1149
    move-result v8

    .line 1150
    if-eqz v8, :cond_39

    .line 1151
    .line 1152
    move-object v10, v15

    .line 1153
    :cond_39
    iget-object v8, v0, Lhf;->a:Lpd;

    .line 1154
    .line 1155
    iget-object v0, v0, Lhf;->b:Lxm;

    .line 1156
    .line 1157
    const/4 v15, 0x2

    .line 1158
    new-array v9, v15, [Ld11;

    .line 1159
    .line 1160
    const/16 v16, 0x0

    .line 1161
    .line 1162
    aput-object v8, v9, v16

    .line 1163
    .line 1164
    const/16 v17, 0x1

    .line 1165
    .line 1166
    aput-object v0, v9, v17

    .line 1167
    .line 1168
    invoke-static {v9}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 1169
    .line 1170
    .line 1171
    move-result-object v0

    .line 1172
    if-eqz p4, :cond_3a

    .line 1173
    .line 1174
    invoke-static/range {p4 .. p4}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 1175
    .line 1176
    .line 1177
    move-result-object v8

    .line 1178
    :goto_23
    move-object v9, v2

    .line 1179
    move-object v2, v3

    .line 1180
    move-object v3, v4

    .line 1181
    move-object v11, v8

    .line 1182
    move-object v4, v10

    .line 1183
    move-object v10, v0

    .line 1184
    goto :goto_24

    .line 1185
    :cond_3a
    sget-object v8, Ljz;->V:Ljz;

    .line 1186
    .line 1187
    goto :goto_23

    .line 1188
    :goto_24
    new-instance v0, Lbf;

    .line 1189
    .line 1190
    move/from16 v8, p1

    .line 1191
    .line 1192
    move-object/from16 v12, v23

    .line 1193
    .line 1194
    invoke-direct/range {v0 .. v12}, Lbf;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;Lbi;ILjava/util/LinkedHashMap;ILuo0;Ljava/util/List;Ljava/util/List;Ldf;)V

    .line 1195
    .line 1196
    .line 1197
    new-instance v1, Lgf;

    .line 1198
    .line 1199
    invoke-static {v13}, Lbp0;->f(Ljava/util/LinkedHashMap;)Ljava/util/Map;

    .line 1200
    .line 1201
    .line 1202
    move-result-object v2

    .line 1203
    invoke-direct {v1, v0, v2}, Lgf;-><init>(Lbf;Ljava/util/Map;)V

    .line 1204
    .line 1205
    .line 1206
    return-object v1
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "CameraGraphConfigProvider<"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lhf;->c:Lz60;

    .line 9
    .line 10
    iget-object p0, p0, Lz60;->b:Ljava/lang/String;

    .line 11
    .line 12
    invoke-static {p0}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    const/16 p0, 0x3e

    .line 20
    .line 21
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    return-object p0
.end method
