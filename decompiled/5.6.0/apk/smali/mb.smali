.class public final Lmb;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Log1;

.field public final b:Ltc;

.field public final c:Lbd;

.field public final d:Lbz0;

.field public final e:Lyc0;

.field public final f:Ljava/lang/Object;

.field public final g:Ljava/util/LinkedHashSet;


# direct methods
.method public constructor <init>(Log1;Ltc;Lbd;Lbz0;Lyc0;Landroid/content/Context;)V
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
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object p1, p0, Lmb;->a:Log1;

    .line 17
    .line 18
    iput-object p2, p0, Lmb;->b:Ltc;

    .line 19
    .line 20
    iput-object p3, p0, Lmb;->c:Lbd;

    .line 21
    .line 22
    iput-object p4, p0, Lmb;->d:Lbz0;

    .line 23
    .line 24
    iput-object p5, p0, Lmb;->e:Lyc0;

    .line 25
    .line 26
    new-instance p1, Ljava/lang/Object;

    .line 27
    .line 28
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    iput-object p1, p0, Lmb;->f:Ljava/lang/Object;

    .line 32
    .line 33
    new-instance p1, Ljava/util/LinkedHashSet;

    .line 34
    .line 35
    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 36
    .line 37
    .line 38
    iput-object p1, p0, Lmb;->g:Ljava/util/LinkedHashSet;

    .line 39
    .line 40
    return-void
.end method


# virtual methods
.method public final a(Lbf;Lap;)Ljava/lang/Object;
    .locals 28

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
    instance-of v3, v2, Lkb;

    .line 8
    .line 9
    if-eqz v3, :cond_0

    .line 10
    .line 11
    move-object v3, v2

    .line 12
    check-cast v3, Lkb;

    .line 13
    .line 14
    iget v4, v3, Lkb;->d0:I

    .line 15
    .line 16
    const/high16 v5, -0x80000000

    .line 17
    .line 18
    and-int v6, v4, v5

    .line 19
    .line 20
    if-eqz v6, :cond_0

    .line 21
    .line 22
    sub-int/2addr v4, v5

    .line 23
    iput v4, v3, Lkb;->d0:I

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    new-instance v3, Lkb;

    .line 27
    .line 28
    invoke-direct {v3, v0, v2}, Lkb;-><init>(Lmb;Lap;)V

    .line 29
    .line 30
    .line 31
    :goto_0
    iget-object v2, v3, Lkb;->b0:Ljava/lang/Object;

    .line 32
    .line 33
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    iget v5, v3, Lkb;->d0:I

    .line 38
    .line 39
    const-string v6, "CXCP"

    .line 40
    .line 41
    iget-object v0, v0, Lmb;->b:Ltc;

    .line 42
    .line 43
    const/4 v7, 0x2

    .line 44
    const/4 v8, 0x0

    .line 45
    const/4 v9, 0x1

    .line 46
    const/4 v10, 0x0

    .line 47
    if-eqz v5, :cond_3

    .line 48
    .line 49
    if-eq v5, v9, :cond_2

    .line 50
    .line 51
    if-ne v5, v7, :cond_1

    .line 52
    .line 53
    iget-object v0, v3, Lkb;->a0:Ljava/lang/Object;

    .line 54
    .line 55
    invoke-static {v0}, Lf0;->g(Ljava/lang/Object;)Landroid/hardware/camera2/params/SessionConfiguration;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    iget-object v1, v3, Lkb;->Z:Lb2;

    .line 60
    .line 61
    iget-object v3, v3, Lkb;->Y:Lbf;

    .line 62
    .line 63
    invoke-static {v2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    move-object v5, v0

    .line 67
    goto/16 :goto_7

    .line 68
    .line 69
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 70
    .line 71
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    return-object v8

    .line 75
    :cond_2
    iget-object v1, v3, Lkb;->Y:Lbf;

    .line 76
    .line 77
    invoke-static {v2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    goto :goto_1

    .line 81
    :cond_3
    invoke-static {v2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 82
    .line 83
    .line 84
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 85
    .line 86
    const/16 v5, 0x23

    .line 87
    .line 88
    if-ge v2, v5, :cond_4

    .line 89
    .line 90
    new-instance v0, Ljo;

    .line 91
    .line 92
    invoke-direct {v0, v10}, Ljo;-><init>(I)V

    .line 93
    .line 94
    .line 95
    return-object v0

    .line 96
    :cond_4
    iget-object v2, v1, Lbf;->a:Ljava/lang/String;

    .line 97
    .line 98
    iput-object v1, v3, Lkb;->Y:Lbf;

    .line 99
    .line 100
    iput v9, v3, Lkb;->d0:I

    .line 101
    .line 102
    invoke-virtual {v0, v2, v3}, Ltc;->a(Ljava/lang/String;Lap;)Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object v2

    .line 106
    if-ne v2, v4, :cond_5

    .line 107
    .line 108
    goto/16 :goto_6

    .line 109
    .line 110
    :cond_5
    :goto_1
    check-cast v2, Lb2;

    .line 111
    .line 112
    iget v5, v1, Lbf;->h:I

    .line 113
    .line 114
    iget-object v11, v1, Lbf;->a:Ljava/lang/String;

    .line 115
    .line 116
    if-nez v5, :cond_6

    .line 117
    .line 118
    move v5, v10

    .line 119
    goto :goto_2

    .line 120
    :cond_6
    if-ne v5, v9, :cond_7

    .line 121
    .line 122
    move v5, v9

    .line 123
    goto :goto_2

    .line 124
    :cond_7
    if-ne v5, v7, :cond_8

    .line 125
    .line 126
    new-instance v0, Ljava/lang/StringBuilder;

    .line 127
    .line 128
    const-string v2, "Unsupported session mode: "

    .line 129
    .line 130
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 131
    .line 132
    .line 133
    iget v1, v1, Lbf;->h:I

    .line 134
    .line 135
    invoke-static {v1}, Lix1;->a(I)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v1

    .line 139
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v0

    .line 146
    invoke-static {v6, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    .line 148
    .line 149
    new-instance v0, Ljo;

    .line 150
    .line 151
    invoke-direct {v0, v10}, Ljo;-><init>(I)V

    .line 152
    .line 153
    .line 154
    return-object v0

    .line 155
    :cond_8
    :goto_2
    new-instance v12, Ljava/util/LinkedHashSet;

    .line 156
    .line 157
    invoke-direct {v12}, Ljava/util/LinkedHashSet;-><init>()V

    .line 158
    .line 159
    .line 160
    iget-object v13, v1, Lbf;->b:Ljava/util/List;

    .line 161
    .line 162
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 163
    .line 164
    .line 165
    move-result-object v13

    .line 166
    :cond_9
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    .line 167
    .line 168
    .line 169
    move-result v14

    .line 170
    if-eqz v14, :cond_d

    .line 171
    .line 172
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    move-result-object v14

    .line 176
    check-cast v14, Lbi;

    .line 177
    .line 178
    iget-object v14, v14, Lbi;->a:Ljava/util/List;

    .line 179
    .line 180
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 181
    .line 182
    .line 183
    move-result-object v14

    .line 184
    :goto_3
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    .line 185
    .line 186
    .line 187
    move-result v15

    .line 188
    if-eqz v15, :cond_9

    .line 189
    .line 190
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 191
    .line 192
    .line 193
    move-result-object v15

    .line 194
    check-cast v15, Lvu0;

    .line 195
    .line 196
    iget v8, v15, Lvu0;->b:I

    .line 197
    .line 198
    iget-object v10, v15, Lvu0;->c:Ljava/lang/String;

    .line 199
    .line 200
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 201
    .line 202
    .line 203
    move-result-object v17

    .line 204
    sget-object v18, Lmo2;->k0:Lmo2;

    .line 205
    .line 206
    iget-object v8, v15, Lvu0;->d:Lxu0;

    .line 207
    .line 208
    iget-object v9, v15, Lvu0;->e:Lwu0;

    .line 209
    .line 210
    iget-object v7, v15, Lvu0;->f:Lyu0;

    .line 211
    .line 212
    move-object/from16 v21, v7

    .line 213
    .line 214
    iget-object v7, v15, Lvu0;->h:Ljava/util/List;

    .line 215
    .line 216
    iget-object v15, v15, Lvu0;->a:Landroid/util/Size;

    .line 217
    .line 218
    if-nez v10, :cond_a

    .line 219
    .line 220
    const/16 v16, 0x0

    .line 221
    .line 222
    goto :goto_4

    .line 223
    :cond_a
    invoke-virtual {v10, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 224
    .line 225
    .line 226
    move-result v16

    .line 227
    :goto_4
    if-nez v16, :cond_b

    .line 228
    .line 229
    move-object/from16 v26, v10

    .line 230
    .line 231
    goto :goto_5

    .line 232
    :cond_b
    const/16 v26, 0x0

    .line 233
    .line 234
    :goto_5
    const/16 v27, 0x600

    .line 235
    .line 236
    const/16 v16, 0x0

    .line 237
    .line 238
    const/16 v24, 0x0

    .line 239
    .line 240
    const/16 v25, 0x0

    .line 241
    .line 242
    move-object/from16 v22, v7

    .line 243
    .line 244
    move-object/from16 v19, v8

    .line 245
    .line 246
    move-object/from16 v20, v9

    .line 247
    .line 248
    move-object/from16 v23, v15

    .line 249
    .line 250
    invoke-static/range {v16 .. v27}, Lbj2;->i(Landroid/view/Surface;Ljava/lang/Integer;Lmo2;Lxu0;Lwu0;Lyu0;Ljava/util/List;Landroid/util/Size;ZILjava/lang/String;I)Li3;

    .line 251
    .line 252
    .line 253
    move-result-object v7

    .line 254
    if-eqz v7, :cond_c

    .line 255
    .line 256
    const-class v8, Landroid/hardware/camera2/params/OutputConfiguration;

    .line 257
    .line 258
    invoke-static {v8}, Ln01;->a(Ljava/lang/Class;)Lfl;

    .line 259
    .line 260
    .line 261
    move-result-object v8

    .line 262
    invoke-virtual {v7, v8}, Li3;->n(Lfl;)Ljava/lang/Object;

    .line 263
    .line 264
    .line 265
    move-result-object v7

    .line 266
    check-cast v7, Landroid/hardware/camera2/params/OutputConfiguration;

    .line 267
    .line 268
    if-eqz v7, :cond_c

    .line 269
    .line 270
    invoke-interface {v12, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 271
    .line 272
    .line 273
    :cond_c
    const/4 v7, 0x2

    .line 274
    const/4 v8, 0x0

    .line 275
    const/4 v9, 0x1

    .line 276
    const/4 v10, 0x0

    .line 277
    goto :goto_3

    .line 278
    :cond_d
    invoke-static {v12}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 279
    .line 280
    .line 281
    move-result-object v7

    .line 282
    invoke-static {v5, v7}, Lu3;->h(ILjava/util/List;)Landroid/hardware/camera2/params/SessionConfiguration;

    .line 283
    .line 284
    .line 285
    move-result-object v5

    .line 286
    iput-object v1, v3, Lkb;->Y:Lbf;

    .line 287
    .line 288
    iput-object v2, v3, Lkb;->Z:Lb2;

    .line 289
    .line 290
    iput-object v5, v3, Lkb;->a0:Ljava/lang/Object;

    .line 291
    .line 292
    const/4 v7, 0x2

    .line 293
    iput v7, v3, Lkb;->d0:I

    .line 294
    .line 295
    invoke-virtual {v0, v11, v3}, Ltc;->b(Ljava/lang/String;Lap;)Ljava/lang/Object;

    .line 296
    .line 297
    .line 298
    move-result-object v0

    .line 299
    if-ne v0, v4, :cond_e

    .line 300
    .line 301
    :goto_6
    return-object v4

    .line 302
    :cond_e
    move-object v3, v1

    .line 303
    move-object v1, v2

    .line 304
    move-object v2, v0

    .line 305
    :goto_7
    check-cast v2, Lxc;

    .line 306
    .line 307
    if-eqz v2, :cond_18

    .line 308
    .line 309
    iget v0, v3, Lbf;->f:I

    .line 310
    .line 311
    iget-object v4, v2, Lxc;->b:Ljava/lang/String;

    .line 312
    .line 313
    iget-object v7, v2, Lxc;->c:Lyc;

    .line 314
    .line 315
    :try_start_0
    iget-object v2, v2, Lxc;->a:Landroid/hardware/camera2/CameraDevice$CameraDeviceSetup;

    .line 316
    .line 317
    invoke-static {v2, v0}, Lu3;->d(Landroid/hardware/camera2/CameraDevice$CameraDeviceSetup;I)Landroid/hardware/camera2/CaptureRequest$Builder;

    .line 318
    .line 319
    .line 320
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 321
    goto/16 :goto_c

    .line 322
    .line 323
    :catch_0
    move-exception v0

    .line 324
    instance-of v2, v0, Landroid/hardware/camera2/CameraAccessException;

    .line 325
    .line 326
    if-eqz v2, :cond_14

    .line 327
    .line 328
    new-instance v2, Ljava/lang/StringBuilder;

    .line 329
    .line 330
    const-string v8, "Failed to execute call: Camera encountered an error: "

    .line 331
    .line 332
    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 333
    .line 334
    .line 335
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 336
    .line 337
    .line 338
    move-result-object v8

    .line 339
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 340
    .line 341
    .line 342
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 343
    .line 344
    .line 345
    move-result-object v2

    .line 346
    invoke-static {v6, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    .line 348
    .line 349
    check-cast v0, Landroid/hardware/camera2/CameraAccessException;

    .line 350
    .line 351
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraAccessException;->getReason()I

    .line 352
    .line 353
    .line 354
    move-result v2

    .line 355
    const/4 v8, 0x3

    .line 356
    const/4 v9, 0x1

    .line 357
    if-eq v2, v9, :cond_13

    .line 358
    .line 359
    const/4 v9, 0x2

    .line 360
    if-eq v2, v9, :cond_12

    .line 361
    .line 362
    if-eq v2, v8, :cond_11

    .line 363
    .line 364
    const/4 v8, 0x4

    .line 365
    if-eq v2, v8, :cond_10

    .line 366
    .line 367
    const/4 v8, 0x5

    .line 368
    if-eq v2, v8, :cond_f

    .line 369
    .line 370
    new-instance v2, Ljava/lang/StringBuilder;

    .line 371
    .line 372
    const-string v8, "Unexpected CameraAccessException: "

    .line 373
    .line 374
    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 375
    .line 376
    .line 377
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 378
    .line 379
    .line 380
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 381
    .line 382
    .line 383
    move-result-object v0

    .line 384
    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    .line 386
    .line 387
    const/16 v0, 0xb

    .line 388
    .line 389
    :goto_8
    const/4 v9, 0x1

    .line 390
    goto :goto_9

    .line 391
    :cond_f
    move v0, v9

    .line 392
    goto :goto_8

    .line 393
    :cond_10
    const/4 v0, 0x1

    .line 394
    goto :goto_8

    .line 395
    :cond_11
    const/4 v0, 0x0

    .line 396
    goto :goto_8

    .line 397
    :cond_12
    const/4 v0, 0x6

    .line 398
    goto :goto_8

    .line 399
    :cond_13
    move v0, v8

    .line 400
    :goto_9
    invoke-virtual {v7, v0, v4, v9}, Lyc;->a(ILjava/lang/String;Z)V

    .line 401
    .line 402
    .line 403
    goto :goto_b

    .line 404
    :cond_14
    instance-of v2, v0, Ljava/lang/IllegalArgumentException;

    .line 405
    .line 406
    if-nez v2, :cond_17

    .line 407
    .line 408
    instance-of v2, v0, Ljava/lang/SecurityException;

    .line 409
    .line 410
    if-nez v2, :cond_17

    .line 411
    .line 412
    instance-of v2, v0, Ljava/lang/UnsupportedOperationException;

    .line 413
    .line 414
    if-nez v2, :cond_17

    .line 415
    .line 416
    instance-of v2, v0, Ljava/lang/NullPointerException;

    .line 417
    .line 418
    if-eqz v2, :cond_15

    .line 419
    .line 420
    goto :goto_a

    .line 421
    :cond_15
    instance-of v2, v0, Ljava/lang/IllegalStateException;

    .line 422
    .line 423
    if-eqz v2, :cond_16

    .line 424
    .line 425
    const-string v0, "Failed to execute call: Camera may be closed"

    .line 426
    .line 427
    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    .line 429
    .line 430
    goto :goto_b

    .line 431
    :cond_16
    throw v0

    .line 432
    :cond_17
    :goto_a
    new-instance v2, Ljava/lang/StringBuilder;

    .line 433
    .line 434
    const-string v8, "Failed to execute call: Unexpected exception: "

    .line 435
    .line 436
    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 437
    .line 438
    .line 439
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 440
    .line 441
    .line 442
    move-result-object v0

    .line 443
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 444
    .line 445
    .line 446
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 447
    .line 448
    .line 449
    move-result-object v0

    .line 450
    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    .line 452
    .line 453
    const/16 v0, 0x9

    .line 454
    .line 455
    const/4 v2, 0x0

    .line 456
    invoke-virtual {v7, v0, v4, v2}, Lyc;->a(ILjava/lang/String;Z)V

    .line 457
    .line 458
    .line 459
    :cond_18
    :goto_b
    const/4 v0, 0x0

    .line 460
    :goto_c
    if-eqz v0, :cond_1c

    .line 461
    .line 462
    iget-object v2, v3, Lbf;->g:Ljava/util/Map;

    .line 463
    .line 464
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 465
    .line 466
    .line 467
    move-result-object v2

    .line 468
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 469
    .line 470
    .line 471
    move-result-object v2

    .line 472
    :cond_19
    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 473
    .line 474
    .line 475
    move-result v3

    .line 476
    if-eqz v3, :cond_1b

    .line 477
    .line 478
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 479
    .line 480
    .line 481
    move-result-object v3

    .line 482
    check-cast v3, Ljava/util/Map$Entry;

    .line 483
    .line 484
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 485
    .line 486
    .line 487
    move-result-object v4

    .line 488
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 489
    .line 490
    .line 491
    move-result-object v3

    .line 492
    instance-of v6, v4, Landroid/hardware/camera2/CaptureRequest$Key;

    .line 493
    .line 494
    if-eqz v6, :cond_1a

    .line 495
    .line 496
    check-cast v4, Landroid/hardware/camera2/CaptureRequest$Key;

    .line 497
    .line 498
    goto :goto_e

    .line 499
    :cond_1a
    const/4 v4, 0x0

    .line 500
    :goto_e
    if-eqz v4, :cond_19

    .line 501
    .line 502
    invoke-virtual {v0, v4, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 503
    .line 504
    .line 505
    goto :goto_d

    .line 506
    :cond_1b
    invoke-virtual {v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    .line 507
    .line 508
    .line 509
    move-result-object v0

    .line 510
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 511
    .line 512
    .line 513
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 514
    .line 515
    .line 516
    invoke-static {v5, v0}, Lf0;->r(Landroid/hardware/camera2/params/SessionConfiguration;Landroid/hardware/camera2/CaptureRequest;)V

    .line 517
    .line 518
    .line 519
    :cond_1c
    if-eqz v1, :cond_1d

    .line 520
    .line 521
    invoke-virtual {v1, v5}, Lb2;->a(Landroid/hardware/camera2/params/SessionConfiguration;)Loe;

    .line 522
    .line 523
    .line 524
    move-result-object v0

    .line 525
    iget v0, v0, Loe;->V:I

    .line 526
    .line 527
    new-instance v8, Ljava/lang/Integer;

    .line 528
    .line 529
    invoke-direct {v8, v0}, Ljava/lang/Integer;-><init>(I)V

    .line 530
    .line 531
    .line 532
    goto :goto_f

    .line 533
    :cond_1d
    const/4 v8, 0x0

    .line 534
    :goto_f
    if-eqz v8, :cond_1e

    .line 535
    .line 536
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 537
    .line 538
    .line 539
    move-result v0

    .line 540
    new-instance v1, Ljo;

    .line 541
    .line 542
    invoke-direct {v1, v0}, Ljo;-><init>(I)V

    .line 543
    .line 544
    .line 545
    return-object v1

    .line 546
    :cond_1e
    new-instance v0, Ljo;

    .line 547
    .line 548
    const/4 v2, 0x0

    .line 549
    invoke-direct {v0, v2}, Ljo;-><init>(I)V

    .line 550
    .line 551
    .line 552
    return-object v0
.end method
