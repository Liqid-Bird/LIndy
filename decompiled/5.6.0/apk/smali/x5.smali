.class public final synthetic Lx5;
.super Lja0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic V:I


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    .line 1
    iput p7, p0, Lx5;->V:I

    .line 2
    .line 3
    invoke-direct/range {p0 .. p6}, Lia0;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lx5;->V:I

    .line 4
    .line 5
    const-string v2, "emitLog"

    .line 6
    .line 7
    const-string v3, "code is required"

    .line 8
    .line 9
    const-string v4, "code"

    .line 10
    .line 11
    const-string v5, "emitError"

    .line 12
    .line 13
    const-string v6, "setAudioContext"

    .line 14
    .line 15
    const-string v7, "message"

    .line 16
    .line 17
    const-string v8, "message is required"

    .line 18
    .line 19
    const/4 v9, -0x1

    .line 20
    const/4 v11, 0x1

    .line 21
    const/4 v12, 0x0

    .line 22
    packed-switch v1, :pswitch_data_0

    .line 23
    .line 24
    .line 25
    move-object/from16 v1, p1

    .line 26
    .line 27
    check-cast v1, Ljava/util/List;

    .line 28
    .line 29
    move-object/from16 v2, p2

    .line 30
    .line 31
    check-cast v2, Lkotlin/coroutines/Continuation;

    .line 32
    .line 33
    iget-object v0, v0, Lab;->receiver:Ljava/lang/Object;

    .line 34
    .line 35
    check-cast v0, Lmd0;

    .line 36
    .line 37
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 38
    .line 39
    .line 40
    sget-object v3, Lad0;->c:Lad0;

    .line 41
    .line 42
    sget-object v4, Lad0;->b:Lad0;

    .line 43
    .line 44
    sget-object v5, Lad0;->a:Lad0;

    .line 45
    .line 46
    sget-object v6, Lad0;->d:Lad0;

    .line 47
    .line 48
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 49
    .line 50
    .line 51
    move-result v7

    .line 52
    if-ne v7, v11, :cond_1

    .line 53
    .line 54
    :cond_0
    const/4 v7, 0x0

    .line 55
    goto/16 :goto_8

    .line 56
    .line 57
    :cond_1
    invoke-interface {v1}, Ljava/util/Collection;->size()I

    .line 58
    .line 59
    .line 60
    move-result v7

    .line 61
    add-int/2addr v7, v9

    .line 62
    if-ltz v7, :cond_5

    .line 63
    .line 64
    move v8, v9

    .line 65
    :goto_0
    add-int/lit8 v13, v7, -0x1

    .line 66
    .line 67
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v14

    .line 71
    check-cast v14, Lhd0;

    .line 72
    .line 73
    invoke-static {v14, v5}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v15

    .line 77
    if-nez v15, :cond_11

    .line 78
    .line 79
    invoke-static {v14, v4}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    move-result v15

    .line 83
    if-nez v15, :cond_11

    .line 84
    .line 85
    invoke-static {v14, v6}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    move-result v15

    .line 89
    if-nez v15, :cond_11

    .line 90
    .line 91
    invoke-static {v14, v3}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 92
    .line 93
    .line 94
    move-result v15

    .line 95
    if-eqz v15, :cond_2

    .line 96
    .line 97
    goto/16 :goto_8

    .line 98
    .line 99
    :cond_2
    instance-of v14, v14, Lfd0;

    .line 100
    .line 101
    if-eqz v14, :cond_3

    .line 102
    .line 103
    if-gez v8, :cond_3

    .line 104
    .line 105
    move v8, v7

    .line 106
    :cond_3
    if-gez v13, :cond_4

    .line 107
    .line 108
    move v7, v8

    .line 109
    goto :goto_1

    .line 110
    :cond_4
    move v7, v13

    .line 111
    goto :goto_0

    .line 112
    :cond_5
    move v7, v9

    .line 113
    :goto_1
    if-ltz v7, :cond_6

    .line 114
    .line 115
    goto/16 :goto_8

    .line 116
    .line 117
    :cond_6
    invoke-interface {v1}, Ljava/util/Collection;->size()I

    .line 118
    .line 119
    .line 120
    move-result v7

    .line 121
    move v8, v9

    .line 122
    move v13, v8

    .line 123
    const/4 v14, 0x0

    .line 124
    :goto_2
    if-ge v14, v7, :cond_a

    .line 125
    .line 126
    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v15

    .line 130
    check-cast v15, Lhd0;

    .line 131
    .line 132
    instance-of v9, v15, Ldd0;

    .line 133
    .line 134
    if-eqz v9, :cond_7

    .line 135
    .line 136
    move v8, v14

    .line 137
    goto :goto_3

    .line 138
    :cond_7
    instance-of v9, v15, Lcd0;

    .line 139
    .line 140
    if-eqz v9, :cond_8

    .line 141
    .line 142
    move v13, v14

    .line 143
    goto :goto_3

    .line 144
    :cond_8
    instance-of v9, v15, Led0;

    .line 145
    .line 146
    if-nez v9, :cond_9

    .line 147
    .line 148
    goto :goto_4

    .line 149
    :cond_9
    :goto_3
    add-int/lit8 v14, v14, 0x1

    .line 150
    .line 151
    const/4 v9, -0x1

    .line 152
    goto :goto_2

    .line 153
    :cond_a
    :goto_4
    if-ltz v8, :cond_c

    .line 154
    .line 155
    :cond_b
    :goto_5
    move v7, v8

    .line 156
    goto :goto_8

    .line 157
    :cond_c
    if-ltz v13, :cond_d

    .line 158
    .line 159
    move v7, v13

    .line 160
    goto :goto_8

    .line 161
    :cond_d
    iget-object v7, v0, Lmd0;->i0:Le11;

    .line 162
    .line 163
    if-eqz v7, :cond_f

    .line 164
    .line 165
    iget-object v7, v0, Lmd0;->h0:Lj5;

    .line 166
    .line 167
    invoke-virtual {v7}, Lj5;->b()Z

    .line 168
    .line 169
    .line 170
    move-result v7

    .line 171
    if-eqz v7, :cond_f

    .line 172
    .line 173
    invoke-interface {v1}, Ljava/util/Collection;->size()I

    .line 174
    .line 175
    .line 176
    move-result v7

    .line 177
    const/4 v8, 0x0

    .line 178
    :goto_6
    if-ge v8, v7, :cond_f

    .line 179
    .line 180
    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 181
    .line 182
    .line 183
    move-result-object v9

    .line 184
    check-cast v9, Lhd0;

    .line 185
    .line 186
    instance-of v13, v9, Lbd0;

    .line 187
    .line 188
    if-nez v13, :cond_b

    .line 189
    .line 190
    instance-of v9, v9, Lgd0;

    .line 191
    .line 192
    if-eqz v9, :cond_e

    .line 193
    .line 194
    goto :goto_5

    .line 195
    :cond_e
    add-int/lit8 v8, v8, 0x1

    .line 196
    .line 197
    goto :goto_6

    .line 198
    :cond_f
    invoke-interface {v1}, Ljava/util/Collection;->size()I

    .line 199
    .line 200
    .line 201
    move-result v7

    .line 202
    const/4 v9, 0x0

    .line 203
    const/16 v16, -0x1

    .line 204
    .line 205
    :goto_7
    if-ge v9, v7, :cond_10

    .line 206
    .line 207
    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 208
    .line 209
    .line 210
    move-result-object v8

    .line 211
    check-cast v8, Lhd0;

    .line 212
    .line 213
    instance-of v8, v8, Led0;

    .line 214
    .line 215
    if-eqz v8, :cond_10

    .line 216
    .line 217
    add-int/lit8 v8, v9, 0x1

    .line 218
    .line 219
    move/from16 v16, v9

    .line 220
    .line 221
    move v9, v8

    .line 222
    goto :goto_7

    .line 223
    :cond_10
    if-ltz v16, :cond_0

    .line 224
    .line 225
    move/from16 v7, v16

    .line 226
    .line 227
    :cond_11
    :goto_8
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 228
    .line 229
    .line 230
    move-result-object v8

    .line 231
    check-cast v8, Lhd0;

    .line 232
    .line 233
    invoke-static {v8, v4}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 234
    .line 235
    .line 236
    move-result v4

    .line 237
    if-eqz v4, :cond_12

    .line 238
    .line 239
    invoke-interface {v1, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 240
    .line 241
    .line 242
    goto/16 :goto_f

    .line 243
    .line 244
    :cond_12
    invoke-static {v8, v3}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 245
    .line 246
    .line 247
    move-result v3

    .line 248
    if-eqz v3, :cond_14

    .line 249
    .line 250
    invoke-virtual {v0, v1, v2}, Lmd0;->i(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 251
    .line 252
    .line 253
    move-result-object v12

    .line 254
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 255
    .line 256
    .line 257
    move-result-object v0

    .line 258
    if-ne v12, v0, :cond_13

    .line 259
    .line 260
    goto/16 :goto_10

    .line 261
    .line 262
    :cond_13
    sget-object v12, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 263
    .line 264
    goto/16 :goto_10

    .line 265
    .line 266
    :cond_14
    invoke-static {v8, v5}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 267
    .line 268
    .line 269
    move-result v3

    .line 270
    if-eqz v3, :cond_19

    .line 271
    .line 272
    iget-object v2, v0, Lmd0;->n0:Ljj;

    .line 273
    .line 274
    if-eqz v2, :cond_15

    .line 275
    .line 276
    invoke-virtual {v2}, Ljj;->a()V

    .line 277
    .line 278
    .line 279
    :cond_15
    iput-object v12, v0, Lmd0;->i0:Le11;

    .line 280
    .line 281
    invoke-interface {v1, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 282
    .line 283
    .line 284
    const/4 v10, 0x0

    .line 285
    :goto_9
    if-ge v10, v7, :cond_26

    .line 286
    .line 287
    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 288
    .line 289
    .line 290
    move-result-object v2

    .line 291
    check-cast v2, Lhd0;

    .line 292
    .line 293
    invoke-static {v2, v6}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 294
    .line 295
    .line 296
    move-result v3

    .line 297
    if-nez v3, :cond_18

    .line 298
    .line 299
    invoke-static {v2, v5}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 300
    .line 301
    .line 302
    move-result v3

    .line 303
    if-nez v3, :cond_18

    .line 304
    .line 305
    instance-of v3, v2, Led0;

    .line 306
    .line 307
    if-nez v3, :cond_18

    .line 308
    .line 309
    instance-of v3, v2, Lgd0;

    .line 310
    .line 311
    if-eqz v3, :cond_16

    .line 312
    .line 313
    goto :goto_a

    .line 314
    :cond_16
    instance-of v2, v2, Lbd0;

    .line 315
    .line 316
    if-eqz v2, :cond_17

    .line 317
    .line 318
    invoke-virtual {v0, v12}, Lmd0;->a(Ljava/util/ArrayList;)V

    .line 319
    .line 320
    .line 321
    goto :goto_a

    .line 322
    :cond_17
    add-int/lit8 v10, v10, 0x1

    .line 323
    .line 324
    goto :goto_9

    .line 325
    :cond_18
    :goto_a
    invoke-interface {v1, v10}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 326
    .line 327
    .line 328
    add-int/lit8 v7, v7, -0x1

    .line 329
    .line 330
    goto :goto_9

    .line 331
    :cond_19
    invoke-static {v8, v6}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 332
    .line 333
    .line 334
    move-result v3

    .line 335
    if-eqz v3, :cond_1d

    .line 336
    .line 337
    iget-object v2, v0, Lmd0;->n0:Ljj;

    .line 338
    .line 339
    if-eqz v2, :cond_1a

    .line 340
    .line 341
    invoke-virtual {v2}, Ljj;->i()V

    .line 342
    .line 343
    .line 344
    :cond_1a
    iput-object v12, v0, Lmd0;->i0:Le11;

    .line 345
    .line 346
    invoke-interface {v1, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 347
    .line 348
    .line 349
    const/4 v10, 0x0

    .line 350
    :goto_b
    if-ge v10, v7, :cond_26

    .line 351
    .line 352
    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 353
    .line 354
    .line 355
    move-result-object v0

    .line 356
    check-cast v0, Lhd0;

    .line 357
    .line 358
    invoke-static {v0, v6}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 359
    .line 360
    .line 361
    move-result v2

    .line 362
    if-nez v2, :cond_1c

    .line 363
    .line 364
    instance-of v0, v0, Led0;

    .line 365
    .line 366
    if-eqz v0, :cond_1b

    .line 367
    .line 368
    goto :goto_c

    .line 369
    :cond_1b
    add-int/lit8 v10, v10, 0x1

    .line 370
    .line 371
    goto :goto_b

    .line 372
    :cond_1c
    :goto_c
    invoke-interface {v1, v10}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 373
    .line 374
    .line 375
    add-int/lit8 v7, v7, -0x1

    .line 376
    .line 377
    goto :goto_b

    .line 378
    :cond_1d
    instance-of v3, v8, Lfd0;

    .line 379
    .line 380
    if-eqz v3, :cond_1f

    .line 381
    .line 382
    check-cast v8, Lfd0;

    .line 383
    .line 384
    invoke-virtual {v0, v1, v7, v8, v2}, Lmd0;->h(Ljava/util/List;ILfd0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 385
    .line 386
    .line 387
    move-result-object v12

    .line 388
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 389
    .line 390
    .line 391
    move-result-object v0

    .line 392
    if-ne v12, v0, :cond_1e

    .line 393
    .line 394
    goto/16 :goto_10

    .line 395
    .line 396
    :cond_1e
    sget-object v12, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 397
    .line 398
    goto/16 :goto_10

    .line 399
    .line 400
    :cond_1f
    instance-of v2, v8, Lbd0;

    .line 401
    .line 402
    if-eqz v2, :cond_20

    .line 403
    .line 404
    check-cast v8, Lbd0;

    .line 405
    .line 406
    invoke-virtual {v0, v1, v7, v8, v11}, Lmd0;->e(Ljava/util/List;ILbd0;Z)V

    .line 407
    .line 408
    .line 409
    goto :goto_f

    .line 410
    :cond_20
    instance-of v2, v8, Lgd0;

    .line 411
    .line 412
    if-eqz v2, :cond_21

    .line 413
    .line 414
    check-cast v8, Lgd0;

    .line 415
    .line 416
    invoke-virtual {v0, v1, v7, v8}, Lmd0;->j(Ljava/util/List;ILgd0;)V

    .line 417
    .line 418
    .line 419
    goto :goto_f

    .line 420
    :cond_21
    instance-of v2, v8, Ldd0;

    .line 421
    .line 422
    if-eqz v2, :cond_25

    .line 423
    .line 424
    check-cast v8, Ldd0;

    .line 425
    .line 426
    iget-object v2, v0, Lmd0;->X:Ljava/util/Map;

    .line 427
    .line 428
    iget-object v3, v8, Ldd0;->a:Ljava/util/Map;

    .line 429
    .line 430
    iput-object v3, v0, Lmd0;->j0:Ljava/util/Map;

    .line 431
    .line 432
    iget-object v3, v8, Ldd0;->b:Ljava/util/Map;

    .line 433
    .line 434
    iput-object v3, v0, Lmd0;->k0:Ljava/util/Map;

    .line 435
    .line 436
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    .line 437
    .line 438
    .line 439
    move-result v4

    .line 440
    if-eqz v4, :cond_22

    .line 441
    .line 442
    goto :goto_d

    .line 443
    :cond_22
    new-instance v4, Luo0;

    .line 444
    .line 445
    invoke-direct {v4}, Luo0;-><init>()V

    .line 446
    .line 447
    .line 448
    invoke-virtual {v4, v3}, Luo0;->putAll(Ljava/util/Map;)V

    .line 449
    .line 450
    .line 451
    invoke-virtual {v4, v2}, Luo0;->putAll(Ljava/util/Map;)V

    .line 452
    .line 453
    .line 454
    invoke-virtual {v4}, Luo0;->b()Luo0;

    .line 455
    .line 456
    .line 457
    move-result-object v2

    .line 458
    :goto_d
    iput-object v2, v0, Lmd0;->l0:Ljava/util/Map;

    .line 459
    .line 460
    invoke-interface {v1, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 461
    .line 462
    .line 463
    const/4 v10, 0x0

    .line 464
    :goto_e
    if-ge v10, v7, :cond_24

    .line 465
    .line 466
    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 467
    .line 468
    .line 469
    move-result-object v2

    .line 470
    check-cast v2, Lhd0;

    .line 471
    .line 472
    instance-of v2, v2, Ldd0;

    .line 473
    .line 474
    if-eqz v2, :cond_23

    .line 475
    .line 476
    invoke-interface {v1, v10}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 477
    .line 478
    .line 479
    add-int/lit8 v7, v7, -0x1

    .line 480
    .line 481
    goto :goto_e

    .line 482
    :cond_23
    add-int/lit8 v10, v10, 0x1

    .line 483
    .line 484
    goto :goto_e

    .line 485
    :cond_24
    invoke-virtual {v0}, Lmd0;->l()Z

    .line 486
    .line 487
    .line 488
    goto :goto_f

    .line 489
    :cond_25
    instance-of v2, v8, Lcd0;

    .line 490
    .line 491
    if-nez v2, :cond_28

    .line 492
    .line 493
    instance-of v2, v8, Led0;

    .line 494
    .line 495
    if-eqz v2, :cond_27

    .line 496
    .line 497
    invoke-virtual {v0, v1, v7, v11}, Lmd0;->g(Ljava/util/List;IZ)V

    .line 498
    .line 499
    .line 500
    :cond_26
    :goto_f
    sget-object v12, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 501
    .line 502
    goto :goto_10

    .line 503
    :cond_27
    invoke-static {}, Lb5;->m()V

    .line 504
    .line 505
    .line 506
    :goto_10
    return-object v12

    .line 507
    :cond_28
    throw v12

    .line 508
    :pswitch_0
    move-object/from16 v1, p1

    .line 509
    .line 510
    check-cast v1, Lmq0;

    .line 511
    .line 512
    move-object/from16 v9, p2

    .line 513
    .line 514
    check-cast v9, Lg60;

    .line 515
    .line 516
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 517
    .line 518
    .line 519
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 520
    .line 521
    .line 522
    iget-object v0, v0, Lab;->receiver:Ljava/lang/Object;

    .line 523
    .line 524
    check-cast v0, Ly5;

    .line 525
    .line 526
    iget-object v10, v0, Ly5;->Z:Ljava/util/concurrent/ConcurrentHashMap;

    .line 527
    .line 528
    iget-object v13, v1, Lmq0;->a:Ljava/lang/String;

    .line 529
    .line 530
    invoke-virtual {v13}, Ljava/lang/String;->hashCode()I

    .line 531
    .line 532
    .line 533
    move-result v14

    .line 534
    sparse-switch v14, :sswitch_data_0

    .line 535
    .line 536
    .line 537
    goto/16 :goto_12

    .line 538
    .line 539
    :sswitch_0
    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 540
    .line 541
    .line 542
    move-result v2

    .line 543
    if-nez v2, :cond_29

    .line 544
    .line 545
    goto/16 :goto_12

    .line 546
    .line 547
    :cond_29
    invoke-virtual {v0}, Ly5;->a()Landroid/media/AudioManager;

    .line 548
    .line 549
    .line 550
    move-result-object v2

    .line 551
    iget-object v3, v0, Ly5;->a0:Lr5;

    .line 552
    .line 553
    iget v3, v3, Lr5;->f:I

    .line 554
    .line 555
    invoke-virtual {v2, v3}, Landroid/media/AudioManager;->setMode(I)V

    .line 556
    .line 557
    .line 558
    iget-object v3, v0, Ly5;->a0:Lr5;

    .line 559
    .line 560
    iget-boolean v3, v3, Lr5;->a:Z

    .line 561
    .line 562
    invoke-virtual {v2, v3}, Landroid/media/AudioManager;->setSpeakerphoneOn(Z)V

    .line 563
    .line 564
    .line 565
    invoke-static {v1}, Lov1;->a(Lmq0;)Lr5;

    .line 566
    .line 567
    .line 568
    move-result-object v1

    .line 569
    iput-object v1, v0, Ly5;->a0:Lr5;

    .line 570
    .line 571
    goto/16 :goto_13

    .line 572
    .line 573
    :sswitch_1
    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 574
    .line 575
    .line 576
    move-result v2

    .line 577
    if-nez v2, :cond_2a

    .line 578
    .line 579
    goto :goto_12

    .line 580
    :cond_2a
    invoke-virtual {v1, v4}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 581
    .line 582
    .line 583
    move-result-object v2

    .line 584
    check-cast v2, Ljava/lang/String;

    .line 585
    .line 586
    if-eqz v2, :cond_2d

    .line 587
    .line 588
    invoke-virtual {v1, v7}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 589
    .line 590
    .line 591
    move-result-object v1

    .line 592
    check-cast v1, Ljava/lang/String;

    .line 593
    .line 594
    if-eqz v1, :cond_2c

    .line 595
    .line 596
    iget-object v0, v0, Ly5;->V:Lc9;

    .line 597
    .line 598
    if-eqz v0, :cond_2b

    .line 599
    .line 600
    iget-object v0, v0, Lc9;->c:Lg00;

    .line 601
    .line 602
    if-eqz v0, :cond_31

    .line 603
    .line 604
    invoke-virtual {v0, v2, v1, v12}, Lg00;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 605
    .line 606
    .line 607
    goto :goto_13

    .line 608
    :cond_2b
    const-string v0, "globalEvents"

    .line 609
    .line 610
    invoke-static {v0}, Lyh0;->c(Ljava/lang/String;)V

    .line 611
    .line 612
    .line 613
    throw v12

    .line 614
    :cond_2c
    invoke-static {v8}, Lb5;->g(Ljava/lang/String;)V

    .line 615
    .line 616
    .line 617
    goto :goto_15

    .line 618
    :cond_2d
    invoke-static {v3}, Lb5;->g(Ljava/lang/String;)V

    .line 619
    .line 620
    .line 621
    goto :goto_15

    .line 622
    :sswitch_2
    const-string v0, "init"

    .line 623
    .line 624
    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 625
    .line 626
    .line 627
    move-result v0

    .line 628
    if-nez v0, :cond_2e

    .line 629
    .line 630
    goto :goto_12

    .line 631
    :cond_2e
    invoke-virtual {v10}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 632
    .line 633
    .line 634
    move-result-object v0

    .line 635
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 636
    .line 637
    .line 638
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 639
    .line 640
    .line 641
    move-result-object v0

    .line 642
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 643
    .line 644
    .line 645
    move-result v1

    .line 646
    if-eqz v1, :cond_2f

    .line 647
    .line 648
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 649
    .line 650
    .line 651
    move-result-object v1

    .line 652
    check-cast v1, Lgo1;

    .line 653
    .line 654
    invoke-virtual {v1}, Lgo1;->e()V

    .line 655
    .line 656
    .line 657
    iget-object v1, v1, Lgo1;->b:Lc9;

    .line 658
    .line 659
    invoke-virtual {v1}, Lc9;->b()V

    .line 660
    .line 661
    .line 662
    goto :goto_11

    .line 663
    :cond_2f
    invoke-virtual {v10}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 664
    .line 665
    .line 666
    goto :goto_13

    .line 667
    :sswitch_3
    invoke-virtual {v13, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 668
    .line 669
    .line 670
    move-result v2

    .line 671
    if-nez v2, :cond_30

    .line 672
    .line 673
    :goto_12
    invoke-virtual {v9}, Lg60;->b()V

    .line 674
    .line 675
    .line 676
    goto :goto_14

    .line 677
    :cond_30
    invoke-virtual {v1, v7}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 678
    .line 679
    .line 680
    move-result-object v1

    .line 681
    check-cast v1, Ljava/lang/String;

    .line 682
    .line 683
    if-eqz v1, :cond_32

    .line 684
    .line 685
    invoke-virtual {v0, v1}, Ly5;->b(Ljava/lang/String;)V

    .line 686
    .line 687
    .line 688
    :cond_31
    :goto_13
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 689
    .line 690
    .line 691
    move-result-object v0

    .line 692
    invoke-virtual {v9, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 693
    .line 694
    .line 695
    :goto_14
    sget-object v12, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 696
    .line 697
    goto :goto_15

    .line 698
    :cond_32
    invoke-static {v8}, Lb5;->g(Ljava/lang/String;)V

    .line 699
    .line 700
    .line 701
    :goto_15
    return-object v12

    .line 702
    :pswitch_1
    move-object/from16 v1, p1

    .line 703
    .line 704
    check-cast v1, Lmq0;

    .line 705
    .line 706
    move-object/from16 v9, p2

    .line 707
    .line 708
    check-cast v9, Lg60;

    .line 709
    .line 710
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 711
    .line 712
    .line 713
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 714
    .line 715
    .line 716
    iget-object v0, v0, Lab;->receiver:Ljava/lang/Object;

    .line 717
    .line 718
    check-cast v0, Ly5;

    .line 719
    .line 720
    const-string v13, "AndroidAudioError"

    .line 721
    .line 722
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 723
    .line 724
    .line 725
    move-result-object v14

    .line 726
    iget-object v15, v0, Ly5;->Z:Ljava/util/concurrent/ConcurrentHashMap;

    .line 727
    .line 728
    const/16 v17, 0x0

    .line 729
    .line 730
    const-string v10, "playerId"

    .line 731
    .line 732
    invoke-virtual {v1, v10}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 733
    .line 734
    .line 735
    move-result-object v10

    .line 736
    move-object/from16 v18, v12

    .line 737
    .line 738
    iget-object v12, v1, Lmq0;->a:Ljava/lang/String;

    .line 739
    .line 740
    check-cast v10, Ljava/lang/String;

    .line 741
    .line 742
    if-nez v10, :cond_33

    .line 743
    .line 744
    goto/16 :goto_20

    .line 745
    .line 746
    :cond_33
    const-string v11, "create"

    .line 747
    .line 748
    invoke-virtual {v12, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 749
    .line 750
    .line 751
    move-result v11

    .line 752
    if-eqz v11, :cond_36

    .line 753
    .line 754
    new-instance v1, Lc9;

    .line 755
    .line 756
    new-instance v2, Lo4;

    .line 757
    .line 758
    iget-object v3, v0, Ly5;->X:Lu9;

    .line 759
    .line 760
    if-eqz v3, :cond_35

    .line 761
    .line 762
    const-string v4, "xyz.luan/audioplayers/events/"

    .line 763
    .line 764
    invoke-virtual {v4, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 765
    .line 766
    .line 767
    move-result-object v4

    .line 768
    invoke-direct {v2, v3, v4}, Lo4;-><init>(Lu9;Ljava/lang/String;)V

    .line 769
    .line 770
    .line 771
    invoke-direct {v1, v2}, Lc9;-><init>(Lo4;)V

    .line 772
    .line 773
    .line 774
    new-instance v2, Lgo1;

    .line 775
    .line 776
    iget-object v3, v0, Ly5;->a0:Lr5;

    .line 777
    .line 778
    invoke-static {v3}, Lr5;->b(Lr5;)Lr5;

    .line 779
    .line 780
    .line 781
    move-result-object v3

    .line 782
    iget-object v4, v0, Ly5;->Y:Ldk0;

    .line 783
    .line 784
    if-eqz v4, :cond_34

    .line 785
    .line 786
    invoke-direct {v2, v0, v1, v3, v4}, Lgo1;-><init>(Ly5;Lc9;Lr5;Ldk0;)V

    .line 787
    .line 788
    .line 789
    invoke-virtual {v15, v10, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 790
    .line 791
    .line 792
    invoke-virtual {v9, v14}, Lg60;->d(Ljava/lang/Object;)V

    .line 793
    .line 794
    .line 795
    goto/16 :goto_20

    .line 796
    .line 797
    :cond_34
    const-string v0, "soundPoolManager"

    .line 798
    .line 799
    invoke-static {v0}, Lyh0;->c(Ljava/lang/String;)V

    .line 800
    .line 801
    .line 802
    throw v18

    .line 803
    :cond_35
    const-string v0, "binaryMessenger"

    .line 804
    .line 805
    invoke-static {v0}, Lyh0;->c(Ljava/lang/String;)V

    .line 806
    .line 807
    .line 808
    throw v18

    .line 809
    :cond_36
    invoke-virtual {v15, v10}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 810
    .line 811
    .line 812
    move-result-object v0

    .line 813
    check-cast v0, Lgo1;

    .line 814
    .line 815
    if-eqz v0, :cond_62

    .line 816
    .line 817
    :try_start_0
    iget-object v11, v0, Lgo1;->b:Lc9;

    .line 818
    .line 819
    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    .line 820
    .line 821
    .line 822
    move-result v19

    .line 823
    const/16 v20, 0x2e

    .line 824
    .line 825
    sparse-switch v19, :sswitch_data_1

    .line 826
    .line 827
    .line 828
    goto/16 :goto_1d

    .line 829
    .line 830
    :sswitch_4
    const-string v2, "setReleaseMode"

    .line 831
    .line 832
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 833
    .line 834
    .line 835
    move-result v2

    .line 836
    if-nez v2, :cond_37

    .line 837
    .line 838
    goto/16 :goto_1d

    .line 839
    .line 840
    :cond_37
    const-string v2, "releaseMode"

    .line 841
    .line 842
    invoke-virtual {v1, v2}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 843
    .line 844
    .line 845
    move-result-object v1

    .line 846
    check-cast v1, Ljava/lang/String;

    .line 847
    .line 848
    if-nez v1, :cond_38

    .line 849
    .line 850
    move-object/from16 v12, v18

    .line 851
    .line 852
    goto :goto_16

    .line 853
    :cond_38
    const/4 v2, 0x1

    .line 854
    new-array v3, v2, [C

    .line 855
    .line 856
    aput-char v20, v3, v17

    .line 857
    .line 858
    invoke-static {v1, v3}, Lgd1;->m(Ljava/lang/String;[C)Ljava/util/List;

    .line 859
    .line 860
    .line 861
    move-result-object v1

    .line 862
    invoke-static {v1}, Lfm;->r(Ljava/util/List;)Ljava/lang/Object;

    .line 863
    .line 864
    .line 865
    move-result-object v1

    .line 866
    check-cast v1, Ljava/lang/String;

    .line 867
    .line 868
    invoke-static {v1}, Lov1;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 869
    .line 870
    .line 871
    move-result-object v1

    .line 872
    invoke-static {v1}, Lu01;->valueOf(Ljava/lang/String;)Lu01;

    .line 873
    .line 874
    .line 875
    move-result-object v12

    .line 876
    :goto_16
    if-eqz v12, :cond_3a

    .line 877
    .line 878
    iget-object v1, v0, Lgo1;->j:Lu01;

    .line 879
    .line 880
    if-eq v1, v12, :cond_5e

    .line 881
    .line 882
    iput-object v12, v0, Lgo1;->j:Lu01;

    .line 883
    .line 884
    iget-boolean v1, v0, Lgo1;->l:Z

    .line 885
    .line 886
    if-nez v1, :cond_5e

    .line 887
    .line 888
    iget-object v0, v0, Lgo1;->e:Lnw0;

    .line 889
    .line 890
    if-eqz v0, :cond_5e

    .line 891
    .line 892
    sget-object v1, Lu01;->LOOP:Lu01;

    .line 893
    .line 894
    if-ne v12, v1, :cond_39

    .line 895
    .line 896
    const/4 v10, 0x1

    .line 897
    goto :goto_17

    .line 898
    :cond_39
    move/from16 v10, v17

    .line 899
    .line 900
    :goto_17
    invoke-interface {v0, v10}, Lnw0;->b(Z)V

    .line 901
    .line 902
    .line 903
    goto/16 :goto_1c

    .line 904
    .line 905
    :cond_3a
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 906
    .line 907
    const-string v1, "releaseMode is required"

    .line 908
    .line 909
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 910
    .line 911
    .line 912
    throw v0

    .line 913
    :catch_0
    move-exception v0

    .line 914
    goto/16 :goto_1f

    .line 915
    .line 916
    :sswitch_5
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 917
    .line 918
    .line 919
    move-result v2

    .line 920
    if-nez v2, :cond_3b

    .line 921
    .line 922
    goto/16 :goto_1d

    .line 923
    .line 924
    :cond_3b
    invoke-static {v1}, Lov1;->a(Lmq0;)Lr5;

    .line 925
    .line 926
    .line 927
    move-result-object v1

    .line 928
    invoke-virtual {v0, v1}, Lgo1;->l(Lr5;)V

    .line 929
    .line 930
    .line 931
    goto/16 :goto_1c

    .line 932
    .line 933
    :sswitch_6
    const-string v2, "setSourceBytes"

    .line 934
    .line 935
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 936
    .line 937
    .line 938
    move-result v2

    .line 939
    if-nez v2, :cond_3c

    .line 940
    .line 941
    goto/16 :goto_1d

    .line 942
    .line 943
    :cond_3c
    const-string v2, "bytes"

    .line 944
    .line 945
    invoke-virtual {v1, v2}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 946
    .line 947
    .line 948
    move-result-object v1

    .line 949
    check-cast v1, [B

    .line 950
    .line 951
    if-eqz v1, :cond_3d

    .line 952
    .line 953
    new-instance v2, Lqa;

    .line 954
    .line 955
    invoke-direct {v2, v1}, Lqa;-><init>([B)V

    .line 956
    .line 957
    .line 958
    invoke-virtual {v0, v2}, Lgo1;->i(Lta1;)V

    .line 959
    .line 960
    .line 961
    goto/16 :goto_1c

    .line 962
    .line 963
    :cond_3d
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 964
    .line 965
    const-string v1, "bytes are required"

    .line 966
    .line 967
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 968
    .line 969
    .line 970
    throw v0

    .line 971
    :sswitch_7
    const-string v1, "dispose"

    .line 972
    .line 973
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 974
    .line 975
    .line 976
    move-result v1

    .line 977
    if-nez v1, :cond_3e

    .line 978
    .line 979
    goto/16 :goto_1d

    .line 980
    .line 981
    :cond_3e
    invoke-virtual {v0}, Lgo1;->e()V

    .line 982
    .line 983
    .line 984
    invoke-virtual {v11}, Lc9;->b()V

    .line 985
    .line 986
    .line 987
    invoke-virtual {v15, v10}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 988
    .line 989
    .line 990
    goto/16 :goto_1c

    .line 991
    .line 992
    :sswitch_8
    const-string v1, "release"

    .line 993
    .line 994
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 995
    .line 996
    .line 997
    move-result v1

    .line 998
    if-nez v1, :cond_3f

    .line 999
    .line 1000
    goto/16 :goto_1d

    .line 1001
    .line 1002
    :cond_3f
    invoke-virtual {v0}, Lgo1;->e()V

    .line 1003
    .line 1004
    .line 1005
    goto/16 :goto_1c

    .line 1006
    .line 1007
    :sswitch_9
    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1008
    .line 1009
    .line 1010
    move-result v2

    .line 1011
    if-nez v2, :cond_40

    .line 1012
    .line 1013
    goto/16 :goto_1d

    .line 1014
    .line 1015
    :cond_40
    invoke-virtual {v1, v4}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1016
    .line 1017
    .line 1018
    move-result-object v2

    .line 1019
    check-cast v2, Ljava/lang/String;

    .line 1020
    .line 1021
    if-eqz v2, :cond_42

    .line 1022
    .line 1023
    invoke-virtual {v1, v7}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1024
    .line 1025
    .line 1026
    move-result-object v1

    .line 1027
    check-cast v1, Ljava/lang/String;

    .line 1028
    .line 1029
    if-eqz v1, :cond_41

    .line 1030
    .line 1031
    iget-object v0, v0, Lgo1;->a:Ly5;

    .line 1032
    .line 1033
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1034
    .line 1035
    .line 1036
    iget-object v0, v11, Lc9;->c:Lg00;

    .line 1037
    .line 1038
    if-eqz v0, :cond_5e

    .line 1039
    .line 1040
    move-object/from16 v3, v18

    .line 1041
    .line 1042
    invoke-virtual {v0, v2, v1, v3}, Lg00;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1043
    .line 1044
    .line 1045
    goto/16 :goto_1c

    .line 1046
    .line 1047
    :cond_41
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1048
    .line 1049
    invoke-direct {v0, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1050
    .line 1051
    .line 1052
    throw v0

    .line 1053
    :cond_42
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1054
    .line 1055
    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1056
    .line 1057
    .line 1058
    throw v0

    .line 1059
    :sswitch_a
    const-string v2, "setVolume"

    .line 1060
    .line 1061
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1062
    .line 1063
    .line 1064
    move-result v2

    .line 1065
    if-nez v2, :cond_43

    .line 1066
    .line 1067
    goto/16 :goto_1d

    .line 1068
    .line 1069
    :cond_43
    const-string v2, "volume"

    .line 1070
    .line 1071
    invoke-virtual {v1, v2}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1072
    .line 1073
    .line 1074
    move-result-object v1

    .line 1075
    check-cast v1, Ljava/lang/Double;

    .line 1076
    .line 1077
    if-eqz v1, :cond_45

    .line 1078
    .line 1079
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    .line 1080
    .line 1081
    .line 1082
    move-result-wide v1

    .line 1083
    double-to-float v1, v1

    .line 1084
    iget v2, v0, Lgo1;->g:F

    .line 1085
    .line 1086
    cmpg-float v2, v2, v1

    .line 1087
    .line 1088
    if-nez v2, :cond_44

    .line 1089
    .line 1090
    goto/16 :goto_1c

    .line 1091
    .line 1092
    :cond_44
    iput v1, v0, Lgo1;->g:F

    .line 1093
    .line 1094
    iget-boolean v2, v0, Lgo1;->l:Z

    .line 1095
    .line 1096
    if-nez v2, :cond_5e

    .line 1097
    .line 1098
    iget-object v2, v0, Lgo1;->e:Lnw0;

    .line 1099
    .line 1100
    if-eqz v2, :cond_5e

    .line 1101
    .line 1102
    iget v0, v0, Lgo1;->h:F

    .line 1103
    .line 1104
    invoke-static {v2, v1, v0}, Lgo1;->j(Lnw0;FF)V

    .line 1105
    .line 1106
    .line 1107
    goto/16 :goto_1c

    .line 1108
    .line 1109
    :cond_45
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1110
    .line 1111
    const-string v1, "volume is required"

    .line 1112
    .line 1113
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1114
    .line 1115
    .line 1116
    throw v0

    .line 1117
    :sswitch_b
    const-string v1, "pause"

    .line 1118
    .line 1119
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1120
    .line 1121
    .line 1122
    move-result v1

    .line 1123
    if-nez v1, :cond_46

    .line 1124
    .line 1125
    goto/16 :goto_1d

    .line 1126
    .line 1127
    :cond_46
    invoke-virtual {v0}, Lgo1;->d()V

    .line 1128
    .line 1129
    .line 1130
    goto/16 :goto_1c

    .line 1131
    .line 1132
    :sswitch_c
    move-object/from16 v3, v18

    .line 1133
    .line 1134
    const-string v1, "getDuration"

    .line 1135
    .line 1136
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1137
    .line 1138
    .line 1139
    move-result v1

    .line 1140
    if-nez v1, :cond_47

    .line 1141
    .line 1142
    goto/16 :goto_1d

    .line 1143
    .line 1144
    :cond_47
    iget-boolean v1, v0, Lgo1;->m:Z

    .line 1145
    .line 1146
    if-eqz v1, :cond_48

    .line 1147
    .line 1148
    iget-object v0, v0, Lgo1;->e:Lnw0;

    .line 1149
    .line 1150
    if-eqz v0, :cond_48

    .line 1151
    .line 1152
    invoke-interface {v0}, Lnw0;->getDuration()Ljava/lang/Integer;

    .line 1153
    .line 1154
    .line 1155
    move-result-object v12

    .line 1156
    goto :goto_18

    .line 1157
    :cond_48
    move-object v12, v3

    .line 1158
    :goto_18
    invoke-virtual {v9, v12}, Lg60;->d(Ljava/lang/Object;)V

    .line 1159
    .line 1160
    .line 1161
    goto/16 :goto_20

    .line 1162
    .line 1163
    :sswitch_d
    const-string v1, "stop"

    .line 1164
    .line 1165
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1166
    .line 1167
    .line 1168
    move-result v1

    .line 1169
    if-nez v1, :cond_49

    .line 1170
    .line 1171
    goto/16 :goto_1d

    .line 1172
    .line 1173
    :cond_49
    invoke-virtual {v0}, Lgo1;->k()V

    .line 1174
    .line 1175
    .line 1176
    goto/16 :goto_1c

    .line 1177
    .line 1178
    :sswitch_e
    const-string v2, "seek"

    .line 1179
    .line 1180
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1181
    .line 1182
    .line 1183
    move-result v2

    .line 1184
    if-nez v2, :cond_4a

    .line 1185
    .line 1186
    goto/16 :goto_1d

    .line 1187
    .line 1188
    :cond_4a
    const-string v2, "position"

    .line 1189
    .line 1190
    invoke-virtual {v1, v2}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1191
    .line 1192
    .line 1193
    move-result-object v1

    .line 1194
    check-cast v1, Ljava/lang/Integer;

    .line 1195
    .line 1196
    if-eqz v1, :cond_4e

    .line 1197
    .line 1198
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 1199
    .line 1200
    .line 1201
    move-result v1

    .line 1202
    iget-boolean v2, v0, Lgo1;->m:Z

    .line 1203
    .line 1204
    if-eqz v2, :cond_4d

    .line 1205
    .line 1206
    iget-object v2, v0, Lgo1;->e:Lnw0;

    .line 1207
    .line 1208
    if-eqz v2, :cond_4b

    .line 1209
    .line 1210
    invoke-interface {v2}, Lnw0;->f()Z

    .line 1211
    .line 1212
    .line 1213
    move-result v2

    .line 1214
    const/4 v3, 0x1

    .line 1215
    if-ne v2, v3, :cond_4b

    .line 1216
    .line 1217
    goto :goto_19

    .line 1218
    :cond_4b
    iget-object v2, v0, Lgo1;->e:Lnw0;

    .line 1219
    .line 1220
    if-eqz v2, :cond_4c

    .line 1221
    .line 1222
    invoke-interface {v2, v1}, Lnw0;->seekTo(I)V

    .line 1223
    .line 1224
    .line 1225
    :cond_4c
    const/4 v1, -0x1

    .line 1226
    :cond_4d
    :goto_19
    iput v1, v0, Lgo1;->o:I

    .line 1227
    .line 1228
    goto/16 :goto_1c

    .line 1229
    .line 1230
    :cond_4e
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1231
    .line 1232
    const-string v1, "position is required"

    .line 1233
    .line 1234
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1235
    .line 1236
    .line 1237
    throw v0

    .line 1238
    :sswitch_f
    const-string v2, "setSourceUrl"

    .line 1239
    .line 1240
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1241
    .line 1242
    .line 1243
    move-result v2

    .line 1244
    if-nez v2, :cond_4f

    .line 1245
    .line 1246
    goto/16 :goto_1d

    .line 1247
    .line 1248
    :cond_4f
    const-string v2, "url"

    .line 1249
    .line 1250
    invoke-virtual {v1, v2}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1251
    .line 1252
    .line 1253
    move-result-object v2

    .line 1254
    check-cast v2, Ljava/lang/String;

    .line 1255
    .line 1256
    if-eqz v2, :cond_51

    .line 1257
    .line 1258
    const-string v3, "isLocal"

    .line 1259
    .line 1260
    invoke-virtual {v1, v3}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1261
    .line 1262
    .line 1263
    move-result-object v1

    .line 1264
    check-cast v1, Ljava/lang/Boolean;

    .line 1265
    .line 1266
    if-eqz v1, :cond_50

    .line 1267
    .line 1268
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 1269
    .line 1270
    .line 1271
    move-result v10
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1272
    goto :goto_1a

    .line 1273
    :cond_50
    move/from16 v10, v17

    .line 1274
    .line 1275
    :goto_1a
    :try_start_1
    new-instance v1, Lwi1;

    .line 1276
    .line 1277
    invoke-direct {v1, v2, v10}, Lwi1;-><init>(Ljava/lang/String;Z)V

    .line 1278
    .line 1279
    .line 1280
    invoke-virtual {v0, v1}, Lgo1;->i(Lta1;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 1281
    .line 1282
    .line 1283
    goto/16 :goto_1c

    .line 1284
    .line 1285
    :catch_1
    move-exception v0

    .line 1286
    :try_start_2
    const-string v1, "Failed to set source. For troubleshooting, see: https://github.com/bluefireteam/audioplayers/blob/main/troubleshooting.md"

    .line 1287
    .line 1288
    invoke-virtual {v9, v13, v1, v0}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1289
    .line 1290
    .line 1291
    goto/16 :goto_20

    .line 1292
    .line 1293
    :cond_51
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1294
    .line 1295
    const-string v1, "url is required"

    .line 1296
    .line 1297
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1298
    .line 1299
    .line 1300
    throw v0

    .line 1301
    :sswitch_10
    const-string v2, "setPlaybackRate"

    .line 1302
    .line 1303
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1304
    .line 1305
    .line 1306
    move-result v2

    .line 1307
    if-nez v2, :cond_52

    .line 1308
    .line 1309
    goto/16 :goto_1d

    .line 1310
    .line 1311
    :cond_52
    const-string v2, "playbackRate"

    .line 1312
    .line 1313
    invoke-virtual {v1, v2}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1314
    .line 1315
    .line 1316
    move-result-object v1

    .line 1317
    check-cast v1, Ljava/lang/Double;

    .line 1318
    .line 1319
    if-eqz v1, :cond_54

    .line 1320
    .line 1321
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    .line 1322
    .line 1323
    .line 1324
    move-result-wide v1

    .line 1325
    double-to-float v1, v1

    .line 1326
    iget v2, v0, Lgo1;->i:F

    .line 1327
    .line 1328
    cmpg-float v2, v2, v1

    .line 1329
    .line 1330
    if-nez v2, :cond_53

    .line 1331
    .line 1332
    goto/16 :goto_1c

    .line 1333
    .line 1334
    :cond_53
    iput v1, v0, Lgo1;->i:F

    .line 1335
    .line 1336
    iget-boolean v2, v0, Lgo1;->n:Z

    .line 1337
    .line 1338
    if-eqz v2, :cond_5e

    .line 1339
    .line 1340
    iget-object v0, v0, Lgo1;->e:Lnw0;

    .line 1341
    .line 1342
    if-eqz v0, :cond_5e

    .line 1343
    .line 1344
    invoke-interface {v0, v1}, Lnw0;->g(F)V

    .line 1345
    .line 1346
    .line 1347
    goto/16 :goto_1c

    .line 1348
    .line 1349
    :cond_54
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1350
    .line 1351
    const-string v1, "playbackRate is required"

    .line 1352
    .line 1353
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1354
    .line 1355
    .line 1356
    throw v0

    .line 1357
    :sswitch_11
    const-string v1, "resume"

    .line 1358
    .line 1359
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1360
    .line 1361
    .line 1362
    move-result v1

    .line 1363
    if-nez v1, :cond_55

    .line 1364
    .line 1365
    goto/16 :goto_1d

    .line 1366
    .line 1367
    :cond_55
    iget-boolean v1, v0, Lgo1;->n:Z

    .line 1368
    .line 1369
    if-nez v1, :cond_5e

    .line 1370
    .line 1371
    iget-boolean v1, v0, Lgo1;->l:Z

    .line 1372
    .line 1373
    if-nez v1, :cond_5e

    .line 1374
    .line 1375
    const/4 v2, 0x1

    .line 1376
    iput-boolean v2, v0, Lgo1;->n:Z

    .line 1377
    .line 1378
    iget-object v1, v0, Lgo1;->e:Lnw0;

    .line 1379
    .line 1380
    if-nez v1, :cond_56

    .line 1381
    .line 1382
    invoke-virtual {v0}, Lgo1;->b()Lnw0;

    .line 1383
    .line 1384
    .line 1385
    move-result-object v1

    .line 1386
    iput-object v1, v0, Lgo1;->e:Lnw0;

    .line 1387
    .line 1388
    iget-object v2, v0, Lgo1;->f:Lta1;

    .line 1389
    .line 1390
    if-eqz v2, :cond_5e

    .line 1391
    .line 1392
    invoke-interface {v1, v2}, Lnw0;->h(Lta1;)V

    .line 1393
    .line 1394
    .line 1395
    invoke-virtual {v0, v1}, Lgo1;->a(Lnw0;)V

    .line 1396
    .line 1397
    .line 1398
    goto/16 :goto_1c

    .line 1399
    .line 1400
    :cond_56
    iget-boolean v1, v0, Lgo1;->m:Z

    .line 1401
    .line 1402
    if-eqz v1, :cond_5e

    .line 1403
    .line 1404
    invoke-virtual {v0}, Lgo1;->f()V

    .line 1405
    .line 1406
    .line 1407
    goto/16 :goto_1c

    .line 1408
    .line 1409
    :sswitch_12
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1410
    .line 1411
    .line 1412
    move-result v2

    .line 1413
    if-nez v2, :cond_57

    .line 1414
    .line 1415
    goto/16 :goto_1d

    .line 1416
    .line 1417
    :cond_57
    invoke-virtual {v1, v7}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1418
    .line 1419
    .line 1420
    move-result-object v1

    .line 1421
    check-cast v1, Ljava/lang/String;

    .line 1422
    .line 1423
    if-eqz v1, :cond_58

    .line 1424
    .line 1425
    invoke-virtual {v0, v1}, Lgo1;->c(Ljava/lang/String;)V

    .line 1426
    .line 1427
    .line 1428
    goto/16 :goto_1c

    .line 1429
    .line 1430
    :cond_58
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1431
    .line 1432
    invoke-direct {v0, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1433
    .line 1434
    .line 1435
    throw v0

    .line 1436
    :sswitch_13
    const-string v2, "setBalance"

    .line 1437
    .line 1438
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1439
    .line 1440
    .line 1441
    move-result v2

    .line 1442
    if-nez v2, :cond_59

    .line 1443
    .line 1444
    goto/16 :goto_1d

    .line 1445
    .line 1446
    :cond_59
    const-string v2, "balance"

    .line 1447
    .line 1448
    invoke-virtual {v1, v2}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1449
    .line 1450
    .line 1451
    move-result-object v1

    .line 1452
    check-cast v1, Ljava/lang/Double;

    .line 1453
    .line 1454
    if-eqz v1, :cond_5b

    .line 1455
    .line 1456
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    .line 1457
    .line 1458
    .line 1459
    move-result-wide v1

    .line 1460
    double-to-float v1, v1

    .line 1461
    iget v2, v0, Lgo1;->h:F

    .line 1462
    .line 1463
    cmpg-float v2, v2, v1

    .line 1464
    .line 1465
    if-nez v2, :cond_5a

    .line 1466
    .line 1467
    goto :goto_1c

    .line 1468
    :cond_5a
    iput v1, v0, Lgo1;->h:F

    .line 1469
    .line 1470
    iget-boolean v2, v0, Lgo1;->l:Z

    .line 1471
    .line 1472
    if-nez v2, :cond_5e

    .line 1473
    .line 1474
    iget-object v2, v0, Lgo1;->e:Lnw0;

    .line 1475
    .line 1476
    if-eqz v2, :cond_5e

    .line 1477
    .line 1478
    iget v0, v0, Lgo1;->g:F

    .line 1479
    .line 1480
    invoke-static {v2, v0, v1}, Lgo1;->j(Lnw0;FF)V

    .line 1481
    .line 1482
    .line 1483
    goto :goto_1c

    .line 1484
    :cond_5b
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1485
    .line 1486
    const-string v1, "balance is required"

    .line 1487
    .line 1488
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1489
    .line 1490
    .line 1491
    throw v0

    .line 1492
    :sswitch_14
    move-object/from16 v3, v18

    .line 1493
    .line 1494
    const-string v2, "setPlayerMode"

    .line 1495
    .line 1496
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1497
    .line 1498
    .line 1499
    move-result v2

    .line 1500
    if-nez v2, :cond_5c

    .line 1501
    .line 1502
    goto :goto_1d

    .line 1503
    :cond_5c
    const-string v2, "playerMode"

    .line 1504
    .line 1505
    invoke-virtual {v1, v2}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1506
    .line 1507
    .line 1508
    move-result-object v1

    .line 1509
    check-cast v1, Ljava/lang/String;

    .line 1510
    .line 1511
    if-nez v1, :cond_5d

    .line 1512
    .line 1513
    move-object v12, v3

    .line 1514
    goto :goto_1b

    .line 1515
    :cond_5d
    const/4 v2, 0x1

    .line 1516
    new-array v2, v2, [C

    .line 1517
    .line 1518
    aput-char v20, v2, v17

    .line 1519
    .line 1520
    invoke-static {v1, v2}, Lgd1;->m(Ljava/lang/String;[C)Ljava/util/List;

    .line 1521
    .line 1522
    .line 1523
    move-result-object v1

    .line 1524
    invoke-static {v1}, Lfm;->r(Ljava/util/List;)Ljava/lang/Object;

    .line 1525
    .line 1526
    .line 1527
    move-result-object v1

    .line 1528
    check-cast v1, Ljava/lang/String;

    .line 1529
    .line 1530
    invoke-static {v1}, Lov1;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 1531
    .line 1532
    .line 1533
    move-result-object v1

    .line 1534
    invoke-static {v1}, Lmw0;->valueOf(Ljava/lang/String;)Lmw0;

    .line 1535
    .line 1536
    .line 1537
    move-result-object v12

    .line 1538
    :goto_1b
    if-eqz v12, :cond_5f

    .line 1539
    .line 1540
    invoke-virtual {v0, v12}, Lgo1;->g(Lmw0;)V

    .line 1541
    .line 1542
    .line 1543
    :cond_5e
    :goto_1c
    invoke-virtual {v9, v14}, Lg60;->d(Ljava/lang/Object;)V

    .line 1544
    .line 1545
    .line 1546
    goto :goto_20

    .line 1547
    :cond_5f
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1548
    .line 1549
    const-string v1, "playerMode is required"

    .line 1550
    .line 1551
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1552
    .line 1553
    .line 1554
    throw v0

    .line 1555
    :sswitch_15
    move-object/from16 v3, v18

    .line 1556
    .line 1557
    const-string v1, "getCurrentPosition"

    .line 1558
    .line 1559
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1560
    .line 1561
    .line 1562
    move-result v1

    .line 1563
    if-nez v1, :cond_60

    .line 1564
    .line 1565
    :goto_1d
    invoke-virtual {v9}, Lg60;->b()V

    .line 1566
    .line 1567
    .line 1568
    goto :goto_20

    .line 1569
    :cond_60
    iget-boolean v1, v0, Lgo1;->m:Z

    .line 1570
    .line 1571
    if-eqz v1, :cond_61

    .line 1572
    .line 1573
    iget-object v0, v0, Lgo1;->e:Lnw0;

    .line 1574
    .line 1575
    if-eqz v0, :cond_61

    .line 1576
    .line 1577
    invoke-interface {v0}, Lnw0;->getCurrentPosition()Ljava/lang/Integer;

    .line 1578
    .line 1579
    .line 1580
    move-result-object v12

    .line 1581
    goto :goto_1e

    .line 1582
    :cond_61
    move-object v12, v3

    .line 1583
    :goto_1e
    invoke-virtual {v9, v12}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 1584
    .line 1585
    .line 1586
    goto :goto_20

    .line 1587
    :goto_1f
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 1588
    .line 1589
    .line 1590
    move-result-object v1

    .line 1591
    invoke-virtual {v9, v13, v1, v0}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1592
    .line 1593
    .line 1594
    :goto_20
    sget-object v12, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1595
    .line 1596
    goto :goto_21

    .line 1597
    :cond_62
    move-object/from16 v3, v18

    .line 1598
    .line 1599
    const-string v0, "Player has not yet been created or has already been disposed."

    .line 1600
    .line 1601
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 1602
    .line 1603
    .line 1604
    move-object v12, v3

    .line 1605
    :goto_21
    return-object v12

    .line 1606
    nop

    .line 1607
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch

    .line 1608
    .line 1609
    .line 1610
    .line 1611
    .line 1612
    .line 1613
    .line 1614
    .line 1615
    :sswitch_data_0
    .sparse-switch
        -0x612cd98f -> :sswitch_3
        0x316510 -> :sswitch_2
        0x36423df5 -> :sswitch_1
        0x7164e27b -> :sswitch_0
    .end sparse-switch

    .line 1616
    .line 1617
    .line 1618
    .line 1619
    .line 1620
    .line 1621
    .line 1622
    .line 1623
    .line 1624
    .line 1625
    .line 1626
    .line 1627
    .line 1628
    .line 1629
    .line 1630
    .line 1631
    .line 1632
    .line 1633
    :sswitch_data_1
    .sparse-switch
        -0x68b9fc74 -> :sswitch_15
        -0x66b209da -> :sswitch_14
        -0x62f907e6 -> :sswitch_13
        -0x612cd98f -> :sswitch_12
        -0x37b237d3 -> :sswitch_11
        -0x17fa60e3 -> :sswitch_10
        -0x97aa2ee -> :sswitch_f
        0x35ce78 -> :sswitch_e
        0x360802 -> :sswitch_d
        0x51e8b0a -> :sswitch_c
        0x65825f6 -> :sswitch_b
        0x27f73e1c -> :sswitch_a
        0x36423df5 -> :sswitch_9
        0x41012807 -> :sswitch_8
        0x63a5261f -> :sswitch_7
        0x6999fb4e -> :sswitch_6
        0x7164e27b -> :sswitch_5
        0x7cf03488 -> :sswitch_4
    .end sparse-switch
.end method
