.class public abstract Lfy1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static final a(Lbf;Lnc1;Ljava/util/Map;)Lju0;
    .locals 34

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
    iget-object v3, v0, Lbf;->a:Ljava/lang/String;

    .line 8
    .line 9
    iget-object v4, v1, Lnc1;->Y:Ljava/util/LinkedHashMap;

    .line 10
    .line 11
    new-instance v5, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 14
    .line 15
    .line 16
    new-instance v6, Ljava/util/LinkedHashMap;

    .line 17
    .line 18
    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    .line 19
    .line 20
    .line 21
    new-instance v7, Ljava/util/LinkedHashMap;

    .line 22
    .line 23
    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 24
    .line 25
    .line 26
    new-instance v8, Ljava/util/LinkedHashMap;

    .line 27
    .line 28
    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    .line 29
    .line 30
    .line 31
    iget-object v9, v1, Lnc1;->Z:Luo0;

    .line 32
    .line 33
    invoke-virtual {v9}, Luo0;->entrySet()Ljava/util/Set;

    .line 34
    .line 35
    .line 36
    move-result-object v9

    .line 37
    check-cast v9, Lvo0;

    .line 38
    .line 39
    invoke-virtual {v9}, Lvo0;->iterator()Ljava/util/Iterator;

    .line 40
    .line 41
    .line 42
    move-result-object v9

    .line 43
    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 44
    .line 45
    .line 46
    move-result v10

    .line 47
    const-string v11, "Required value was null."

    .line 48
    .line 49
    const/4 v12, 0x1

    .line 50
    const/4 v13, 0x0

    .line 51
    if-eqz v10, :cond_3

    .line 52
    .line 53
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v10

    .line 57
    check-cast v10, Ljava/util/Map$Entry;

    .line 58
    .line 59
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v14

    .line 63
    check-cast v14, Loc1;

    .line 64
    .line 65
    iget v14, v14, Loc1;->a:I

    .line 66
    .line 67
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v10

    .line 71
    check-cast v10, Log0;

    .line 72
    .line 73
    invoke-virtual {v1, v14}, Lnc1;->a(I)Lci;

    .line 74
    .line 75
    .line 76
    move-result-object v14

    .line 77
    if-eqz v14, :cond_2

    .line 78
    .line 79
    iget-object v11, v14, Lci;->b:Ljava/util/ArrayList;

    .line 80
    .line 81
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 82
    .line 83
    .line 84
    move-result v11

    .line 85
    if-ne v11, v12, :cond_0

    .line 86
    .line 87
    goto :goto_0

    .line 88
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 89
    .line 90
    const/16 v1, 0x1f

    .line 91
    .line 92
    if-ge v0, v1, :cond_1

    .line 93
    .line 94
    const-string v0, "Cannot configure multiple outputs pre-S!"

    .line 95
    .line 96
    invoke-static {v0}, Lb5;->v(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    return-object v13

    .line 100
    :cond_1
    const-class v0, Lh3;

    .line 101
    .line 102
    invoke-static {v0}, Ln01;->a(Ljava/lang/Class;)Lfl;

    .line 103
    .line 104
    .line 105
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 106
    .line 107
    .line 108
    throw v13

    .line 109
    :cond_2
    invoke-static {v11}, Lb5;->g(Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    return-object v13

    .line 113
    :cond_3
    iget-object v9, v1, Lnc1;->b0:Ljava/util/ArrayList;

    .line 114
    .line 115
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 116
    .line 117
    .line 118
    move-result v10

    .line 119
    const/4 v15, 0x0

    .line 120
    :goto_1
    if-ge v15, v10, :cond_a

    .line 121
    .line 122
    invoke-virtual {v9, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    move-result-object v16

    .line 126
    add-int/lit8 v15, v15, 0x1

    .line 127
    .line 128
    move-object/from16 v17, v13

    .line 129
    .line 130
    move-object/from16 v13, v16

    .line 131
    .line 132
    check-cast v13, Lci;

    .line 133
    .line 134
    iget-object v14, v13, Lci;->b:Ljava/util/ArrayList;

    .line 135
    .line 136
    iget v13, v13, Lci;->a:I

    .line 137
    .line 138
    move-object/from16 v18, v9

    .line 139
    .line 140
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    .line 141
    .line 142
    .line 143
    move-result v9

    .line 144
    if-ne v9, v12, :cond_5

    .line 145
    .line 146
    new-instance v9, Loc1;

    .line 147
    .line 148
    invoke-direct {v9, v13}, Loc1;-><init>(I)V

    .line 149
    .line 150
    .line 151
    invoke-interface {v2, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    .line 153
    .line 154
    move-result-object v9

    .line 155
    check-cast v9, Landroid/view/Surface;

    .line 156
    .line 157
    if-eqz v9, :cond_4

    .line 158
    .line 159
    invoke-static {v14}, Lfm;->w(Ljava/util/List;)Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object v13

    .line 163
    check-cast v13, Lmc1;

    .line 164
    .line 165
    iget v13, v13, Lmc1;->a:I

    .line 166
    .line 167
    new-instance v14, Lnu0;

    .line 168
    .line 169
    invoke-direct {v14, v13}, Lnu0;-><init>(I)V

    .line 170
    .line 171
    .line 172
    invoke-interface {v7, v14, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    :cond_4
    move-object/from16 v13, v17

    .line 176
    .line 177
    move-object/from16 v9, v18

    .line 178
    .line 179
    goto :goto_1

    .line 180
    :cond_5
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    .line 181
    .line 182
    .line 183
    move-result v9

    .line 184
    const/4 v12, 0x0

    .line 185
    :goto_2
    if-ge v12, v9, :cond_9

    .line 186
    .line 187
    invoke-virtual {v14, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object v19

    .line 191
    add-int/lit8 v12, v12, 0x1

    .line 192
    .line 193
    move/from16 v20, v9

    .line 194
    .line 195
    move-object/from16 v9, v19

    .line 196
    .line 197
    check-cast v9, Lmc1;

    .line 198
    .line 199
    invoke-virtual {v4, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    move-result-object v19

    .line 203
    if-eqz v19, :cond_8

    .line 204
    .line 205
    move-object/from16 v21, v4

    .line 206
    .line 207
    move-object/from16 v4, v19

    .line 208
    .line 209
    check-cast v4, Llc1;

    .line 210
    .line 211
    invoke-virtual {v8, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    .line 213
    .line 214
    move-result-object v4

    .line 215
    check-cast v4, Landroid/hardware/camera2/params/OutputConfiguration;

    .line 216
    .line 217
    if-eqz v4, :cond_6

    .line 218
    .line 219
    invoke-virtual {v4}, Landroid/hardware/camera2/params/OutputConfiguration;->getSurface()Landroid/view/Surface;

    .line 220
    .line 221
    .line 222
    move-result-object v4

    .line 223
    goto :goto_3

    .line 224
    :cond_6
    new-instance v4, Loc1;

    .line 225
    .line 226
    invoke-direct {v4, v13}, Loc1;-><init>(I)V

    .line 227
    .line 228
    .line 229
    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 230
    .line 231
    .line 232
    move-result-object v4

    .line 233
    check-cast v4, Landroid/view/Surface;

    .line 234
    .line 235
    :goto_3
    if-eqz v4, :cond_7

    .line 236
    .line 237
    iget v9, v9, Lmc1;->a:I

    .line 238
    .line 239
    move/from16 v19, v10

    .line 240
    .line 241
    new-instance v10, Lnu0;

    .line 242
    .line 243
    invoke-direct {v10, v9}, Lnu0;-><init>(I)V

    .line 244
    .line 245
    .line 246
    invoke-interface {v7, v10, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    .line 248
    .line 249
    move/from16 v10, v19

    .line 250
    .line 251
    :cond_7
    move/from16 v9, v20

    .line 252
    .line 253
    move-object/from16 v4, v21

    .line 254
    .line 255
    goto :goto_2

    .line 256
    :cond_8
    invoke-static {v11}, Lb5;->g(Ljava/lang/String;)V

    .line 257
    .line 258
    .line 259
    return-object v17

    .line 260
    :cond_9
    move-object/from16 v13, v17

    .line 261
    .line 262
    move-object/from16 v9, v18

    .line 263
    .line 264
    const/4 v12, 0x1

    .line 265
    goto/16 :goto_1

    .line 266
    .line 267
    :cond_a
    move-object/from16 v17, v13

    .line 268
    .line 269
    iget-object v4, v1, Lnc1;->X:Ljava/util/List;

    .line 270
    .line 271
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 272
    .line 273
    .line 274
    move-result-object v4

    .line 275
    move-object/from16 v9, v17

    .line 276
    .line 277
    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 278
    .line 279
    .line 280
    move-result v10

    .line 281
    if-eqz v10, :cond_23

    .line 282
    .line 283
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 284
    .line 285
    .line 286
    move-result-object v10

    .line 287
    check-cast v10, Llc1;

    .line 288
    .line 289
    iget-object v11, v10, Llc1;->l:Ljava/util/ArrayList;

    .line 290
    .line 291
    iget-object v12, v10, Llc1;->l:Ljava/util/ArrayList;

    .line 292
    .line 293
    iget-object v13, v10, Llc1;->k:Ljava/util/List;

    .line 294
    .line 295
    iget-object v14, v10, Llc1;->f:Lmo2;

    .line 296
    .line 297
    iget-object v15, v10, Llc1;->e:Ljava/lang/Integer;

    .line 298
    .line 299
    move-object/from16 v18, v4

    .line 300
    .line 301
    iget-object v4, v10, Llc1;->d:Ljava/lang/String;

    .line 302
    .line 303
    move-object/from16 v19, v12

    .line 304
    .line 305
    new-instance v12, Ljava/util/ArrayList;

    .line 306
    .line 307
    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 308
    .line 309
    .line 310
    move-object/from16 v25, v13

    .line 311
    .line 312
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 313
    .line 314
    .line 315
    move-result v13

    .line 316
    move-object/from16 v21, v14

    .line 317
    .line 318
    const/4 v14, 0x0

    .line 319
    :goto_5
    if-ge v14, v13, :cond_c

    .line 320
    .line 321
    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 322
    .line 323
    .line 324
    move-result-object v20

    .line 325
    add-int/lit8 v14, v14, 0x1

    .line 326
    .line 327
    move/from16 v22, v13

    .line 328
    .line 329
    move-object/from16 v13, v20

    .line 330
    .line 331
    check-cast v13, Lci;

    .line 332
    .line 333
    iget v13, v13, Lci;->a:I

    .line 334
    .line 335
    move/from16 v20, v14

    .line 336
    .line 337
    new-instance v14, Loc1;

    .line 338
    .line 339
    invoke-direct {v14, v13}, Loc1;-><init>(I)V

    .line 340
    .line 341
    .line 342
    invoke-interface {v2, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 343
    .line 344
    .line 345
    move-result-object v13

    .line 346
    check-cast v13, Landroid/view/Surface;

    .line 347
    .line 348
    if-eqz v13, :cond_b

    .line 349
    .line 350
    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 351
    .line 352
    .line 353
    :cond_b
    move/from16 v14, v20

    .line 354
    .line 355
    move/from16 v13, v22

    .line 356
    .line 357
    goto :goto_5

    .line 358
    :cond_c
    invoke-virtual {v8, v10}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 359
    .line 360
    .line 361
    move-result-object v13

    .line 362
    check-cast v13, Landroid/hardware/camera2/params/OutputConfiguration;

    .line 363
    .line 364
    const-string v14, "! Missing surfaces for "

    .line 365
    .line 366
    move-object/from16 v31, v8

    .line 367
    .line 368
    const-string v8, "Surfaces are not yet available for "

    .line 369
    .line 370
    if-eqz v13, :cond_11

    .line 371
    .line 372
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    .line 373
    .line 374
    .line 375
    move-result v4

    .line 376
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 377
    .line 378
    .line 379
    move-result v12

    .line 380
    if-ne v4, v12, :cond_e

    .line 381
    .line 382
    new-instance v4, Li3;

    .line 383
    .line 384
    invoke-direct {v4, v13}, Li3;-><init>(Landroid/hardware/camera2/params/OutputConfiguration;)V

    .line 385
    .line 386
    .line 387
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 388
    .line 389
    .line 390
    move-object/from16 v33, v7

    .line 391
    .line 392
    :cond_d
    :goto_6
    const/4 v15, 0x1

    .line 393
    goto/16 :goto_e

    .line 394
    .line 395
    :cond_e
    new-instance v0, Ljava/util/ArrayList;

    .line 396
    .line 397
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 398
    .line 399
    .line 400
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 401
    .line 402
    .line 403
    move-result v1

    .line 404
    const/4 v3, 0x0

    .line 405
    :cond_f
    :goto_7
    if-ge v3, v1, :cond_10

    .line 406
    .line 407
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 408
    .line 409
    .line 410
    move-result-object v4

    .line 411
    add-int/lit8 v3, v3, 0x1

    .line 412
    .line 413
    move-object v5, v4

    .line 414
    check-cast v5, Lci;

    .line 415
    .line 416
    iget v5, v5, Lci;->a:I

    .line 417
    .line 418
    new-instance v6, Loc1;

    .line 419
    .line 420
    invoke-direct {v6, v5}, Loc1;-><init>(I)V

    .line 421
    .line 422
    .line 423
    invoke-interface {v2, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 424
    .line 425
    .line 426
    move-result v5

    .line 427
    if-nez v5, :cond_f

    .line 428
    .line 429
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 430
    .line 431
    .line 432
    goto :goto_7

    .line 433
    :cond_10
    invoke-static {v8, v10, v14, v0}, Lb5;->k(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 434
    .line 435
    .line 436
    return-object v17

    .line 437
    :cond_11
    const-string v13, "Failed to create AndroidOutputConfiguration for "

    .line 438
    .line 439
    move-object/from16 v32, v12

    .line 440
    .line 441
    const-string v12, "CXCP"

    .line 442
    .line 443
    const/16 v20, -0x1

    .line 444
    .line 445
    if-eqz v21, :cond_16

    .line 446
    .line 447
    move-object/from16 v22, v15

    .line 448
    .line 449
    invoke-virtual/range {v32 .. v32}, Ljava/util/ArrayList;->size()I

    .line 450
    .line 451
    .line 452
    move-result v15

    .line 453
    move-object/from16 v33, v7

    .line 454
    .line 455
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 456
    .line 457
    .line 458
    move-result v7

    .line 459
    if-eq v15, v7, :cond_17

    .line 460
    .line 461
    iget-object v7, v10, Llc1;->b:Landroid/util/Size;

    .line 462
    .line 463
    iget-object v8, v10, Llc1;->g:Lxu0;

    .line 464
    .line 465
    iget-object v14, v10, Llc1;->h:Lwu0;

    .line 466
    .line 467
    iget-object v15, v10, Llc1;->i:Lyu0;

    .line 468
    .line 469
    move-object/from16 v26, v7

    .line 470
    .line 471
    invoke-virtual/range {v19 .. v19}, Ljava/util/ArrayList;->size()I

    .line 472
    .line 473
    .line 474
    move-result v7

    .line 475
    move-object/from16 v23, v8

    .line 476
    .line 477
    const/4 v8, 0x1

    .line 478
    if-le v7, v8, :cond_12

    .line 479
    .line 480
    const/16 v27, 0x1

    .line 481
    .line 482
    goto :goto_8

    .line 483
    :cond_12
    const/16 v27, 0x0

    .line 484
    .line 485
    :goto_8
    if-eqz v22, :cond_13

    .line 486
    .line 487
    invoke-virtual/range {v22 .. v22}, Ljava/lang/Integer;->intValue()I

    .line 488
    .line 489
    .line 490
    move-result v20

    .line 491
    :cond_13
    move/from16 v28, v20

    .line 492
    .line 493
    invoke-static {v4, v3}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 494
    .line 495
    .line 496
    move-result v7

    .line 497
    if-nez v7, :cond_14

    .line 498
    .line 499
    move-object/from16 v29, v4

    .line 500
    .line 501
    goto :goto_9

    .line 502
    :cond_14
    move-object/from16 v29, v17

    .line 503
    .line 504
    :goto_9
    const/16 v20, 0x0

    .line 505
    .line 506
    const/16 v30, 0x2

    .line 507
    .line 508
    const/16 v19, 0x0

    .line 509
    .line 510
    move-object/from16 v24, v15

    .line 511
    .line 512
    move-object/from16 v22, v23

    .line 513
    .line 514
    move-object/from16 v23, v14

    .line 515
    .line 516
    invoke-static/range {v19 .. v30}, Lbj2;->i(Landroid/view/Surface;Ljava/lang/Integer;Lmo2;Lxu0;Lwu0;Lyu0;Ljava/util/List;Landroid/util/Size;ZILjava/lang/String;I)Li3;

    .line 517
    .line 518
    .line 519
    move-result-object v4

    .line 520
    if-nez v4, :cond_15

    .line 521
    .line 522
    new-instance v4, Ljava/lang/StringBuilder;

    .line 523
    .line 524
    invoke-direct {v4, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 525
    .line 526
    .line 527
    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 528
    .line 529
    .line 530
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 531
    .line 532
    .line 533
    move-result-object v4

    .line 534
    invoke-static {v12, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 535
    .line 536
    .line 537
    goto/16 :goto_6

    .line 538
    .line 539
    :cond_15
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 540
    .line 541
    .line 542
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 543
    .line 544
    .line 545
    move-result v7

    .line 546
    const/4 v8, 0x0

    .line 547
    :goto_a
    if-ge v8, v7, :cond_d

    .line 548
    .line 549
    invoke-virtual {v11, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 550
    .line 551
    .line 552
    move-result-object v10

    .line 553
    add-int/lit8 v8, v8, 0x1

    .line 554
    .line 555
    check-cast v10, Lci;

    .line 556
    .line 557
    iget v10, v10, Lci;->a:I

    .line 558
    .line 559
    new-instance v12, Loc1;

    .line 560
    .line 561
    invoke-direct {v12, v10}, Loc1;-><init>(I)V

    .line 562
    .line 563
    .line 564
    invoke-interface {v6, v12, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 565
    .line 566
    .line 567
    goto :goto_a

    .line 568
    :cond_16
    move-object/from16 v33, v7

    .line 569
    .line 570
    move-object/from16 v22, v15

    .line 571
    .line 572
    :cond_17
    invoke-virtual/range {v32 .. v32}, Ljava/util/ArrayList;->size()I

    .line 573
    .line 574
    .line 575
    move-result v7

    .line 576
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 577
    .line 578
    .line 579
    move-result v15

    .line 580
    if-ne v7, v15, :cond_20

    .line 581
    .line 582
    invoke-static/range {v32 .. v32}, Lfm;->l(Ljava/util/List;)Ljava/lang/Object;

    .line 583
    .line 584
    .line 585
    move-result-object v7

    .line 586
    check-cast v7, Landroid/view/Surface;

    .line 587
    .line 588
    iget-object v8, v10, Llc1;->g:Lxu0;

    .line 589
    .line 590
    iget-object v14, v10, Llc1;->h:Lwu0;

    .line 591
    .line 592
    iget-object v15, v10, Llc1;->i:Lyu0;

    .line 593
    .line 594
    move-object/from16 v21, v7

    .line 595
    .line 596
    iget-object v7, v10, Llc1;->b:Landroid/util/Size;

    .line 597
    .line 598
    move-object/from16 v26, v7

    .line 599
    .line 600
    invoke-virtual/range {v19 .. v19}, Ljava/util/ArrayList;->size()I

    .line 601
    .line 602
    .line 603
    move-result v7

    .line 604
    move-object/from16 v24, v15

    .line 605
    .line 606
    const/4 v15, 0x1

    .line 607
    if-le v7, v15, :cond_18

    .line 608
    .line 609
    move/from16 v27, v15

    .line 610
    .line 611
    goto :goto_b

    .line 612
    :cond_18
    const/16 v27, 0x0

    .line 613
    .line 614
    :goto_b
    if-eqz v22, :cond_19

    .line 615
    .line 616
    invoke-virtual/range {v22 .. v22}, Ljava/lang/Integer;->intValue()I

    .line 617
    .line 618
    .line 619
    move-result v20

    .line 620
    :cond_19
    move/from16 v28, v20

    .line 621
    .line 622
    invoke-static {v4, v3}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 623
    .line 624
    .line 625
    move-result v7

    .line 626
    if-nez v7, :cond_1a

    .line 627
    .line 628
    move-object/from16 v29, v4

    .line 629
    .line 630
    goto :goto_c

    .line 631
    :cond_1a
    move-object/from16 v29, v17

    .line 632
    .line 633
    :goto_c
    const/16 v30, 0x6

    .line 634
    .line 635
    const/16 v20, 0x0

    .line 636
    .line 637
    move-object/from16 v19, v21

    .line 638
    .line 639
    const/16 v21, 0x0

    .line 640
    .line 641
    move-object/from16 v22, v8

    .line 642
    .line 643
    move-object/from16 v23, v14

    .line 644
    .line 645
    invoke-static/range {v19 .. v30}, Lbj2;->i(Landroid/view/Surface;Ljava/lang/Integer;Lmo2;Lxu0;Lwu0;Lyu0;Ljava/util/List;Landroid/util/Size;ZILjava/lang/String;I)Li3;

    .line 646
    .line 647
    .line 648
    move-result-object v4

    .line 649
    if-nez v4, :cond_1b

    .line 650
    .line 651
    new-instance v4, Ljava/lang/StringBuilder;

    .line 652
    .line 653
    invoke-direct {v4, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 654
    .line 655
    .line 656
    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 657
    .line 658
    .line 659
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 660
    .line 661
    .line 662
    move-result-object v4

    .line 663
    invoke-static {v12, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 664
    .line 665
    .line 666
    goto :goto_e

    .line 667
    :cond_1b
    invoke-static/range {v32 .. v32}, Lfm;->j(Ljava/lang/Iterable;)Ljava/util/List;

    .line 668
    .line 669
    .line 670
    move-result-object v7

    .line 671
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 672
    .line 673
    .line 674
    move-result-object v7

    .line 675
    :goto_d
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 676
    .line 677
    .line 678
    move-result v8

    .line 679
    if-eqz v8, :cond_1c

    .line 680
    .line 681
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 682
    .line 683
    .line 684
    move-result-object v8

    .line 685
    check-cast v8, Landroid/view/Surface;

    .line 686
    .line 687
    invoke-virtual {v4, v8}, Li3;->a(Landroid/view/Surface;)V

    .line 688
    .line 689
    .line 690
    goto :goto_d

    .line 691
    :cond_1c
    iget-object v7, v0, Lbf;->e:Lbi;

    .line 692
    .line 693
    if-eqz v7, :cond_1f

    .line 694
    .line 695
    iget-object v8, v1, Lnc1;->W:Ljava/util/LinkedHashMap;

    .line 696
    .line 697
    invoke-virtual {v8, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 698
    .line 699
    .line 700
    move-result-object v7

    .line 701
    check-cast v7, Lci;

    .line 702
    .line 703
    if-eqz v7, :cond_1e

    .line 704
    .line 705
    if-nez v9, :cond_1d

    .line 706
    .line 707
    invoke-virtual {v11, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 708
    .line 709
    .line 710
    move-result v7

    .line 711
    if-eqz v7, :cond_1d

    .line 712
    .line 713
    move-object v9, v4

    .line 714
    :goto_e
    move-object/from16 v4, v18

    .line 715
    .line 716
    move-object/from16 v8, v31

    .line 717
    .line 718
    move-object/from16 v7, v33

    .line 719
    .line 720
    goto/16 :goto_4

    .line 721
    .line 722
    :cond_1d
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 723
    .line 724
    .line 725
    goto :goto_e

    .line 726
    :cond_1e
    const-string v0, "Postview Stream in StreamGraph cannot be null for reprocessing request"

    .line 727
    .line 728
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 729
    .line 730
    .line 731
    return-object v17

    .line 732
    :cond_1f
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 733
    .line 734
    .line 735
    goto :goto_e

    .line 736
    :cond_20
    new-instance v0, Ljava/util/ArrayList;

    .line 737
    .line 738
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 739
    .line 740
    .line 741
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 742
    .line 743
    .line 744
    move-result v1

    .line 745
    const/4 v3, 0x0

    .line 746
    :cond_21
    :goto_f
    if-ge v3, v1, :cond_22

    .line 747
    .line 748
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 749
    .line 750
    .line 751
    move-result-object v4

    .line 752
    add-int/lit8 v3, v3, 0x1

    .line 753
    .line 754
    move-object v5, v4

    .line 755
    check-cast v5, Lci;

    .line 756
    .line 757
    iget v5, v5, Lci;->a:I

    .line 758
    .line 759
    new-instance v6, Loc1;

    .line 760
    .line 761
    invoke-direct {v6, v5}, Loc1;-><init>(I)V

    .line 762
    .line 763
    .line 764
    invoke-interface {v2, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 765
    .line 766
    .line 767
    move-result v5

    .line 768
    if-nez v5, :cond_21

    .line 769
    .line 770
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 771
    .line 772
    .line 773
    goto :goto_f

    .line 774
    :cond_22
    invoke-static {v8, v10, v14, v0}, Lb5;->k(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 775
    .line 776
    .line 777
    return-object v17

    .line 778
    :cond_23
    move-object/from16 v33, v7

    .line 779
    .line 780
    new-instance v0, Lju0;

    .line 781
    .line 782
    move-object/from16 v1, v33

    .line 783
    .line 784
    invoke-direct {v0, v5, v6, v9, v1}, Lju0;-><init>(Ljava/util/ArrayList;Ljava/util/LinkedHashMap;Li3;Ljava/util/LinkedHashMap;)V

    .line 785
    .line 786
    .line 787
    return-object v0
.end method

.method public static final b(Ljava/util/Map;Lnc1;)Luo0;
    .locals 10

    .line 1
    new-instance v0, Luo0;

    .line 2
    .line 3
    invoke-direct {v0}, Luo0;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object p1, p1, Lnc1;->b0:Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    const/4 v2, 0x0

    .line 13
    move v3, v2

    .line 14
    :cond_0
    :goto_0
    if-ge v3, v1, :cond_2

    .line 15
    .line 16
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v4

    .line 20
    add-int/lit8 v3, v3, 0x1

    .line 21
    .line 22
    check-cast v4, Lci;

    .line 23
    .line 24
    iget v5, v4, Lci;->a:I

    .line 25
    .line 26
    new-instance v6, Loc1;

    .line 27
    .line 28
    invoke-direct {v6, v5}, Loc1;-><init>(I)V

    .line 29
    .line 30
    .line 31
    invoke-interface {p0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v5

    .line 35
    check-cast v5, Landroid/view/Surface;

    .line 36
    .line 37
    if-nez v5, :cond_1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_1
    iget-object v4, v4, Lci;->b:Ljava/util/ArrayList;

    .line 41
    .line 42
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 43
    .line 44
    .line 45
    move-result v6

    .line 46
    move v7, v2

    .line 47
    :goto_1
    if-ge v7, v6, :cond_0

    .line 48
    .line 49
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v8

    .line 53
    add-int/lit8 v7, v7, 0x1

    .line 54
    .line 55
    check-cast v8, Lmc1;

    .line 56
    .line 57
    iget v8, v8, Lmc1;->a:I

    .line 58
    .line 59
    new-instance v9, Lnu0;

    .line 60
    .line 61
    invoke-direct {v9, v8}, Lnu0;-><init>(I)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v0, v9, v5}, Luo0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_2
    invoke-virtual {v0}, Luo0;->b()Luo0;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    return-object p0
.end method
