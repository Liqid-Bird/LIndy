.class public final synthetic Lvc0;
.super Lja0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ll90;


# instance fields
.field public final synthetic V:I


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    .line 1
    iput p7, p0, Lvc0;->V:I

    .line 2
    .line 3
    invoke-direct/range {p0 .. p6}, Lia0;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    .line 1
    iget v0, p0, Lvc0;->V:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    const/4 v3, 0x0

    .line 6
    packed-switch v0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    check-cast p1, Ljava/util/List;

    .line 10
    .line 11
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    iget-object p0, p0, Lab;->receiver:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p0, Lbz0;

    .line 17
    .line 18
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    new-instance p0, Ljava/util/ArrayList;

    .line 22
    .line 23
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 24
    .line 25
    .line 26
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 31
    .line 32
    .line 33
    move-result v4

    .line 34
    if-eqz v4, :cond_1

    .line 35
    .line 36
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    move-object v5, v4

    .line 41
    check-cast v5, Ldh;

    .line 42
    .line 43
    instance-of v5, v5, Lf11;

    .line 44
    .line 45
    if-eqz v5, :cond_0

    .line 46
    .line 47
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_1
    invoke-interface {p1, p0}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    if-gt v0, v1, :cond_2

    .line 59
    .line 60
    invoke-static {p0}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    goto :goto_1

    .line 65
    :cond_2
    invoke-static {p0}, Lfm;->C(Ljava/lang/Iterable;)Ljava/util/List;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    invoke-static {p0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 70
    .line 71
    .line 72
    :goto_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 77
    .line 78
    .line 79
    move-result v0

    .line 80
    if-eqz v0, :cond_3

    .line 81
    .line 82
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    check-cast v0, Ldh;

    .line 87
    .line 88
    invoke-interface {p1, v2, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 89
    .line 90
    .line 91
    goto :goto_2

    .line 92
    :cond_3
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 93
    .line 94
    .line 95
    move-result p0

    .line 96
    invoke-interface {p1, p0}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    :cond_4
    invoke-interface {p0}, Ljava/util/ListIterator;->hasPrevious()Z

    .line 101
    .line 102
    .line 103
    move-result v0

    .line 104
    if-eqz v0, :cond_5

    .line 105
    .line 106
    invoke-interface {p0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    check-cast v0, Ldh;

    .line 111
    .line 112
    instance-of v0, v0, Lg11;

    .line 113
    .line 114
    if-eqz v0, :cond_4

    .line 115
    .line 116
    invoke-interface {p0}, Ljava/util/ListIterator;->nextIndex()I

    .line 117
    .line 118
    .line 119
    move-result p0

    .line 120
    goto :goto_3

    .line 121
    :cond_5
    const/4 p0, -0x1

    .line 122
    :goto_3
    if-lez p0, :cond_a

    .line 123
    .line 124
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object v0

    .line 128
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 129
    .line 130
    .line 131
    check-cast v0, Lg11;

    .line 132
    .line 133
    move v4, v2

    .line 134
    :goto_4
    if-ge v4, p0, :cond_a

    .line 135
    .line 136
    invoke-interface {p1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object v5

    .line 140
    check-cast v5, Ldh;

    .line 141
    .line 142
    instance-of v6, v5, Lh11;

    .line 143
    .line 144
    if-eqz v6, :cond_6

    .line 145
    .line 146
    move-object v6, v5

    .line 147
    check-cast v6, Lh11;

    .line 148
    .line 149
    iget-object v6, v6, Lh11;->b:Lzm;

    .line 150
    .line 151
    goto :goto_5

    .line 152
    :cond_6
    instance-of v6, v5, Lg11;

    .line 153
    .line 154
    if-eqz v6, :cond_7

    .line 155
    .line 156
    move-object v6, v5

    .line 157
    check-cast v6, Lg11;

    .line 158
    .line 159
    iget-object v6, v6, Lg11;->a:Lzm;

    .line 160
    .line 161
    goto :goto_5

    .line 162
    :cond_7
    move-object v6, v3

    .line 163
    :goto_5
    if-eqz v6, :cond_8

    .line 164
    .line 165
    iget-object v7, v0, Lg11;->a:Lzm;

    .line 166
    .line 167
    new-instance v8, Lh;

    .line 168
    .line 169
    const/16 v9, 0x11

    .line 170
    .line 171
    invoke-direct {v8, v9, v6}, Lh;-><init>(ILjava/lang/Object;)V

    .line 172
    .line 173
    .line 174
    invoke-virtual {v7, v8}, Lej0;->t(Ll90;)Ljx;

    .line 175
    .line 176
    .line 177
    :cond_8
    instance-of v6, v5, Lm11;

    .line 178
    .line 179
    if-eqz v6, :cond_9

    .line 180
    .line 181
    check-cast v5, Lm11;

    .line 182
    .line 183
    iget-object v5, v5, Lm11;->a:Lkm1;

    .line 184
    .line 185
    invoke-virtual {v5, v3}, Lkm1;->a(Lte;)V

    .line 186
    .line 187
    .line 188
    :cond_9
    add-int/lit8 v4, v4, 0x1

    .line 189
    .line 190
    goto :goto_4

    .line 191
    :cond_a
    new-instance p0, Ljava/util/LinkedHashSet;

    .line 192
    .line 193
    invoke-direct {p0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 194
    .line 195
    .line 196
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 197
    .line 198
    .line 199
    move-result-object v0

    .line 200
    move v4, v2

    .line 201
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 202
    .line 203
    .line 204
    move-result v5

    .line 205
    if-eqz v5, :cond_13

    .line 206
    .line 207
    add-int/lit8 v5, v4, 0x1

    .line 208
    .line 209
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 210
    .line 211
    .line 212
    move-result-object v6

    .line 213
    check-cast v6, Ldh;

    .line 214
    .line 215
    instance-of v7, v6, Lm11;

    .line 216
    .line 217
    if-eqz v7, :cond_10

    .line 218
    .line 219
    move-object v7, v6

    .line 220
    check-cast v7, Lm11;

    .line 221
    .line 222
    iget-object v8, v7, Lm11;->a:Lkm1;

    .line 223
    .line 224
    iget-object v8, v8, Lkm1;->a:Ljava/lang/String;

    .line 225
    .line 226
    iget-object v7, v7, Lm11;->b:Ljava/util/List;

    .line 227
    .line 228
    new-instance v9, Lqf;

    .line 229
    .line 230
    invoke-direct {v9, v8}, Lqf;-><init>(Ljava/lang/String;)V

    .line 231
    .line 232
    .line 233
    invoke-static {v9, v7}, Lfm;->t(Ljava/lang/Object;Ljava/util/Collection;)Ljava/util/ArrayList;

    .line 234
    .line 235
    .line 236
    move-result-object v7

    .line 237
    invoke-static {v7}, Lfm;->E(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 238
    .line 239
    .line 240
    move-result-object v7

    .line 241
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 242
    .line 243
    .line 244
    move-result v9

    .line 245
    move v10, v5

    .line 246
    :goto_7
    if-ge v10, v9, :cond_f

    .line 247
    .line 248
    invoke-interface {p1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 249
    .line 250
    .line 251
    move-result-object v11

    .line 252
    check-cast v11, Ldh;

    .line 253
    .line 254
    instance-of v12, v11, Lh11;

    .line 255
    .line 256
    if-eqz v12, :cond_b

    .line 257
    .line 258
    check-cast v11, Lh11;

    .line 259
    .line 260
    iget-object v11, v11, Lh11;->a:Ljava/lang/String;

    .line 261
    .line 262
    new-instance v12, Lqf;

    .line 263
    .line 264
    invoke-direct {v12, v11}, Lqf;-><init>(Ljava/lang/String;)V

    .line 265
    .line 266
    .line 267
    invoke-interface {v7, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 268
    .line 269
    .line 270
    move-result v11

    .line 271
    goto :goto_9

    .line 272
    :cond_b
    instance-of v12, v11, Lm11;

    .line 273
    .line 274
    if-eqz v12, :cond_c

    .line 275
    .line 276
    check-cast v11, Lm11;

    .line 277
    .line 278
    iget-object v12, v11, Lm11;->a:Lkm1;

    .line 279
    .line 280
    iget-object v12, v12, Lkm1;->a:Ljava/lang/String;

    .line 281
    .line 282
    iget-object v11, v11, Lm11;->b:Ljava/util/List;

    .line 283
    .line 284
    new-instance v13, Lqf;

    .line 285
    .line 286
    invoke-direct {v13, v12}, Lqf;-><init>(Ljava/lang/String;)V

    .line 287
    .line 288
    .line 289
    invoke-static {v13, v11}, Lfm;->t(Ljava/lang/Object;Ljava/util/Collection;)Ljava/util/ArrayList;

    .line 290
    .line 291
    .line 292
    move-result-object v11

    .line 293
    invoke-static {v11}, Lfm;->E(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 294
    .line 295
    .line 296
    move-result-object v11

    .line 297
    invoke-static {v8, v12}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 298
    .line 299
    .line 300
    move-result v12

    .line 301
    if-nez v12, :cond_d

    .line 302
    .line 303
    invoke-virtual {v7, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 304
    .line 305
    .line 306
    move-result v11

    .line 307
    if-nez v11, :cond_c

    .line 308
    .line 309
    goto :goto_8

    .line 310
    :cond_c
    move v11, v2

    .line 311
    goto :goto_9

    .line 312
    :cond_d
    :goto_8
    move v11, v1

    .line 313
    :goto_9
    if-eqz v11, :cond_e

    .line 314
    .line 315
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 316
    .line 317
    .line 318
    move-result-object v7

    .line 319
    goto :goto_b

    .line 320
    :cond_e
    add-int/lit8 v10, v10, 0x1

    .line 321
    .line 322
    goto :goto_7

    .line 323
    :cond_f
    move-object v7, v3

    .line 324
    goto :goto_b

    .line 325
    :cond_10
    instance-of v7, v6, Lh11;

    .line 326
    .line 327
    if-eqz v7, :cond_f

    .line 328
    .line 329
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 330
    .line 331
    .line 332
    move-result v7

    .line 333
    move v8, v5

    .line 334
    :goto_a
    if-ge v8, v7, :cond_f

    .line 335
    .line 336
    invoke-interface {p1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 337
    .line 338
    .line 339
    move-result-object v9

    .line 340
    check-cast v9, Ldh;

    .line 341
    .line 342
    instance-of v10, v9, Lh11;

    .line 343
    .line 344
    if-eqz v10, :cond_11

    .line 345
    .line 346
    check-cast v9, Lh11;

    .line 347
    .line 348
    iget-object v9, v9, Lh11;->a:Ljava/lang/String;

    .line 349
    .line 350
    move-object v10, v6

    .line 351
    check-cast v10, Lh11;

    .line 352
    .line 353
    iget-object v10, v10, Lh11;->a:Ljava/lang/String;

    .line 354
    .line 355
    invoke-static {v9, v10}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 356
    .line 357
    .line 358
    move-result v9

    .line 359
    if-eqz v9, :cond_11

    .line 360
    .line 361
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 362
    .line 363
    .line 364
    move-result-object v7

    .line 365
    goto :goto_b

    .line 366
    :cond_11
    add-int/lit8 v8, v8, 0x1

    .line 367
    .line 368
    goto :goto_a

    .line 369
    :goto_b
    if-eqz v7, :cond_12

    .line 370
    .line 371
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 372
    .line 373
    .line 374
    move-result v7

    .line 375
    invoke-interface {p1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 376
    .line 377
    .line 378
    move-result-object v7

    .line 379
    check-cast v7, Ldh;

    .line 380
    .line 381
    new-instance v8, Ljava/lang/StringBuilder;

    .line 382
    .line 383
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 384
    .line 385
    .line 386
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 387
    .line 388
    .line 389
    const-string v9, " is pruned by "

    .line 390
    .line 391
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 392
    .line 393
    .line 394
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 395
    .line 396
    .line 397
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 398
    .line 399
    .line 400
    move-result-object v8

    .line 401
    const-string v9, "CXCP"

    .line 402
    .line 403
    invoke-static {v9, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    .line 405
    .line 406
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 407
    .line 408
    .line 409
    move-result-object v4

    .line 410
    invoke-interface {p0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 411
    .line 412
    .line 413
    instance-of v4, v6, Lh11;

    .line 414
    .line 415
    if-eqz v4, :cond_12

    .line 416
    .line 417
    instance-of v4, v7, Lh11;

    .line 418
    .line 419
    if-eqz v4, :cond_12

    .line 420
    .line 421
    check-cast v7, Lh11;

    .line 422
    .line 423
    iget-object v4, v7, Lh11;->b:Lzm;

    .line 424
    .line 425
    new-instance v7, Lh;

    .line 426
    .line 427
    check-cast v6, Lh11;

    .line 428
    .line 429
    const/16 v8, 0x12

    .line 430
    .line 431
    invoke-direct {v7, v8, v6}, Lh;-><init>(ILjava/lang/Object;)V

    .line 432
    .line 433
    .line 434
    invoke-virtual {v4, v7}, Lej0;->t(Ll90;)Ljx;

    .line 435
    .line 436
    .line 437
    :cond_12
    move v4, v5

    .line 438
    goto/16 :goto_6

    .line 439
    .line 440
    :cond_13
    new-instance v0, Ljava/util/ArrayList;

    .line 441
    .line 442
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 443
    .line 444
    .line 445
    invoke-static {p0}, Lfm;->x(Ljava/util/AbstractCollection;)Ljava/util/List;

    .line 446
    .line 447
    .line 448
    move-result-object p0

    .line 449
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 450
    .line 451
    .line 452
    move-result-object p0

    .line 453
    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 454
    .line 455
    .line 456
    move-result v1

    .line 457
    if-eqz v1, :cond_14

    .line 458
    .line 459
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 460
    .line 461
    .line 462
    move-result-object v1

    .line 463
    check-cast v1, Ljava/lang/Number;

    .line 464
    .line 465
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    .line 466
    .line 467
    .line 468
    move-result v1

    .line 469
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 470
    .line 471
    .line 472
    move-result v4

    .line 473
    sub-int/2addr v1, v4

    .line 474
    invoke-interface {p1, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 475
    .line 476
    .line 477
    move-result-object v1

    .line 478
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 479
    .line 480
    .line 481
    goto :goto_c

    .line 482
    :cond_14
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 483
    .line 484
    .line 485
    move-result p0

    .line 486
    :cond_15
    :goto_d
    if-ge v2, p0, :cond_16

    .line 487
    .line 488
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 489
    .line 490
    .line 491
    move-result-object p1

    .line 492
    add-int/lit8 v2, v2, 0x1

    .line 493
    .line 494
    check-cast p1, Ldh;

    .line 495
    .line 496
    instance-of v1, p1, Lm11;

    .line 497
    .line 498
    if-eqz v1, :cond_15

    .line 499
    .line 500
    check-cast p1, Lm11;

    .line 501
    .line 502
    iget-object p1, p1, Lm11;->a:Lkm1;

    .line 503
    .line 504
    invoke-virtual {p1, v3}, Lkm1;->a(Lte;)V

    .line 505
    .line 506
    .line 507
    goto :goto_d

    .line 508
    :cond_16
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 509
    .line 510
    return-object p0

    .line 511
    :pswitch_0
    check-cast p1, Lpw0;

    .line 512
    .line 513
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 514
    .line 515
    .line 516
    iget-object p0, p0, Lab;->receiver:Ljava/lang/Object;

    .line 517
    .line 518
    check-cast p0, Li1;

    .line 519
    .line 520
    check-cast p0, Lx40;

    .line 521
    .line 522
    iget-object p0, p0, Lx40;->c:Ljava/util/HashSet;

    .line 523
    .line 524
    invoke-virtual {p0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 525
    .line 526
    .line 527
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 528
    .line 529
    return-object p0

    .line 530
    :pswitch_1
    check-cast p1, Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions;

    .line 531
    .line 532
    iget-object p0, p0, Lab;->receiver:Ljava/lang/Object;

    .line 533
    .line 534
    check-cast p0, Lxq0;

    .line 535
    .line 536
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 537
    .line 538
    .line 539
    if-nez p1, :cond_17

    .line 540
    .line 541
    invoke-static {}, Lcom/google/mlkit/vision/barcode/BarcodeScanning;->getClient()Lcom/google/mlkit/vision/barcode/BarcodeScanner;

    .line 542
    .line 543
    .line 544
    move-result-object p0

    .line 545
    :goto_e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 546
    .line 547
    .line 548
    goto :goto_f

    .line 549
    :cond_17
    invoke-static {p1}, Lcom/google/mlkit/vision/barcode/BarcodeScanning;->getClient(Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions;)Lcom/google/mlkit/vision/barcode/BarcodeScanner;

    .line 550
    .line 551
    .line 552
    move-result-object p0

    .line 553
    goto :goto_e

    .line 554
    :goto_f
    return-object p0

    .line 555
    :pswitch_2
    check-cast p1, Ljava/lang/Throwable;

    .line 556
    .line 557
    iget-object p0, p0, Lab;->receiver:Ljava/lang/Object;

    .line 558
    .line 559
    check-cast p0, Lvi0;

    .line 560
    .line 561
    invoke-virtual {p0, p1}, Lvi0;->n(Ljava/lang/Throwable;)V

    .line 562
    .line 563
    .line 564
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 565
    .line 566
    return-object p0

    .line 567
    :pswitch_3
    check-cast p1, Ljava/util/List;

    .line 568
    .line 569
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 570
    .line 571
    .line 572
    iget-object p0, p0, Lab;->receiver:Ljava/lang/Object;

    .line 573
    .line 574
    check-cast p0, Lmd0;

    .line 575
    .line 576
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 577
    .line 578
    .line 579
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 580
    .line 581
    .line 582
    move-result-object p1

    .line 583
    :cond_18
    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 584
    .line 585
    .line 586
    move-result v0

    .line 587
    if-eqz v0, :cond_1a

    .line 588
    .line 589
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 590
    .line 591
    .line 592
    move-result-object v0

    .line 593
    check-cast v0, Lhd0;

    .line 594
    .line 595
    instance-of v2, v0, Lbd0;

    .line 596
    .line 597
    if-eqz v2, :cond_19

    .line 598
    .line 599
    invoke-virtual {p0, v3}, Lmd0;->a(Ljava/util/ArrayList;)V

    .line 600
    .line 601
    .line 602
    goto :goto_10

    .line 603
    :cond_19
    instance-of v2, v0, Lfd0;

    .line 604
    .line 605
    if-eqz v2, :cond_18

    .line 606
    .line 607
    iget-object v2, p0, Lmd0;->Z:Lup;

    .line 608
    .line 609
    sget-object v4, Lxp;->UNDISPATCHED:Lxp;

    .line 610
    .line 611
    new-instance v5, Lf1;

    .line 612
    .line 613
    check-cast v0, Lfd0;

    .line 614
    .line 615
    const/4 v6, 0x6

    .line 616
    invoke-direct {v5, v0, v3, v6}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 617
    .line 618
    .line 619
    invoke-static {v2, v3, v4, v5, v1}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 620
    .line 621
    .line 622
    goto :goto_10

    .line 623
    :cond_1a
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 624
    .line 625
    return-object p0

    .line 626
    :pswitch_4
    check-cast p1, Landroid/content/Context;

    .line 627
    .line 628
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 629
    .line 630
    .line 631
    iget-object p0, p0, Lab;->receiver:Ljava/lang/Object;

    .line 632
    .line 633
    check-cast p0, Lir;

    .line 634
    .line 635
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 636
    .line 637
    .line 638
    new-instance p0, Lkr;

    .line 639
    .line 640
    invoke-direct {p0, p1, v2}, Lkr;-><init>(Landroid/content/Context;I)V

    .line 641
    .line 642
    .line 643
    return-object p0

    .line 644
    nop

    .line 645
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
