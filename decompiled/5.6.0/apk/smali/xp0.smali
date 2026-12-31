.class public final Lxp0;
.super Lkb1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final e:Lxp0;


# instance fields
.field public final synthetic d:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lxp0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lxp0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lxp0;->e:Lxp0;

    .line 8
    .line 9
    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lxp0;->d:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final f(BLjava/nio/ByteBuffer;)Ljava/lang/Object;
    .locals 27

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    iget v3, v0, Lxp0;->d:I

    .line 8
    .line 9
    const/16 v8, -0x79

    .line 10
    .line 11
    const/16 v9, -0x7a

    .line 12
    .line 13
    const/16 v10, -0x7b

    .line 14
    .line 15
    const/4 v11, 0x3

    .line 16
    const/4 v12, 0x4

    .line 17
    const/16 v13, -0x7c

    .line 18
    .line 19
    const/16 v14, -0x7d

    .line 20
    .line 21
    const/16 v15, -0x7e

    .line 22
    .line 23
    const/16 v4, -0x7f

    .line 24
    .line 25
    const/16 v17, 0x0

    .line 26
    .line 27
    const/4 v5, 0x0

    .line 28
    const/4 v6, 0x1

    .line 29
    const/4 v7, 0x2

    .line 30
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 31
    .line 32
    .line 33
    packed-switch v3, :pswitch_data_0

    .line 34
    .line 35
    .line 36
    if-ne v1, v4, :cond_1

    .line 37
    .line 38
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    check-cast v0, Ljava/lang/Long;

    .line 43
    .line 44
    if-eqz v0, :cond_16

    .line 45
    .line 46
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    .line 47
    .line 48
    .line 49
    move-result-wide v0

    .line 50
    sget-object v2, Lib0;->Companion:Lhb0;

    .line 51
    .line 52
    long-to-int v0, v0

    .line 53
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    invoke-static {}, Lib0;->values()[Lib0;

    .line 57
    .line 58
    .line 59
    move-result-object v1

    .line 60
    array-length v2, v1

    .line 61
    :goto_0
    if-ge v5, v2, :cond_16

    .line 62
    .line 63
    aget-object v3, v1, v5

    .line 64
    .line 65
    invoke-virtual {v3}, Lib0;->a()I

    .line 66
    .line 67
    .line 68
    move-result v4

    .line 69
    if-ne v4, v0, :cond_0

    .line 70
    .line 71
    :goto_1
    move-object/from16 v17, v3

    .line 72
    .line 73
    goto/16 :goto_d

    .line 74
    .line 75
    :cond_0
    add-int/lit8 v5, v5, 0x1

    .line 76
    .line 77
    goto :goto_0

    .line 78
    :cond_1
    if-ne v1, v15, :cond_3

    .line 79
    .line 80
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    check-cast v0, Ljava/lang/Long;

    .line 85
    .line 86
    if-eqz v0, :cond_16

    .line 87
    .line 88
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    .line 89
    .line 90
    .line 91
    move-result-wide v0

    .line 92
    sget-object v2, Lm6;->Companion:Ll6;

    .line 93
    .line 94
    long-to-int v0, v0

    .line 95
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 96
    .line 97
    .line 98
    invoke-static {}, Lm6;->values()[Lm6;

    .line 99
    .line 100
    .line 101
    move-result-object v1

    .line 102
    array-length v2, v1

    .line 103
    :goto_2
    if-ge v5, v2, :cond_16

    .line 104
    .line 105
    aget-object v3, v1, v5

    .line 106
    .line 107
    invoke-virtual {v3}, Lm6;->a()I

    .line 108
    .line 109
    .line 110
    move-result v4

    .line 111
    if-ne v4, v0, :cond_2

    .line 112
    .line 113
    goto :goto_1

    .line 114
    :cond_2
    add-int/lit8 v5, v5, 0x1

    .line 115
    .line 116
    goto :goto_2

    .line 117
    :cond_3
    if-ne v1, v14, :cond_5

    .line 118
    .line 119
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    instance-of v1, v0, Ljava/util/List;

    .line 124
    .line 125
    if-eqz v1, :cond_4

    .line 126
    .line 127
    check-cast v0, Ljava/util/List;

    .line 128
    .line 129
    goto :goto_3

    .line 130
    :cond_4
    move-object/from16 v0, v17

    .line 131
    .line 132
    :goto_3
    if-eqz v0, :cond_16

    .line 133
    .line 134
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    move-result-object v1

    .line 138
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 139
    .line 140
    .line 141
    check-cast v1, Ljava/util/List;

    .line 142
    .line 143
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 144
    .line 145
    .line 146
    move-result-object v2

    .line 147
    check-cast v2, Ljava/lang/String;

    .line 148
    .line 149
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 150
    .line 151
    .line 152
    move-result-object v3

    .line 153
    check-cast v3, Ljava/lang/String;

    .line 154
    .line 155
    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 156
    .line 157
    .line 158
    move-result-object v0

    .line 159
    check-cast v0, Ljava/lang/String;

    .line 160
    .line 161
    new-instance v4, Llv0;

    .line 162
    .line 163
    invoke-direct {v4, v1, v2, v3, v0}, Llv0;-><init>(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    .line 165
    .line 166
    move-object/from16 v17, v4

    .line 167
    .line 168
    goto/16 :goto_d

    .line 169
    .line 170
    :cond_5
    if-ne v1, v13, :cond_7

    .line 171
    .line 172
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    move-result-object v0

    .line 176
    instance-of v1, v0, Ljava/util/List;

    .line 177
    .line 178
    if-eqz v1, :cond_6

    .line 179
    .line 180
    check-cast v0, Ljava/util/List;

    .line 181
    .line 182
    goto :goto_4

    .line 183
    :cond_6
    move-object/from16 v0, v17

    .line 184
    .line 185
    :goto_4
    if-eqz v0, :cond_16

    .line 186
    .line 187
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object v1

    .line 191
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 192
    .line 193
    .line 194
    check-cast v1, Ljava/lang/Boolean;

    .line 195
    .line 196
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 197
    .line 198
    .line 199
    move-result v14

    .line 200
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 201
    .line 202
    .line 203
    move-result-object v1

    .line 204
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 205
    .line 206
    .line 207
    move-object v15, v1

    .line 208
    check-cast v15, Lmb0;

    .line 209
    .line 210
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 211
    .line 212
    .line 213
    move-result-object v1

    .line 214
    move-object/from16 v16, v1

    .line 215
    .line 216
    check-cast v16, Ljava/lang/String;

    .line 217
    .line 218
    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 219
    .line 220
    .line 221
    move-result-object v1

    .line 222
    move-object/from16 v17, v1

    .line 223
    .line 224
    check-cast v17, Ljava/lang/String;

    .line 225
    .line 226
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 227
    .line 228
    .line 229
    move-result-object v0

    .line 230
    move-object/from16 v18, v0

    .line 231
    .line 232
    check-cast v18, Ljava/lang/String;

    .line 233
    .line 234
    new-instance v13, Lnb0;

    .line 235
    .line 236
    invoke-direct/range {v13 .. v18}, Lnb0;-><init>(ZLmb0;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    .line 238
    .line 239
    move-object/from16 v17, v13

    .line 240
    .line 241
    goto/16 :goto_d

    .line 242
    .line 243
    :cond_7
    if-ne v1, v10, :cond_9

    .line 244
    .line 245
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 246
    .line 247
    .line 248
    move-result-object v0

    .line 249
    instance-of v1, v0, Ljava/util/List;

    .line 250
    .line 251
    if-eqz v1, :cond_8

    .line 252
    .line 253
    check-cast v0, Ljava/util/List;

    .line 254
    .line 255
    goto :goto_5

    .line 256
    :cond_8
    move-object/from16 v0, v17

    .line 257
    .line 258
    :goto_5
    if-eqz v0, :cond_16

    .line 259
    .line 260
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 261
    .line 262
    .line 263
    move-result-object v1

    .line 264
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 265
    .line 266
    .line 267
    check-cast v1, Ljava/lang/Boolean;

    .line 268
    .line 269
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 270
    .line 271
    .line 272
    move-result v1

    .line 273
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 274
    .line 275
    .line 276
    move-result-object v0

    .line 277
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 278
    .line 279
    .line 280
    check-cast v0, Ljava/lang/Boolean;

    .line 281
    .line 282
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 283
    .line 284
    .line 285
    move-result v0

    .line 286
    new-instance v2, Lmb0;

    .line 287
    .line 288
    invoke-direct {v2, v1, v0}, Lmb0;-><init>(ZZ)V

    .line 289
    .line 290
    .line 291
    :goto_6
    move-object/from16 v17, v2

    .line 292
    .line 293
    goto/16 :goto_d

    .line 294
    .line 295
    :cond_9
    if-ne v1, v9, :cond_b

    .line 296
    .line 297
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 298
    .line 299
    .line 300
    move-result-object v0

    .line 301
    instance-of v1, v0, Ljava/util/List;

    .line 302
    .line 303
    if-eqz v1, :cond_a

    .line 304
    .line 305
    check-cast v0, Ljava/util/List;

    .line 306
    .line 307
    goto :goto_7

    .line 308
    :cond_a
    move-object/from16 v0, v17

    .line 309
    .line 310
    :goto_7
    if-eqz v0, :cond_16

    .line 311
    .line 312
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 313
    .line 314
    .line 315
    move-result-object v1

    .line 316
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 317
    .line 318
    .line 319
    check-cast v1, Ljava/lang/String;

    .line 320
    .line 321
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 322
    .line 323
    .line 324
    move-result-object v0

    .line 325
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 326
    .line 327
    .line 328
    check-cast v0, Ljava/util/List;

    .line 329
    .line 330
    new-instance v2, Law0;

    .line 331
    .line 332
    invoke-direct {v2, v1, v0}, Law0;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 333
    .line 334
    .line 335
    goto :goto_6

    .line 336
    :cond_b
    if-ne v1, v8, :cond_d

    .line 337
    .line 338
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 339
    .line 340
    .line 341
    move-result-object v0

    .line 342
    instance-of v1, v0, Ljava/util/List;

    .line 343
    .line 344
    if-eqz v1, :cond_c

    .line 345
    .line 346
    check-cast v0, Ljava/util/List;

    .line 347
    .line 348
    goto :goto_8

    .line 349
    :cond_c
    move-object/from16 v0, v17

    .line 350
    .line 351
    :goto_8
    if-eqz v0, :cond_16

    .line 352
    .line 353
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 354
    .line 355
    .line 356
    move-result-object v1

    .line 357
    move-object/from16 v20, v1

    .line 358
    .line 359
    check-cast v20, Ljava/lang/String;

    .line 360
    .line 361
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 362
    .line 363
    .line 364
    move-result-object v1

    .line 365
    move-object/from16 v21, v1

    .line 366
    .line 367
    check-cast v21, Ljava/lang/String;

    .line 368
    .line 369
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 370
    .line 371
    .line 372
    move-result-object v1

    .line 373
    move-object/from16 v22, v1

    .line 374
    .line 375
    check-cast v22, Ljava/lang/String;

    .line 376
    .line 377
    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 378
    .line 379
    .line 380
    move-result-object v1

    .line 381
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 382
    .line 383
    .line 384
    move-object/from16 v23, v1

    .line 385
    .line 386
    check-cast v23, Ljava/lang/String;

    .line 387
    .line 388
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 389
    .line 390
    .line 391
    move-result-object v1

    .line 392
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 393
    .line 394
    .line 395
    move-object/from16 v24, v1

    .line 396
    .line 397
    check-cast v24, Ljava/lang/String;

    .line 398
    .line 399
    const/4 v1, 0x5

    .line 400
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 401
    .line 402
    .line 403
    move-result-object v1

    .line 404
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 405
    .line 406
    .line 407
    move-object/from16 v25, v1

    .line 408
    .line 409
    check-cast v25, Ljava/lang/String;

    .line 410
    .line 411
    const/4 v1, 0x6

    .line 412
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 413
    .line 414
    .line 415
    move-result-object v0

    .line 416
    move-object/from16 v26, v0

    .line 417
    .line 418
    check-cast v26, Ljava/lang/String;

    .line 419
    .line 420
    new-instance v19, Luv0;

    .line 421
    .line 422
    invoke-direct/range {v19 .. v26}, Luv0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 423
    .line 424
    .line 425
    move-object/from16 v17, v19

    .line 426
    .line 427
    goto/16 :goto_d

    .line 428
    .line 429
    :cond_d
    const/16 v3, -0x78

    .line 430
    .line 431
    if-ne v1, v3, :cond_f

    .line 432
    .line 433
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 434
    .line 435
    .line 436
    move-result-object v0

    .line 437
    instance-of v1, v0, Ljava/util/List;

    .line 438
    .line 439
    if-eqz v1, :cond_e

    .line 440
    .line 441
    check-cast v0, Ljava/util/List;

    .line 442
    .line 443
    goto :goto_9

    .line 444
    :cond_e
    move-object/from16 v0, v17

    .line 445
    .line 446
    :goto_9
    if-eqz v0, :cond_16

    .line 447
    .line 448
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 449
    .line 450
    .line 451
    move-result-object v1

    .line 452
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 453
    .line 454
    .line 455
    check-cast v1, Lib0;

    .line 456
    .line 457
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 458
    .line 459
    .line 460
    move-result-object v2

    .line 461
    check-cast v2, Ljava/lang/String;

    .line 462
    .line 463
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 464
    .line 465
    .line 466
    move-result-object v0

    .line 467
    check-cast v0, Ljava/lang/String;

    .line 468
    .line 469
    new-instance v3, Lgb0;

    .line 470
    .line 471
    invoke-direct {v3, v1, v2, v0}, Lgb0;-><init>(Lib0;Ljava/lang/String;Ljava/lang/String;)V

    .line 472
    .line 473
    .line 474
    goto/16 :goto_1

    .line 475
    .line 476
    :cond_f
    const/16 v3, -0x77

    .line 477
    .line 478
    if-ne v1, v3, :cond_11

    .line 479
    .line 480
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 481
    .line 482
    .line 483
    move-result-object v0

    .line 484
    instance-of v1, v0, Ljava/util/List;

    .line 485
    .line 486
    if-eqz v1, :cond_10

    .line 487
    .line 488
    check-cast v0, Ljava/util/List;

    .line 489
    .line 490
    goto :goto_a

    .line 491
    :cond_10
    move-object/from16 v0, v17

    .line 492
    .line 493
    :goto_a
    if-eqz v0, :cond_16

    .line 494
    .line 495
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 496
    .line 497
    .line 498
    move-result-object v0

    .line 499
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 500
    .line 501
    .line 502
    check-cast v0, Luv0;

    .line 503
    .line 504
    new-instance v1, Lrb0;

    .line 505
    .line 506
    invoke-direct {v1, v0}, Lrb0;-><init>(Luv0;)V

    .line 507
    .line 508
    .line 509
    move-object/from16 v17, v1

    .line 510
    .line 511
    goto :goto_d

    .line 512
    :cond_11
    const/16 v3, -0x76

    .line 513
    .line 514
    if-ne v1, v3, :cond_13

    .line 515
    .line 516
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 517
    .line 518
    .line 519
    move-result-object v0

    .line 520
    instance-of v1, v0, Ljava/util/List;

    .line 521
    .line 522
    if-eqz v1, :cond_12

    .line 523
    .line 524
    check-cast v0, Ljava/util/List;

    .line 525
    .line 526
    goto :goto_b

    .line 527
    :cond_12
    move-object/from16 v0, v17

    .line 528
    .line 529
    :goto_b
    if-eqz v0, :cond_16

    .line 530
    .line 531
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 532
    .line 533
    .line 534
    move-result-object v1

    .line 535
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 536
    .line 537
    .line 538
    check-cast v1, Lm6;

    .line 539
    .line 540
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 541
    .line 542
    .line 543
    move-result-object v2

    .line 544
    check-cast v2, Ljava/lang/String;

    .line 545
    .line 546
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 547
    .line 548
    .line 549
    move-result-object v0

    .line 550
    check-cast v0, Ljava/lang/String;

    .line 551
    .line 552
    new-instance v3, Lk6;

    .line 553
    .line 554
    invoke-direct {v3, v1, v2, v0}, Lk6;-><init>(Lm6;Ljava/lang/String;Ljava/lang/String;)V

    .line 555
    .line 556
    .line 557
    goto/16 :goto_1

    .line 558
    .line 559
    :cond_13
    const/16 v3, -0x75

    .line 560
    .line 561
    if-ne v1, v3, :cond_15

    .line 562
    .line 563
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 564
    .line 565
    .line 566
    move-result-object v0

    .line 567
    instance-of v1, v0, Ljava/util/List;

    .line 568
    .line 569
    if-eqz v1, :cond_14

    .line 570
    .line 571
    check-cast v0, Ljava/util/List;

    .line 572
    .line 573
    goto :goto_c

    .line 574
    :cond_14
    move-object/from16 v0, v17

    .line 575
    .line 576
    :goto_c
    if-eqz v0, :cond_16

    .line 577
    .line 578
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 579
    .line 580
    .line 581
    move-result-object v1

    .line 582
    check-cast v1, Ljava/lang/String;

    .line 583
    .line 584
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 585
    .line 586
    .line 587
    move-result-object v2

    .line 588
    check-cast v2, Ljava/lang/String;

    .line 589
    .line 590
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 591
    .line 592
    .line 593
    move-result-object v0

    .line 594
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 595
    .line 596
    .line 597
    check-cast v0, Ljava/util/List;

    .line 598
    .line 599
    new-instance v3, Lmv0;

    .line 600
    .line 601
    invoke-direct {v3, v1, v2, v0}, Lmv0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 602
    .line 603
    .line 604
    goto/16 :goto_1

    .line 605
    .line 606
    :cond_15
    invoke-super/range {p0 .. p2}, Lkb1;->f(BLjava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 607
    .line 608
    .line 609
    move-result-object v17

    .line 610
    :cond_16
    :goto_d
    return-object v17

    .line 611
    :pswitch_0
    if-ne v1, v4, :cond_18

    .line 612
    .line 613
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 614
    .line 615
    .line 616
    move-result-object v0

    .line 617
    check-cast v0, Ljava/lang/Long;

    .line 618
    .line 619
    if-eqz v0, :cond_2b

    .line 620
    .line 621
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    .line 622
    .line 623
    .line 624
    move-result-wide v0

    .line 625
    sget-object v2, Lva1;->Companion:Lua1;

    .line 626
    .line 627
    long-to-int v0, v0

    .line 628
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 629
    .line 630
    .line 631
    invoke-static {}, Lva1;->values()[Lva1;

    .line 632
    .line 633
    .line 634
    move-result-object v1

    .line 635
    array-length v2, v1

    .line 636
    :goto_e
    if-ge v5, v2, :cond_2b

    .line 637
    .line 638
    aget-object v3, v1, v5

    .line 639
    .line 640
    invoke-virtual {v3}, Lva1;->a()I

    .line 641
    .line 642
    .line 643
    move-result v4

    .line 644
    if-ne v4, v0, :cond_17

    .line 645
    .line 646
    :goto_f
    move-object/from16 v17, v3

    .line 647
    .line 648
    goto/16 :goto_1b

    .line 649
    .line 650
    :cond_17
    add-int/lit8 v5, v5, 0x1

    .line 651
    .line 652
    goto :goto_e

    .line 653
    :cond_18
    if-ne v1, v15, :cond_1a

    .line 654
    .line 655
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 656
    .line 657
    .line 658
    move-result-object v0

    .line 659
    check-cast v0, Ljava/lang/Long;

    .line 660
    .line 661
    if-eqz v0, :cond_2b

    .line 662
    .line 663
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    .line 664
    .line 665
    .line 666
    move-result-wide v0

    .line 667
    sget-object v2, Lya1;->Companion:Lxa1;

    .line 668
    .line 669
    long-to-int v0, v0

    .line 670
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 671
    .line 672
    .line 673
    invoke-static {}, Lya1;->values()[Lya1;

    .line 674
    .line 675
    .line 676
    move-result-object v1

    .line 677
    array-length v2, v1

    .line 678
    :goto_10
    if-ge v5, v2, :cond_2b

    .line 679
    .line 680
    aget-object v3, v1, v5

    .line 681
    .line 682
    invoke-virtual {v3}, Lya1;->a()I

    .line 683
    .line 684
    .line 685
    move-result v4

    .line 686
    if-ne v4, v0, :cond_19

    .line 687
    .line 688
    goto :goto_f

    .line 689
    :cond_19
    add-int/lit8 v5, v5, 0x1

    .line 690
    .line 691
    goto :goto_10

    .line 692
    :cond_1a
    if-ne v1, v14, :cond_1c

    .line 693
    .line 694
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 695
    .line 696
    .line 697
    move-result-object v0

    .line 698
    check-cast v0, Ljava/lang/Long;

    .line 699
    .line 700
    if-eqz v0, :cond_2b

    .line 701
    .line 702
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    .line 703
    .line 704
    .line 705
    move-result-wide v0

    .line 706
    sget-object v2, Lxa;->Companion:Lwa;

    .line 707
    .line 708
    long-to-int v0, v0

    .line 709
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 710
    .line 711
    .line 712
    invoke-static {}, Lxa;->values()[Lxa;

    .line 713
    .line 714
    .line 715
    move-result-object v1

    .line 716
    array-length v2, v1

    .line 717
    :goto_11
    if-ge v5, v2, :cond_2b

    .line 718
    .line 719
    aget-object v3, v1, v5

    .line 720
    .line 721
    invoke-virtual {v3}, Lxa;->a()I

    .line 722
    .line 723
    .line 724
    move-result v4

    .line 725
    if-ne v4, v0, :cond_1b

    .line 726
    .line 727
    goto :goto_f

    .line 728
    :cond_1b
    add-int/lit8 v5, v5, 0x1

    .line 729
    .line 730
    goto :goto_11

    .line 731
    :cond_1c
    if-ne v1, v13, :cond_1e

    .line 732
    .line 733
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 734
    .line 735
    .line 736
    move-result-object v0

    .line 737
    instance-of v1, v0, Ljava/util/List;

    .line 738
    .line 739
    if-eqz v1, :cond_1d

    .line 740
    .line 741
    check-cast v0, Ljava/util/List;

    .line 742
    .line 743
    goto :goto_12

    .line 744
    :cond_1d
    move-object/from16 v0, v17

    .line 745
    .line 746
    :goto_12
    if-eqz v0, :cond_2b

    .line 747
    .line 748
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 749
    .line 750
    .line 751
    move-result-object v1

    .line 752
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 753
    .line 754
    .line 755
    check-cast v1, Ljava/lang/Boolean;

    .line 756
    .line 757
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 758
    .line 759
    .line 760
    move-result v1

    .line 761
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 762
    .line 763
    .line 764
    move-result-object v2

    .line 765
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 766
    .line 767
    .line 768
    check-cast v2, Ljava/lang/Boolean;

    .line 769
    .line 770
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 771
    .line 772
    .line 773
    move-result v2

    .line 774
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 775
    .line 776
    .line 777
    move-result-object v0

    .line 778
    check-cast v0, Ljava/lang/Long;

    .line 779
    .line 780
    new-instance v3, Lua0;

    .line 781
    .line 782
    invoke-direct {v3, v1, v2, v0}, Lua0;-><init>(ZZLjava/lang/Long;)V

    .line 783
    .line 784
    .line 785
    goto/16 :goto_f

    .line 786
    .line 787
    :cond_1e
    if-ne v1, v10, :cond_20

    .line 788
    .line 789
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 790
    .line 791
    .line 792
    move-result-object v0

    .line 793
    instance-of v1, v0, Ljava/util/List;

    .line 794
    .line 795
    if-eqz v1, :cond_1f

    .line 796
    .line 797
    check-cast v0, Ljava/util/List;

    .line 798
    .line 799
    goto :goto_13

    .line 800
    :cond_1f
    move-object/from16 v0, v17

    .line 801
    .line 802
    :goto_13
    if-eqz v0, :cond_2b

    .line 803
    .line 804
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 805
    .line 806
    .line 807
    move-result-object v1

    .line 808
    check-cast v1, Ljava/lang/Double;

    .line 809
    .line 810
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 811
    .line 812
    .line 813
    move-result-object v2

    .line 814
    check-cast v2, Ljava/lang/Double;

    .line 815
    .line 816
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 817
    .line 818
    .line 819
    move-result-object v0

    .line 820
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 821
    .line 822
    .line 823
    check-cast v0, Ljava/lang/Long;

    .line 824
    .line 825
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 826
    .line 827
    .line 828
    move-result-wide v3

    .line 829
    new-instance v0, Lsg0;

    .line 830
    .line 831
    invoke-direct {v0, v1, v2, v3, v4}, Lsg0;-><init>(Ljava/lang/Double;Ljava/lang/Double;J)V

    .line 832
    .line 833
    .line 834
    move-object/from16 v17, v0

    .line 835
    .line 836
    goto/16 :goto_1b

    .line 837
    .line 838
    :cond_20
    if-ne v1, v9, :cond_22

    .line 839
    .line 840
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 841
    .line 842
    .line 843
    move-result-object v0

    .line 844
    instance-of v1, v0, Ljava/util/List;

    .line 845
    .line 846
    if-eqz v1, :cond_21

    .line 847
    .line 848
    check-cast v0, Ljava/util/List;

    .line 849
    .line 850
    goto :goto_14

    .line 851
    :cond_21
    move-object/from16 v0, v17

    .line 852
    .line 853
    :goto_14
    if-eqz v0, :cond_2b

    .line 854
    .line 855
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 856
    .line 857
    .line 858
    move-result-object v0

    .line 859
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 860
    .line 861
    .line 862
    check-cast v0, Lsg0;

    .line 863
    .line 864
    new-instance v1, Lmp0;

    .line 865
    .line 866
    invoke-direct {v1, v0}, Lmp0;-><init>(Lsg0;)V

    .line 867
    .line 868
    .line 869
    :goto_15
    move-object/from16 v17, v1

    .line 870
    .line 871
    goto/16 :goto_1b

    .line 872
    .line 873
    :cond_22
    if-ne v1, v8, :cond_24

    .line 874
    .line 875
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 876
    .line 877
    .line 878
    move-result-object v0

    .line 879
    instance-of v1, v0, Ljava/util/List;

    .line 880
    .line 881
    if-eqz v1, :cond_23

    .line 882
    .line 883
    check-cast v0, Ljava/util/List;

    .line 884
    .line 885
    goto :goto_16

    .line 886
    :cond_23
    move-object/from16 v0, v17

    .line 887
    .line 888
    :goto_16
    if-eqz v0, :cond_2b

    .line 889
    .line 890
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 891
    .line 892
    .line 893
    move-result-object v0

    .line 894
    check-cast v0, Ljava/lang/Long;

    .line 895
    .line 896
    new-instance v1, Ljl1;

    .line 897
    .line 898
    invoke-direct {v1, v0}, Ljl1;-><init>(Ljava/lang/Long;)V

    .line 899
    .line 900
    .line 901
    goto :goto_15

    .line 902
    :cond_24
    const/16 v3, -0x78

    .line 903
    .line 904
    if-ne v1, v3, :cond_26

    .line 905
    .line 906
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 907
    .line 908
    .line 909
    move-result-object v0

    .line 910
    instance-of v1, v0, Ljava/util/List;

    .line 911
    .line 912
    if-eqz v1, :cond_25

    .line 913
    .line 914
    check-cast v0, Ljava/util/List;

    .line 915
    .line 916
    goto :goto_17

    .line 917
    :cond_25
    move-object/from16 v0, v17

    .line 918
    .line 919
    :goto_17
    if-eqz v0, :cond_2b

    .line 920
    .line 921
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 922
    .line 923
    .line 924
    move-result-object v1

    .line 925
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 926
    .line 927
    .line 928
    check-cast v1, Lya1;

    .line 929
    .line 930
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 931
    .line 932
    .line 933
    move-result-object v0

    .line 934
    check-cast v0, Lva1;

    .line 935
    .line 936
    new-instance v2, Lwa1;

    .line 937
    .line 938
    invoke-direct {v2, v1, v0}, Lwa1;-><init>(Lya1;Lva1;)V

    .line 939
    .line 940
    .line 941
    :goto_18
    move-object/from16 v17, v2

    .line 942
    .line 943
    goto :goto_1b

    .line 944
    :cond_26
    const/16 v3, -0x77

    .line 945
    .line 946
    if-ne v1, v3, :cond_28

    .line 947
    .line 948
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 949
    .line 950
    .line 951
    move-result-object v0

    .line 952
    instance-of v1, v0, Ljava/util/List;

    .line 953
    .line 954
    if-eqz v1, :cond_27

    .line 955
    .line 956
    check-cast v0, Ljava/util/List;

    .line 957
    .line 958
    goto :goto_19

    .line 959
    :cond_27
    move-object/from16 v0, v17

    .line 960
    .line 961
    :goto_19
    if-eqz v0, :cond_2b

    .line 962
    .line 963
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 964
    .line 965
    .line 966
    move-result-object v1

    .line 967
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 968
    .line 969
    .line 970
    check-cast v1, Ljava/lang/String;

    .line 971
    .line 972
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 973
    .line 974
    .line 975
    move-result-object v0

    .line 976
    check-cast v0, Ljava/lang/String;

    .line 977
    .line 978
    new-instance v2, Lua;

    .line 979
    .line 980
    invoke-direct {v2, v1, v0}, Lua;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 981
    .line 982
    .line 983
    goto :goto_18

    .line 984
    :cond_28
    const/16 v3, -0x76

    .line 985
    .line 986
    if-ne v1, v3, :cond_2a

    .line 987
    .line 988
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 989
    .line 990
    .line 991
    move-result-object v0

    .line 992
    instance-of v1, v0, Ljava/util/List;

    .line 993
    .line 994
    if-eqz v1, :cond_29

    .line 995
    .line 996
    check-cast v0, Ljava/util/List;

    .line 997
    .line 998
    goto :goto_1a

    .line 999
    :cond_29
    move-object/from16 v0, v17

    .line 1000
    .line 1001
    :goto_1a
    if-eqz v0, :cond_2b

    .line 1002
    .line 1003
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1004
    .line 1005
    .line 1006
    move-result-object v1

    .line 1007
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1008
    .line 1009
    .line 1010
    check-cast v1, Lxa;

    .line 1011
    .line 1012
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1013
    .line 1014
    .line 1015
    move-result-object v2

    .line 1016
    check-cast v2, Lua;

    .line 1017
    .line 1018
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1019
    .line 1020
    .line 1021
    move-result-object v0

    .line 1022
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1023
    .line 1024
    .line 1025
    check-cast v0, Ljava/util/List;

    .line 1026
    .line 1027
    new-instance v3, Lva;

    .line 1028
    .line 1029
    invoke-direct {v3, v1, v2, v0}, Lva;-><init>(Lxa;Lua;Ljava/util/List;)V

    .line 1030
    .line 1031
    .line 1032
    goto/16 :goto_f

    .line 1033
    .line 1034
    :cond_2a
    invoke-super/range {p0 .. p2}, Lkb1;->f(BLjava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 1035
    .line 1036
    .line 1037
    move-result-object v17

    .line 1038
    :cond_2b
    :goto_1b
    return-object v17

    .line 1039
    :pswitch_1
    if-ne v1, v4, :cond_2d

    .line 1040
    .line 1041
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 1042
    .line 1043
    .line 1044
    move-result-object v0

    .line 1045
    check-cast v0, Ljava/lang/Long;

    .line 1046
    .line 1047
    if-eqz v0, :cond_34

    .line 1048
    .line 1049
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    .line 1050
    .line 1051
    .line 1052
    move-result-wide v0

    .line 1053
    sget-object v2, Lc30;->Companion:Lb30;

    .line 1054
    .line 1055
    long-to-int v0, v0

    .line 1056
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1057
    .line 1058
    .line 1059
    invoke-static {}, Lc30;->values()[Lc30;

    .line 1060
    .line 1061
    .line 1062
    move-result-object v1

    .line 1063
    array-length v2, v1

    .line 1064
    :goto_1c
    if-ge v5, v2, :cond_34

    .line 1065
    .line 1066
    aget-object v3, v1, v5

    .line 1067
    .line 1068
    invoke-virtual {v3}, Lc30;->a()I

    .line 1069
    .line 1070
    .line 1071
    move-result v4

    .line 1072
    if-ne v4, v0, :cond_2c

    .line 1073
    .line 1074
    move-object/from16 v17, v3

    .line 1075
    .line 1076
    goto/16 :goto_21

    .line 1077
    .line 1078
    :cond_2c
    add-int/lit8 v5, v5, 0x1

    .line 1079
    .line 1080
    goto :goto_1c

    .line 1081
    :cond_2d
    if-ne v1, v15, :cond_2f

    .line 1082
    .line 1083
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 1084
    .line 1085
    .line 1086
    move-result-object v0

    .line 1087
    instance-of v1, v0, Ljava/util/List;

    .line 1088
    .line 1089
    if-eqz v1, :cond_2e

    .line 1090
    .line 1091
    check-cast v0, Ljava/util/List;

    .line 1092
    .line 1093
    goto :goto_1d

    .line 1094
    :cond_2e
    move-object/from16 v0, v17

    .line 1095
    .line 1096
    :goto_1d
    if-eqz v0, :cond_34

    .line 1097
    .line 1098
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1099
    .line 1100
    .line 1101
    move-result-object v1

    .line 1102
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1103
    .line 1104
    .line 1105
    check-cast v1, Lc30;

    .line 1106
    .line 1107
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1108
    .line 1109
    .line 1110
    move-result-object v0

    .line 1111
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1112
    .line 1113
    .line 1114
    check-cast v0, Ljava/lang/String;

    .line 1115
    .line 1116
    new-instance v2, Ld30;

    .line 1117
    .line 1118
    invoke-direct {v2, v1, v0}, Ld30;-><init>(Lc30;Ljava/lang/String;)V

    .line 1119
    .line 1120
    .line 1121
    :goto_1e
    move-object/from16 v17, v2

    .line 1122
    .line 1123
    goto/16 :goto_21

    .line 1124
    .line 1125
    :cond_2f
    if-ne v1, v14, :cond_31

    .line 1126
    .line 1127
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 1128
    .line 1129
    .line 1130
    move-result-object v0

    .line 1131
    instance-of v1, v0, Ljava/util/List;

    .line 1132
    .line 1133
    if-eqz v1, :cond_30

    .line 1134
    .line 1135
    check-cast v0, Ljava/util/List;

    .line 1136
    .line 1137
    goto :goto_1f

    .line 1138
    :cond_30
    move-object/from16 v0, v17

    .line 1139
    .line 1140
    :goto_1f
    if-eqz v0, :cond_34

    .line 1141
    .line 1142
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1143
    .line 1144
    .line 1145
    move-result-object v1

    .line 1146
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1147
    .line 1148
    .line 1149
    move-object/from16 v20, v1

    .line 1150
    .line 1151
    check-cast v20, Ljava/lang/String;

    .line 1152
    .line 1153
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1154
    .line 1155
    .line 1156
    move-result-object v1

    .line 1157
    move-object/from16 v21, v1

    .line 1158
    .line 1159
    check-cast v21, Ljava/lang/String;

    .line 1160
    .line 1161
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1162
    .line 1163
    .line 1164
    move-result-object v1

    .line 1165
    move-object/from16 v22, v1

    .line 1166
    .line 1167
    check-cast v22, Ljava/lang/String;

    .line 1168
    .line 1169
    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1170
    .line 1171
    .line 1172
    move-result-object v1

    .line 1173
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1174
    .line 1175
    .line 1176
    check-cast v1, Ljava/lang/Long;

    .line 1177
    .line 1178
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 1179
    .line 1180
    .line 1181
    move-result-wide v23

    .line 1182
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1183
    .line 1184
    .line 1185
    move-result-object v1

    .line 1186
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1187
    .line 1188
    .line 1189
    move-object/from16 v25, v1

    .line 1190
    .line 1191
    check-cast v25, [B

    .line 1192
    .line 1193
    const/4 v1, 0x5

    .line 1194
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1195
    .line 1196
    .line 1197
    move-result-object v0

    .line 1198
    move-object/from16 v26, v0

    .line 1199
    .line 1200
    check-cast v26, Ld30;

    .line 1201
    .line 1202
    new-instance v19, Ls20;

    .line 1203
    .line 1204
    invoke-direct/range {v19 .. v26}, Ls20;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J[BLd30;)V

    .line 1205
    .line 1206
    .line 1207
    move-object/from16 v17, v19

    .line 1208
    .line 1209
    goto :goto_21

    .line 1210
    :cond_31
    if-ne v1, v13, :cond_33

    .line 1211
    .line 1212
    invoke-virtual {v0, v2}, Lkb1;->e(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 1213
    .line 1214
    .line 1215
    move-result-object v0

    .line 1216
    instance-of v1, v0, Ljava/util/List;

    .line 1217
    .line 1218
    if-eqz v1, :cond_32

    .line 1219
    .line 1220
    check-cast v0, Ljava/util/List;

    .line 1221
    .line 1222
    goto :goto_20

    .line 1223
    :cond_32
    move-object/from16 v0, v17

    .line 1224
    .line 1225
    :goto_20
    if-eqz v0, :cond_34

    .line 1226
    .line 1227
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1228
    .line 1229
    .line 1230
    move-result-object v1

    .line 1231
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1232
    .line 1233
    .line 1234
    check-cast v1, Ljava/util/List;

    .line 1235
    .line 1236
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1237
    .line 1238
    .line 1239
    move-result-object v0

    .line 1240
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1241
    .line 1242
    .line 1243
    check-cast v0, Ljava/util/List;

    .line 1244
    .line 1245
    new-instance v2, Lj30;

    .line 1246
    .line 1247
    invoke-direct {v2, v1, v0}, Lj30;-><init>(Ljava/util/List;Ljava/util/List;)V

    .line 1248
    .line 1249
    .line 1250
    goto/16 :goto_1e

    .line 1251
    .line 1252
    :cond_33
    invoke-super/range {p0 .. p2}, Lkb1;->f(BLjava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 1253
    .line 1254
    .line 1255
    move-result-object v17

    .line 1256
    :cond_34
    :goto_21
    return-object v17

    .line 1257
    :pswitch_2
    invoke-super/range {p0 .. p2}, Lkb1;->f(BLjava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 1258
    .line 1259
    .line 1260
    move-result-object v0

    .line 1261
    return-object v0

    .line 1262
    nop

    .line 1263
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V
    .locals 17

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
    iget v3, v0, Lxp0;->d:I

    .line 8
    .line 9
    const/4 v5, 0x0

    .line 10
    const/4 v6, 0x2

    .line 11
    const/16 v7, 0x8a

    .line 12
    .line 13
    const/16 v8, 0x89

    .line 14
    .line 15
    const/16 v9, 0x88

    .line 16
    .line 17
    const/16 v10, 0x87

    .line 18
    .line 19
    const/16 v11, 0x86

    .line 20
    .line 21
    const/16 v12, 0x85

    .line 22
    .line 23
    const/16 v13, 0x84

    .line 24
    .line 25
    const/16 v14, 0x83

    .line 26
    .line 27
    const/16 v15, 0x82

    .line 28
    .line 29
    const/16 v16, 0x1

    .line 30
    .line 31
    const/16 v4, 0x81

    .line 32
    .line 33
    packed-switch v3, :pswitch_data_0

    .line 34
    .line 35
    .line 36
    invoke-super/range {p0 .. p2}, Lkb1;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    return-void

    .line 40
    :pswitch_0
    instance-of v3, v2, Lib0;

    .line 41
    .line 42
    if-eqz v3, :cond_0

    .line 43
    .line 44
    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 45
    .line 46
    .line 47
    check-cast v2, Lib0;

    .line 48
    .line 49
    invoke-virtual {v2}, Lib0;->a()I

    .line 50
    .line 51
    .line 52
    move-result v2

    .line 53
    int-to-long v2, v2

    .line 54
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    goto/16 :goto_0

    .line 62
    .line 63
    :cond_0
    instance-of v3, v2, Lm6;

    .line 64
    .line 65
    if-eqz v3, :cond_1

    .line 66
    .line 67
    invoke-virtual {v1, v15}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 68
    .line 69
    .line 70
    check-cast v2, Lm6;

    .line 71
    .line 72
    invoke-virtual {v2}, Lm6;->a()I

    .line 73
    .line 74
    .line 75
    move-result v2

    .line 76
    int-to-long v2, v2

    .line 77
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 78
    .line 79
    .line 80
    move-result-object v2

    .line 81
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 82
    .line 83
    .line 84
    goto/16 :goto_0

    .line 85
    .line 86
    :cond_1
    instance-of v3, v2, Llv0;

    .line 87
    .line 88
    if-eqz v3, :cond_2

    .line 89
    .line 90
    invoke-virtual {v1, v14}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 91
    .line 92
    .line 93
    check-cast v2, Llv0;

    .line 94
    .line 95
    iget-object v3, v2, Llv0;->a:Ljava/util/List;

    .line 96
    .line 97
    iget-object v4, v2, Llv0;->b:Ljava/lang/String;

    .line 98
    .line 99
    iget-object v5, v2, Llv0;->c:Ljava/lang/String;

    .line 100
    .line 101
    iget-object v2, v2, Llv0;->d:Ljava/lang/String;

    .line 102
    .line 103
    filled-new-array {v3, v4, v5, v2}, [Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v2

    .line 107
    invoke-static {v2}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 108
    .line 109
    .line 110
    move-result-object v2

    .line 111
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 112
    .line 113
    .line 114
    goto/16 :goto_0

    .line 115
    .line 116
    :cond_2
    instance-of v3, v2, Lnb0;

    .line 117
    .line 118
    if-eqz v3, :cond_3

    .line 119
    .line 120
    invoke-virtual {v1, v13}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 121
    .line 122
    .line 123
    check-cast v2, Lnb0;

    .line 124
    .line 125
    iget-boolean v3, v2, Lnb0;->a:Z

    .line 126
    .line 127
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 128
    .line 129
    .line 130
    move-result-object v3

    .line 131
    iget-object v4, v2, Lnb0;->b:Lmb0;

    .line 132
    .line 133
    iget-object v5, v2, Lnb0;->c:Ljava/lang/String;

    .line 134
    .line 135
    iget-object v6, v2, Lnb0;->d:Ljava/lang/String;

    .line 136
    .line 137
    iget-object v2, v2, Lnb0;->e:Ljava/lang/String;

    .line 138
    .line 139
    filled-new-array {v3, v4, v5, v6, v2}, [Ljava/lang/Object;

    .line 140
    .line 141
    .line 142
    move-result-object v2

    .line 143
    invoke-static {v2}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 144
    .line 145
    .line 146
    move-result-object v2

    .line 147
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 148
    .line 149
    .line 150
    goto/16 :goto_0

    .line 151
    .line 152
    :cond_3
    instance-of v3, v2, Lmb0;

    .line 153
    .line 154
    if-eqz v3, :cond_4

    .line 155
    .line 156
    invoke-virtual {v1, v12}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 157
    .line 158
    .line 159
    check-cast v2, Lmb0;

    .line 160
    .line 161
    iget-boolean v3, v2, Lmb0;->a:Z

    .line 162
    .line 163
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 164
    .line 165
    .line 166
    move-result-object v3

    .line 167
    iget-boolean v2, v2, Lmb0;->b:Z

    .line 168
    .line 169
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 170
    .line 171
    .line 172
    move-result-object v2

    .line 173
    filled-new-array {v3, v2}, [Ljava/lang/Boolean;

    .line 174
    .line 175
    .line 176
    move-result-object v2

    .line 177
    invoke-static {v2}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 178
    .line 179
    .line 180
    move-result-object v2

    .line 181
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 182
    .line 183
    .line 184
    goto/16 :goto_0

    .line 185
    .line 186
    :cond_4
    instance-of v3, v2, Law0;

    .line 187
    .line 188
    if-eqz v3, :cond_5

    .line 189
    .line 190
    invoke-virtual {v1, v11}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 191
    .line 192
    .line 193
    check-cast v2, Law0;

    .line 194
    .line 195
    iget-object v3, v2, Law0;->a:Ljava/lang/String;

    .line 196
    .line 197
    iget-object v2, v2, Law0;->b:Ljava/util/List;

    .line 198
    .line 199
    filled-new-array {v3, v2}, [Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    move-result-object v2

    .line 203
    invoke-static {v2}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 204
    .line 205
    .line 206
    move-result-object v2

    .line 207
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 208
    .line 209
    .line 210
    goto/16 :goto_0

    .line 211
    .line 212
    :cond_5
    instance-of v3, v2, Luv0;

    .line 213
    .line 214
    if-eqz v3, :cond_6

    .line 215
    .line 216
    invoke-virtual {v1, v10}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 217
    .line 218
    .line 219
    check-cast v2, Luv0;

    .line 220
    .line 221
    iget-object v3, v2, Luv0;->a:Ljava/lang/String;

    .line 222
    .line 223
    iget-object v4, v2, Luv0;->b:Ljava/lang/String;

    .line 224
    .line 225
    iget-object v5, v2, Luv0;->c:Ljava/lang/String;

    .line 226
    .line 227
    iget-object v6, v2, Luv0;->d:Ljava/lang/String;

    .line 228
    .line 229
    iget-object v7, v2, Luv0;->e:Ljava/lang/String;

    .line 230
    .line 231
    iget-object v8, v2, Luv0;->f:Ljava/lang/String;

    .line 232
    .line 233
    iget-object v9, v2, Luv0;->g:Ljava/lang/String;

    .line 234
    .line 235
    filled-new-array/range {v3 .. v9}, [Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v2

    .line 239
    invoke-static {v2}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 240
    .line 241
    .line 242
    move-result-object v2

    .line 243
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 244
    .line 245
    .line 246
    goto :goto_0

    .line 247
    :cond_6
    instance-of v3, v2, Lgb0;

    .line 248
    .line 249
    if-eqz v3, :cond_7

    .line 250
    .line 251
    invoke-virtual {v1, v9}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 252
    .line 253
    .line 254
    check-cast v2, Lgb0;

    .line 255
    .line 256
    iget-object v3, v2, Lgb0;->a:Lib0;

    .line 257
    .line 258
    iget-object v4, v2, Lgb0;->b:Ljava/lang/String;

    .line 259
    .line 260
    iget-object v2, v2, Lgb0;->c:Ljava/lang/String;

    .line 261
    .line 262
    filled-new-array {v3, v4, v2}, [Ljava/lang/Object;

    .line 263
    .line 264
    .line 265
    move-result-object v2

    .line 266
    invoke-static {v2}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 267
    .line 268
    .line 269
    move-result-object v2

    .line 270
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 271
    .line 272
    .line 273
    goto :goto_0

    .line 274
    :cond_7
    instance-of v3, v2, Lrb0;

    .line 275
    .line 276
    if-eqz v3, :cond_8

    .line 277
    .line 278
    invoke-virtual {v1, v8}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 279
    .line 280
    .line 281
    check-cast v2, Lrb0;

    .line 282
    .line 283
    iget-object v2, v2, Lrb0;->a:Luv0;

    .line 284
    .line 285
    invoke-static {v2}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 286
    .line 287
    .line 288
    move-result-object v2

    .line 289
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 290
    .line 291
    .line 292
    goto :goto_0

    .line 293
    :cond_8
    instance-of v3, v2, Lk6;

    .line 294
    .line 295
    if-eqz v3, :cond_9

    .line 296
    .line 297
    invoke-virtual {v1, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 298
    .line 299
    .line 300
    check-cast v2, Lk6;

    .line 301
    .line 302
    iget-object v3, v2, Lk6;->a:Lm6;

    .line 303
    .line 304
    iget-object v4, v2, Lk6;->b:Ljava/lang/String;

    .line 305
    .line 306
    iget-object v2, v2, Lk6;->c:Ljava/lang/String;

    .line 307
    .line 308
    filled-new-array {v3, v4, v2}, [Ljava/lang/Object;

    .line 309
    .line 310
    .line 311
    move-result-object v2

    .line 312
    invoke-static {v2}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 313
    .line 314
    .line 315
    move-result-object v2

    .line 316
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 317
    .line 318
    .line 319
    goto :goto_0

    .line 320
    :cond_9
    instance-of v3, v2, Lmv0;

    .line 321
    .line 322
    if-eqz v3, :cond_a

    .line 323
    .line 324
    const/16 v3, 0x8b

    .line 325
    .line 326
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 327
    .line 328
    .line 329
    check-cast v2, Lmv0;

    .line 330
    .line 331
    iget-object v3, v2, Lmv0;->a:Ljava/lang/String;

    .line 332
    .line 333
    iget-object v4, v2, Lmv0;->b:Ljava/lang/String;

    .line 334
    .line 335
    iget-object v2, v2, Lmv0;->c:Ljava/util/List;

    .line 336
    .line 337
    filled-new-array {v3, v4, v2}, [Ljava/lang/Object;

    .line 338
    .line 339
    .line 340
    move-result-object v2

    .line 341
    invoke-static {v2}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 342
    .line 343
    .line 344
    move-result-object v2

    .line 345
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 346
    .line 347
    .line 348
    goto :goto_0

    .line 349
    :cond_a
    invoke-super/range {p0 .. p2}, Lkb1;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 350
    .line 351
    .line 352
    :goto_0
    return-void

    .line 353
    :pswitch_1
    instance-of v3, v2, Lva1;

    .line 354
    .line 355
    if-eqz v3, :cond_b

    .line 356
    .line 357
    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 358
    .line 359
    .line 360
    check-cast v2, Lva1;

    .line 361
    .line 362
    invoke-virtual {v2}, Lva1;->a()I

    .line 363
    .line 364
    .line 365
    move-result v2

    .line 366
    int-to-long v2, v2

    .line 367
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 368
    .line 369
    .line 370
    move-result-object v2

    .line 371
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 372
    .line 373
    .line 374
    goto/16 :goto_1

    .line 375
    .line 376
    :cond_b
    instance-of v3, v2, Lya1;

    .line 377
    .line 378
    if-eqz v3, :cond_c

    .line 379
    .line 380
    invoke-virtual {v1, v15}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 381
    .line 382
    .line 383
    check-cast v2, Lya1;

    .line 384
    .line 385
    invoke-virtual {v2}, Lya1;->a()I

    .line 386
    .line 387
    .line 388
    move-result v2

    .line 389
    int-to-long v2, v2

    .line 390
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 391
    .line 392
    .line 393
    move-result-object v2

    .line 394
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 395
    .line 396
    .line 397
    goto/16 :goto_1

    .line 398
    .line 399
    :cond_c
    instance-of v3, v2, Lxa;

    .line 400
    .line 401
    if-eqz v3, :cond_d

    .line 402
    .line 403
    invoke-virtual {v1, v14}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 404
    .line 405
    .line 406
    check-cast v2, Lxa;

    .line 407
    .line 408
    invoke-virtual {v2}, Lxa;->a()I

    .line 409
    .line 410
    .line 411
    move-result v2

    .line 412
    int-to-long v2, v2

    .line 413
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 414
    .line 415
    .line 416
    move-result-object v2

    .line 417
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 418
    .line 419
    .line 420
    goto/16 :goto_1

    .line 421
    .line 422
    :cond_d
    instance-of v3, v2, Lua0;

    .line 423
    .line 424
    if-eqz v3, :cond_e

    .line 425
    .line 426
    invoke-virtual {v1, v13}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 427
    .line 428
    .line 429
    check-cast v2, Lua0;

    .line 430
    .line 431
    iget-boolean v3, v2, Lua0;->a:Z

    .line 432
    .line 433
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 434
    .line 435
    .line 436
    move-result-object v3

    .line 437
    iget-boolean v4, v2, Lua0;->b:Z

    .line 438
    .line 439
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 440
    .line 441
    .line 442
    move-result-object v4

    .line 443
    iget-object v2, v2, Lua0;->c:Ljava/lang/Long;

    .line 444
    .line 445
    filled-new-array {v3, v4, v2}, [Ljava/lang/Object;

    .line 446
    .line 447
    .line 448
    move-result-object v2

    .line 449
    invoke-static {v2}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 450
    .line 451
    .line 452
    move-result-object v2

    .line 453
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 454
    .line 455
    .line 456
    goto/16 :goto_1

    .line 457
    .line 458
    :cond_e
    instance-of v3, v2, Lsg0;

    .line 459
    .line 460
    if-eqz v3, :cond_f

    .line 461
    .line 462
    invoke-virtual {v1, v12}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 463
    .line 464
    .line 465
    check-cast v2, Lsg0;

    .line 466
    .line 467
    iget-object v3, v2, Lsg0;->a:Ljava/lang/Double;

    .line 468
    .line 469
    iget-object v4, v2, Lsg0;->b:Ljava/lang/Double;

    .line 470
    .line 471
    iget-wide v5, v2, Lsg0;->c:J

    .line 472
    .line 473
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 474
    .line 475
    .line 476
    move-result-object v2

    .line 477
    filled-new-array {v3, v4, v2}, [Ljava/lang/Object;

    .line 478
    .line 479
    .line 480
    move-result-object v2

    .line 481
    invoke-static {v2}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 482
    .line 483
    .line 484
    move-result-object v2

    .line 485
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 486
    .line 487
    .line 488
    goto/16 :goto_1

    .line 489
    .line 490
    :cond_f
    instance-of v3, v2, Lmp0;

    .line 491
    .line 492
    if-eqz v3, :cond_10

    .line 493
    .line 494
    invoke-virtual {v1, v11}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 495
    .line 496
    .line 497
    check-cast v2, Lmp0;

    .line 498
    .line 499
    iget-object v2, v2, Lmp0;->a:Lsg0;

    .line 500
    .line 501
    invoke-static {v2}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 502
    .line 503
    .line 504
    move-result-object v2

    .line 505
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 506
    .line 507
    .line 508
    goto :goto_1

    .line 509
    :cond_10
    instance-of v3, v2, Ljl1;

    .line 510
    .line 511
    if-eqz v3, :cond_11

    .line 512
    .line 513
    invoke-virtual {v1, v10}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 514
    .line 515
    .line 516
    check-cast v2, Ljl1;

    .line 517
    .line 518
    iget-object v2, v2, Ljl1;->a:Ljava/lang/Long;

    .line 519
    .line 520
    invoke-static {v2}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 521
    .line 522
    .line 523
    move-result-object v2

    .line 524
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 525
    .line 526
    .line 527
    goto :goto_1

    .line 528
    :cond_11
    instance-of v3, v2, Lwa1;

    .line 529
    .line 530
    if-eqz v3, :cond_12

    .line 531
    .line 532
    invoke-virtual {v1, v9}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 533
    .line 534
    .line 535
    check-cast v2, Lwa1;

    .line 536
    .line 537
    iget-object v3, v2, Lwa1;->a:Lya1;

    .line 538
    .line 539
    iget-object v2, v2, Lwa1;->b:Lva1;

    .line 540
    .line 541
    new-array v4, v6, [Ljava/lang/Enum;

    .line 542
    .line 543
    aput-object v3, v4, v5

    .line 544
    .line 545
    aput-object v2, v4, v16

    .line 546
    .line 547
    invoke-static {v4}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 548
    .line 549
    .line 550
    move-result-object v2

    .line 551
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 552
    .line 553
    .line 554
    goto :goto_1

    .line 555
    :cond_12
    instance-of v3, v2, Lua;

    .line 556
    .line 557
    if-eqz v3, :cond_13

    .line 558
    .line 559
    invoke-virtual {v1, v8}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 560
    .line 561
    .line 562
    check-cast v2, Lua;

    .line 563
    .line 564
    iget-object v3, v2, Lua;->a:Ljava/lang/String;

    .line 565
    .line 566
    iget-object v2, v2, Lua;->b:Ljava/lang/String;

    .line 567
    .line 568
    filled-new-array {v3, v2}, [Ljava/lang/String;

    .line 569
    .line 570
    .line 571
    move-result-object v2

    .line 572
    invoke-static {v2}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 573
    .line 574
    .line 575
    move-result-object v2

    .line 576
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 577
    .line 578
    .line 579
    goto :goto_1

    .line 580
    :cond_13
    instance-of v3, v2, Lva;

    .line 581
    .line 582
    if-eqz v3, :cond_14

    .line 583
    .line 584
    invoke-virtual {v1, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 585
    .line 586
    .line 587
    check-cast v2, Lva;

    .line 588
    .line 589
    iget-object v3, v2, Lva;->a:Lxa;

    .line 590
    .line 591
    iget-object v4, v2, Lva;->b:Lua;

    .line 592
    .line 593
    iget-object v2, v2, Lva;->c:Ljava/util/List;

    .line 594
    .line 595
    filled-new-array {v3, v4, v2}, [Ljava/lang/Object;

    .line 596
    .line 597
    .line 598
    move-result-object v2

    .line 599
    invoke-static {v2}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 600
    .line 601
    .line 602
    move-result-object v2

    .line 603
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 604
    .line 605
    .line 606
    goto :goto_1

    .line 607
    :cond_14
    invoke-super/range {p0 .. p2}, Lkb1;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 608
    .line 609
    .line 610
    :goto_1
    return-void

    .line 611
    :pswitch_2
    instance-of v3, v2, Lc30;

    .line 612
    .line 613
    if-eqz v3, :cond_15

    .line 614
    .line 615
    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 616
    .line 617
    .line 618
    check-cast v2, Lc30;

    .line 619
    .line 620
    invoke-virtual {v2}, Lc30;->a()I

    .line 621
    .line 622
    .line 623
    move-result v2

    .line 624
    int-to-long v2, v2

    .line 625
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 626
    .line 627
    .line 628
    move-result-object v2

    .line 629
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 630
    .line 631
    .line 632
    goto :goto_2

    .line 633
    :cond_15
    instance-of v3, v2, Ld30;

    .line 634
    .line 635
    if-eqz v3, :cond_16

    .line 636
    .line 637
    invoke-virtual {v1, v15}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 638
    .line 639
    .line 640
    check-cast v2, Ld30;

    .line 641
    .line 642
    iget-object v3, v2, Ld30;->a:Lc30;

    .line 643
    .line 644
    iget-object v2, v2, Ld30;->b:Ljava/lang/String;

    .line 645
    .line 646
    filled-new-array {v3, v2}, [Ljava/lang/Object;

    .line 647
    .line 648
    .line 649
    move-result-object v2

    .line 650
    invoke-static {v2}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 651
    .line 652
    .line 653
    move-result-object v2

    .line 654
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 655
    .line 656
    .line 657
    goto :goto_2

    .line 658
    :cond_16
    instance-of v3, v2, Ls20;

    .line 659
    .line 660
    if-eqz v3, :cond_17

    .line 661
    .line 662
    invoke-virtual {v1, v14}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 663
    .line 664
    .line 665
    check-cast v2, Ls20;

    .line 666
    .line 667
    iget-object v3, v2, Ls20;->a:Ljava/lang/String;

    .line 668
    .line 669
    iget-object v4, v2, Ls20;->b:Ljava/lang/String;

    .line 670
    .line 671
    iget-object v5, v2, Ls20;->c:Ljava/lang/String;

    .line 672
    .line 673
    iget-wide v6, v2, Ls20;->d:J

    .line 674
    .line 675
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 676
    .line 677
    .line 678
    move-result-object v6

    .line 679
    iget-object v7, v2, Ls20;->e:[B

    .line 680
    .line 681
    iget-object v8, v2, Ls20;->f:Ld30;

    .line 682
    .line 683
    filled-new-array/range {v3 .. v8}, [Ljava/lang/Object;

    .line 684
    .line 685
    .line 686
    move-result-object v2

    .line 687
    invoke-static {v2}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 688
    .line 689
    .line 690
    move-result-object v2

    .line 691
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 692
    .line 693
    .line 694
    goto :goto_2

    .line 695
    :cond_17
    instance-of v3, v2, Lj30;

    .line 696
    .line 697
    if-eqz v3, :cond_18

    .line 698
    .line 699
    invoke-virtual {v1, v13}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 700
    .line 701
    .line 702
    check-cast v2, Lj30;

    .line 703
    .line 704
    iget-object v3, v2, Lj30;->a:Ljava/util/List;

    .line 705
    .line 706
    iget-object v2, v2, Lj30;->b:Ljava/util/List;

    .line 707
    .line 708
    new-array v4, v6, [Ljava/util/List;

    .line 709
    .line 710
    aput-object v3, v4, v5

    .line 711
    .line 712
    aput-object v2, v4, v16

    .line 713
    .line 714
    invoke-static {v4}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 715
    .line 716
    .line 717
    move-result-object v2

    .line 718
    invoke-virtual {v0, v1, v2}, Lxp0;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 719
    .line 720
    .line 721
    goto :goto_2

    .line 722
    :cond_18
    invoke-super/range {p0 .. p2}, Lkb1;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 723
    .line 724
    .line 725
    :goto_2
    return-void

    .line 726
    nop

    .line 727
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public l(Ljava/lang/Object;)[B
    .locals 1

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return-object p0

    .line 5
    :cond_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-super {p0, v0, p1}, Lkb1;->k(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    return-object p0
.end method
