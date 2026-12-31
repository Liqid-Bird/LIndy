.class public final synthetic Lc61;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lj90;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ld61;


# direct methods
.method public synthetic constructor <init>(Ld61;I)V
    .locals 0

    .line 1
    iput p2, p0, Lc61;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lc61;->W:Ld61;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 14

    .line 1
    iget v0, p0, Lc61;->V:I

    .line 2
    .line 3
    const-wide/16 v1, 0x1

    .line 4
    .line 5
    const/4 v3, 0x0

    .line 6
    const/4 v4, 0x0

    .line 7
    const-string v5, "Check failed."

    .line 8
    .line 9
    iget-object p0, p0, Lc61;->W:Ld61;

    .line 10
    .line 11
    packed-switch v0, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    iget-object v0, p0, Ld61;->f:Lcf1;

    .line 15
    .line 16
    iget-object p0, p0, Ld61;->e:Lcf1;

    .line 17
    .line 18
    invoke-virtual {p0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    check-cast p0, Lz51;

    .line 23
    .line 24
    invoke-virtual {p0}, Lz51;->c()Z

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    if-eqz p0, :cond_1

    .line 29
    .line 30
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    check-cast p0, Lb61;

    .line 35
    .line 36
    iget-object p0, p0, Lb61;->b:Lf8;

    .line 37
    .line 38
    if-eqz p0, :cond_0

    .line 39
    .line 40
    new-instance v1, Ljava/util/ArrayList;

    .line 41
    .line 42
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    check-cast v2, Lb61;

    .line 50
    .line 51
    invoke-virtual {v2}, Lb61;->b()Ljava/util/List;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 59
    .line 60
    .line 61
    iget-object p0, p0, Lf8;->a:Lnv;

    .line 62
    .line 63
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 67
    .line 68
    .line 69
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 70
    .line 71
    .line 72
    move-result-object v4

    .line 73
    if-nez v4, :cond_2

    .line 74
    .line 75
    :cond_0
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    check-cast p0, Lb61;

    .line 80
    .line 81
    invoke-virtual {p0}, Lb61;->b()Ljava/util/List;

    .line 82
    .line 83
    .line 84
    move-result-object v4

    .line 85
    goto :goto_0

    .line 86
    :cond_1
    invoke-static {v5}, Lb5;->g(Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    :cond_2
    :goto_0
    return-object v4

    .line 90
    :pswitch_0
    iget-object p0, p0, Ld61;->e:Lcf1;

    .line 91
    .line 92
    invoke-virtual {p0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    check-cast v0, Lz51;

    .line 97
    .line 98
    invoke-virtual {v0}, Lz51;->c()Z

    .line 99
    .line 100
    .line 101
    move-result v0

    .line 102
    if-eqz v0, :cond_3

    .line 103
    .line 104
    invoke-virtual {p0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    check-cast p0, Lz51;

    .line 109
    .line 110
    invoke-virtual {p0}, Lz51;->b()Lb61;

    .line 111
    .line 112
    .line 113
    move-result-object v4

    .line 114
    goto :goto_1

    .line 115
    :cond_3
    invoke-static {v5}, Lb5;->g(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    :goto_1
    return-object v4

    .line 119
    :pswitch_1
    new-instance v0, Lz51;

    .line 120
    .line 121
    invoke-direct {v0}, Lz51;-><init>()V

    .line 122
    .line 123
    .line 124
    iget-object v1, p0, Ld61;->a:Ljava/util/Collection;

    .line 125
    .line 126
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 127
    .line 128
    .line 129
    move-result-object v1

    .line 130
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 131
    .line 132
    .line 133
    move-result v2

    .line 134
    if-eqz v2, :cond_5

    .line 135
    .line 136
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object v2

    .line 140
    check-cast v2, Laj1;

    .line 141
    .line 142
    iget-boolean v3, p0, Ld61;->b:Z

    .line 143
    .line 144
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 145
    .line 146
    .line 147
    if-eqz v3, :cond_4

    .line 148
    .line 149
    iget-object v2, v2, Laj1;->o:Lb61;

    .line 150
    .line 151
    :goto_3
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 152
    .line 153
    .line 154
    goto :goto_4

    .line 155
    :cond_4
    iget-object v2, v2, Laj1;->p:Lb61;

    .line 156
    .line 157
    goto :goto_3

    .line 158
    :goto_4
    invoke-virtual {v0, v2}, Lz51;->a(Lb61;)V

    .line 159
    .line 160
    .line 161
    goto :goto_2

    .line 162
    :cond_5
    return-object v0

    .line 163
    :pswitch_2
    iget-object v0, p0, Ld61;->a:Ljava/util/Collection;

    .line 164
    .line 165
    new-instance v4, Ljava/util/ArrayList;

    .line 166
    .line 167
    invoke-static {v0}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 168
    .line 169
    .line 170
    move-result v5

    .line 171
    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 172
    .line 173
    .line 174
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 175
    .line 176
    .line 177
    move-result-object v0

    .line 178
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 179
    .line 180
    .line 181
    move-result v5

    .line 182
    if-eqz v5, :cond_7

    .line 183
    .line 184
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    move-result-object v5

    .line 188
    check-cast v5, Laj1;

    .line 189
    .line 190
    iget-boolean v6, p0, Ld61;->b:Z

    .line 191
    .line 192
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 193
    .line 194
    .line 195
    if-eqz v6, :cond_6

    .line 196
    .line 197
    iget-object v5, v5, Laj1;->o:Lb61;

    .line 198
    .line 199
    :goto_6
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 200
    .line 201
    .line 202
    goto :goto_7

    .line 203
    :cond_6
    iget-object v5, v5, Laj1;->p:Lb61;

    .line 204
    .line 205
    goto :goto_6

    .line 206
    :goto_7
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 207
    .line 208
    .line 209
    goto :goto_5

    .line 210
    :cond_7
    new-instance p0, Ljava/util/LinkedHashMap;

    .line 211
    .line 212
    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 213
    .line 214
    .line 215
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 216
    .line 217
    .line 218
    move-result v0

    .line 219
    :cond_8
    if-ge v3, v0, :cond_b

    .line 220
    .line 221
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 222
    .line 223
    .line 224
    move-result-object v5

    .line 225
    add-int/lit8 v3, v3, 0x1

    .line 226
    .line 227
    check-cast v5, Lb61;

    .line 228
    .line 229
    invoke-virtual {v5}, Lb61;->b()Ljava/util/List;

    .line 230
    .line 231
    .line 232
    move-result-object v6

    .line 233
    iget-object v5, v5, Lb61;->g:Lkj;

    .line 234
    .line 235
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 236
    .line 237
    .line 238
    move-result-object v6

    .line 239
    :goto_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 240
    .line 241
    .line 242
    move-result v7

    .line 243
    if-eqz v7, :cond_8

    .line 244
    .line 245
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 246
    .line 247
    .line 248
    move-result-object v7

    .line 249
    check-cast v7, Lnv;

    .line 250
    .line 251
    iget-object v8, v5, Lkj;->b:Lhu0;

    .line 252
    .line 253
    sget-object v9, Lzc;->e0:Lf7;

    .line 254
    .line 255
    iget-object v10, v8, Lhu0;->V:Ljava/util/TreeMap;

    .line 256
    .line 257
    invoke-virtual {v10, v9}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    .line 258
    .line 259
    .line 260
    move-result v10

    .line 261
    if-eqz v10, :cond_9

    .line 262
    .line 263
    invoke-virtual {v8, v9}, Lhu0;->f(Lf7;)Ljava/lang/Object;

    .line 264
    .line 265
    .line 266
    move-result-object v10

    .line 267
    if-eqz v10, :cond_9

    .line 268
    .line 269
    invoke-virtual {v8, v9}, Lhu0;->f(Lf7;)Ljava/lang/Object;

    .line 270
    .line 271
    .line 272
    move-result-object v8

    .line 273
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 274
    .line 275
    .line 276
    invoke-interface {p0, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    .line 278
    .line 279
    goto :goto_8

    .line 280
    :cond_9
    iget-object v8, v7, Lnv;->j:Ljava/lang/Class;

    .line 281
    .line 282
    const-class v9, Landroid/media/MediaCodec;

    .line 283
    .line 284
    invoke-static {v8, v9}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 285
    .line 286
    .line 287
    move-result v8

    .line 288
    if-eqz v8, :cond_a

    .line 289
    .line 290
    move-wide v8, v1

    .line 291
    goto :goto_9

    .line 292
    :cond_a
    const-wide/16 v8, 0x0

    .line 293
    .line 294
    :goto_9
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 295
    .line 296
    .line 297
    move-result-object v8

    .line 298
    invoke-interface {p0, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    .line 300
    .line 301
    goto :goto_8

    .line 302
    :cond_b
    return-object p0

    .line 303
    :pswitch_3
    new-instance v0, Ljava/util/ArrayList;

    .line 304
    .line 305
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 306
    .line 307
    .line 308
    new-instance v4, Ljava/util/ArrayList;

    .line 309
    .line 310
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 311
    .line 312
    .line 313
    iget-object v5, p0, Ld61;->a:Ljava/util/Collection;

    .line 314
    .line 315
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 316
    .line 317
    .line 318
    move-result-object v5

    .line 319
    :goto_a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 320
    .line 321
    .line 322
    move-result v6

    .line 323
    if-eqz v6, :cond_d

    .line 324
    .line 325
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 326
    .line 327
    .line 328
    move-result-object v6

    .line 329
    check-cast v6, Laj1;

    .line 330
    .line 331
    iget-boolean v7, p0, Ld61;->b:Z

    .line 332
    .line 333
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 334
    .line 335
    .line 336
    if-eqz v7, :cond_c

    .line 337
    .line 338
    iget-object v7, v6, Laj1;->o:Lb61;

    .line 339
    .line 340
    :goto_b
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 341
    .line 342
    .line 343
    goto :goto_c

    .line 344
    :cond_c
    iget-object v7, v6, Laj1;->p:Lb61;

    .line 345
    .line 346
    goto :goto_b

    .line 347
    :goto_c
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 348
    .line 349
    .line 350
    iget-object v6, v6, Laj1;->h:Lbk1;

    .line 351
    .line 352
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 353
    .line 354
    .line 355
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 356
    .line 357
    .line 358
    goto :goto_a

    .line 359
    :cond_d
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 360
    .line 361
    .line 362
    move-result p0

    .line 363
    const-string v5, "CXCP"

    .line 364
    .line 365
    if-eqz p0, :cond_e

    .line 366
    .line 367
    goto :goto_d

    .line 368
    :cond_e
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 369
    .line 370
    .line 371
    move-result p0

    .line 372
    move v6, v3

    .line 373
    :cond_f
    if-ge v6, p0, :cond_11

    .line 374
    .line 375
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 376
    .line 377
    .line 378
    move-result-object v7

    .line 379
    add-int/lit8 v6, v6, 0x1

    .line 380
    .line 381
    check-cast v7, Lb61;

    .line 382
    .line 383
    iget-object v7, v7, Lb61;->g:Lkj;

    .line 384
    .line 385
    iget v7, v7, Lkj;->c:I

    .line 386
    .line 387
    const/4 v8, 0x5

    .line 388
    if-ne v7, v8, :cond_f

    .line 389
    .line 390
    invoke-static {}, Lnf2;->f()Z

    .line 391
    .line 392
    .line 393
    move-result p0

    .line 394
    if-eqz p0, :cond_10

    .line 395
    .line 396
    const-string p0, "ZSL in populateSurfaceToStreamUseCaseMapping()"

    .line 397
    .line 398
    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    .line 400
    .line 401
    :cond_10
    sget-object p0, Lkz;->V:Lkz;

    .line 402
    .line 403
    goto/16 :goto_10

    .line 404
    .line 405
    :cond_11
    :goto_d
    new-instance p0, Ljava/util/LinkedHashMap;

    .line 406
    .line 407
    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 408
    .line 409
    .line 410
    sget-object v6, Lvc1;->a:Lf7;

    .line 411
    .line 412
    new-instance v7, Ljava/util/ArrayList;

    .line 413
    .line 414
    invoke-direct {v7, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 415
    .line 416
    .line 417
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 418
    .line 419
    .line 420
    move-result v4

    .line 421
    move v8, v3

    .line 422
    :cond_12
    if-ge v8, v4, :cond_16

    .line 423
    .line 424
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 425
    .line 426
    .line 427
    move-result-object v9

    .line 428
    add-int/lit8 v8, v8, 0x1

    .line 429
    .line 430
    check-cast v9, Lb61;

    .line 431
    .line 432
    iget-object v10, v9, Lb61;->g:Lkj;

    .line 433
    .line 434
    iget-object v10, v10, Lkj;->b:Lhu0;

    .line 435
    .line 436
    iget-object v10, v10, Lhu0;->V:Ljava/util/TreeMap;

    .line 437
    .line 438
    invoke-virtual {v10, v6}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    .line 439
    .line 440
    .line 441
    move-result v10

    .line 442
    const/4 v11, 0x1

    .line 443
    if-eqz v10, :cond_13

    .line 444
    .line 445
    invoke-virtual {v9}, Lb61;->b()Ljava/util/List;

    .line 446
    .line 447
    .line 448
    move-result-object v10

    .line 449
    invoke-interface {v10}, Ljava/util/List;->size()I

    .line 450
    .line 451
    .line 452
    move-result v10

    .line 453
    if-eq v10, v11, :cond_13

    .line 454
    .line 455
    invoke-static {}, Lnf2;->f()Z

    .line 456
    .line 457
    .line 458
    move-result v0

    .line 459
    if-eqz v0, :cond_17

    .line 460
    .line 461
    new-instance v0, Ljava/lang/StringBuilder;

    .line 462
    .line 463
    const-string v1, "StreamUseCaseUtil: SessionConfig has stream use case but also contains "

    .line 464
    .line 465
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 466
    .line 467
    .line 468
    invoke-virtual {v9}, Lb61;->b()Ljava/util/List;

    .line 469
    .line 470
    .line 471
    move-result-object v1

    .line 472
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 473
    .line 474
    .line 475
    move-result v1

    .line 476
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 477
    .line 478
    .line 479
    const-string v1, " surfaces, abort populateSurfaceToStreamUseCaseMapping()."

    .line 480
    .line 481
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 482
    .line 483
    .line 484
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 485
    .line 486
    .line 487
    move-result-object v0

    .line 488
    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    .line 490
    .line 491
    goto/16 :goto_10

    .line 492
    .line 493
    :cond_13
    iget-object v9, v9, Lb61;->g:Lkj;

    .line 494
    .line 495
    iget-object v9, v9, Lkj;->b:Lhu0;

    .line 496
    .line 497
    iget-object v9, v9, Lhu0;->V:Ljava/util/TreeMap;

    .line 498
    .line 499
    invoke-virtual {v9, v6}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    .line 500
    .line 501
    .line 502
    move-result v9

    .line 503
    if-eqz v9, :cond_12

    .line 504
    .line 505
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 506
    .line 507
    .line 508
    move-result v4

    .line 509
    move v8, v3

    .line 510
    move v9, v8

    .line 511
    :goto_e
    if-ge v9, v4, :cond_16

    .line 512
    .line 513
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 514
    .line 515
    .line 516
    move-result-object v10

    .line 517
    add-int/lit8 v9, v9, 0x1

    .line 518
    .line 519
    check-cast v10, Lb61;

    .line 520
    .line 521
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 522
    .line 523
    .line 524
    move-result-object v12

    .line 525
    check-cast v12, Lbk1;

    .line 526
    .line 527
    invoke-interface {v12}, Lbk1;->k()Ldk1;

    .line 528
    .line 529
    .line 530
    move-result-object v12

    .line 531
    sget-object v13, Ldk1;->METERING_REPEATING:Ldk1;

    .line 532
    .line 533
    if-ne v12, v13, :cond_14

    .line 534
    .line 535
    invoke-virtual {v10}, Lb61;->b()Ljava/util/List;

    .line 536
    .line 537
    .line 538
    move-result-object v12

    .line 539
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 540
    .line 541
    .line 542
    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    .line 543
    .line 544
    .line 545
    move-result v12

    .line 546
    xor-int/2addr v12, v11

    .line 547
    const-string v13, "MeteringRepeating should contain a surface"

    .line 548
    .line 549
    invoke-static {v13, v12}, Lng2;->f(Ljava/lang/String;Z)V

    .line 550
    .line 551
    .line 552
    invoke-virtual {v10}, Lb61;->b()Ljava/util/List;

    .line 553
    .line 554
    .line 555
    move-result-object v10

    .line 556
    invoke-interface {v10, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 557
    .line 558
    .line 559
    move-result-object v10

    .line 560
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 561
    .line 562
    .line 563
    move-result-object v12

    .line 564
    invoke-interface {p0, v10, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 565
    .line 566
    .line 567
    goto :goto_f

    .line 568
    :cond_14
    iget-object v12, v10, Lb61;->g:Lkj;

    .line 569
    .line 570
    iget-object v12, v12, Lkj;->b:Lhu0;

    .line 571
    .line 572
    iget-object v12, v12, Lhu0;->V:Ljava/util/TreeMap;

    .line 573
    .line 574
    invoke-virtual {v12, v6}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    .line 575
    .line 576
    .line 577
    move-result v12

    .line 578
    if-eqz v12, :cond_15

    .line 579
    .line 580
    invoke-virtual {v10}, Lb61;->b()Ljava/util/List;

    .line 581
    .line 582
    .line 583
    move-result-object v12

    .line 584
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 585
    .line 586
    .line 587
    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    .line 588
    .line 589
    .line 590
    move-result v12

    .line 591
    if-nez v12, :cond_15

    .line 592
    .line 593
    invoke-virtual {v10}, Lb61;->b()Ljava/util/List;

    .line 594
    .line 595
    .line 596
    move-result-object v12

    .line 597
    invoke-interface {v12, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 598
    .line 599
    .line 600
    move-result-object v12

    .line 601
    iget-object v10, v10, Lb61;->g:Lkj;

    .line 602
    .line 603
    iget-object v10, v10, Lkj;->b:Lhu0;

    .line 604
    .line 605
    invoke-virtual {v10, v6}, Lhu0;->f(Lf7;)Ljava/lang/Object;

    .line 606
    .line 607
    .line 608
    move-result-object v10

    .line 609
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 610
    .line 611
    .line 612
    invoke-interface {p0, v12, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 613
    .line 614
    .line 615
    :cond_15
    :goto_f
    add-int/lit8 v8, v8, 0x1

    .line 616
    .line 617
    goto :goto_e

    .line 618
    :cond_16
    invoke-static {v5}, Lnf2;->e(Ljava/lang/String;)Z

    .line 619
    .line 620
    .line 621
    move-result v0

    .line 622
    if-eqz v0, :cond_17

    .line 623
    .line 624
    new-instance v0, Ljava/lang/StringBuilder;

    .line 625
    .line 626
    const-string v1, "populateSurfaceToStreamUseCaseMapping() - streamUseCaseMap = "

    .line 627
    .line 628
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 629
    .line 630
    .line 631
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 632
    .line 633
    .line 634
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 635
    .line 636
    .line 637
    move-result-object v0

    .line 638
    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 639
    .line 640
    .line 641
    :cond_17
    :goto_10
    return-object p0

    .line 642
    nop

    .line 643
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
