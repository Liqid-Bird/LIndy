.class public final Lsj1;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ll90;


# instance fields
.field public Z:I

.field public final synthetic a0:Ljava/util/LinkedHashSet;

.field public final synthetic b0:Z

.field public final synthetic c0:Ltj1;


# direct methods
.method public constructor <init>(Ljava/util/LinkedHashSet;ZLtj1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lsj1;->a0:Ljava/util/LinkedHashSet;

    .line 2
    .line 3
    iput-boolean p2, p0, Lsj1;->b0:Z

    .line 4
    .line 5
    iput-object p3, p0, Lsj1;->c0:Ltj1;

    .line 6
    .line 7
    const/4 p1, 0x1

    .line 8
    invoke-direct {p0, p1, p4}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lsj1;->i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lsj1;

    .line 8
    .line 9
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lsj1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    .line 1
    new-instance v0, Lsj1;

    .line 2
    .line 3
    iget-boolean v1, p0, Lsj1;->b0:Z

    .line 4
    .line 5
    iget-object v2, p0, Lsj1;->c0:Ltj1;

    .line 6
    .line 7
    iget-object p0, p0, Lsj1;->a0:Ljava/util/LinkedHashSet;

    .line 8
    .line 9
    invoke-direct {v0, p0, v1, v2, p1}, Lsj1;-><init>(Ljava/util/LinkedHashSet;ZLtj1;Lkotlin/coroutines/Continuation;)V

    .line 10
    .line 11
    .line 12
    return-object v0
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lsj1;->c0:Ltj1;

    .line 4
    .line 5
    iget-object v2, v1, Ltj1;->k:Ljava/util/LinkedHashMap;

    .line 6
    .line 7
    const-string v3, "CXCP"

    .line 8
    .line 9
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v4

    .line 13
    iget v5, v0, Lsj1;->Z:I

    .line 14
    .line 15
    const/4 v6, 0x0

    .line 16
    const/4 v10, 0x1

    .line 17
    if-eqz v5, :cond_1

    .line 18
    .line 19
    if-ne v5, v10, :cond_0

    .line 20
    .line 21
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    return-object p1

    .line 25
    :cond_0
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 26
    .line 27
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    return-object v6

    .line 31
    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    invoke-static {v3}, Lnf2;->e(Ljava/lang/String;)Z

    .line 35
    .line 36
    .line 37
    move-result v5

    .line 38
    if-eqz v5, :cond_2

    .line 39
    .line 40
    const-string v5, "UseCaseCameraRequestControlImpl: Building SessionConfig..."

    .line 41
    .line 42
    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    .line 44
    .line 45
    :cond_2
    new-instance v5, Ld61;

    .line 46
    .line 47
    iget-object v7, v0, Lsj1;->a0:Ljava/util/LinkedHashSet;

    .line 48
    .line 49
    iget-boolean v8, v0, Lsj1;->b0:Z

    .line 50
    .line 51
    invoke-direct {v5, v7, v8}, Ld61;-><init>(Ljava/util/Collection;Z)V

    .line 52
    .line 53
    .line 54
    iget-object v7, v5, Ld61;->e:Lcf1;

    .line 55
    .line 56
    invoke-virtual {v7}, Lcf1;->getValue()Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v7

    .line 60
    check-cast v7, Lz51;

    .line 61
    .line 62
    invoke-virtual {v7}, Lz51;->c()Z

    .line 63
    .line 64
    .line 65
    move-result v7

    .line 66
    if-eqz v7, :cond_3

    .line 67
    .line 68
    iget-object v5, v5, Ld61;->f:Lcf1;

    .line 69
    .line 70
    invoke-virtual {v5}, Lcf1;->getValue()Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v5

    .line 74
    move-object v6, v5

    .line 75
    check-cast v6, Lb61;

    .line 76
    .line 77
    :cond_3
    if-nez v6, :cond_6

    .line 78
    .line 79
    invoke-static {v3}, Lnf2;->e(Ljava/lang/String;)Z

    .line 80
    .line 81
    .line 82
    move-result v5

    .line 83
    if-eqz v5, :cond_4

    .line 84
    .line 85
    const-string v5, "Using default SessionConfig"

    .line 86
    .line 87
    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    .line 89
    .line 90
    :cond_4
    new-instance v5, Ljava/util/LinkedHashSet;

    .line 91
    .line 92
    invoke-direct {v5}, Ljava/util/LinkedHashSet;-><init>()V

    .line 93
    .line 94
    .line 95
    new-instance v6, Ljava/util/HashSet;

    .line 96
    .line 97
    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 98
    .line 99
    .line 100
    invoke-static {}, Lzr0;->o()Lzr0;

    .line 101
    .line 102
    .line 103
    move-result-object v7

    .line 104
    new-instance v8, Ljava/util/ArrayList;

    .line 105
    .line 106
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 107
    .line 108
    .line 109
    invoke-static {}, Lcs0;->a()Lcs0;

    .line 110
    .line 111
    .line 112
    move-result-object v9

    .line 113
    new-instance v11, Ljava/util/ArrayList;

    .line 114
    .line 115
    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 116
    .line 117
    .line 118
    new-instance v12, Ljava/util/ArrayList;

    .line 119
    .line 120
    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 121
    .line 122
    .line 123
    new-instance v13, Ljava/util/ArrayList;

    .line 124
    .line 125
    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 126
    .line 127
    .line 128
    new-instance v14, Lb61;

    .line 129
    .line 130
    new-instance v15, Ljava/util/ArrayList;

    .line 131
    .line 132
    invoke-direct {v15, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 133
    .line 134
    .line 135
    new-instance v5, Ljava/util/ArrayList;

    .line 136
    .line 137
    invoke-direct {v5, v11}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 138
    .line 139
    .line 140
    new-instance v11, Ljava/util/ArrayList;

    .line 141
    .line 142
    invoke-direct {v11, v12}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 143
    .line 144
    .line 145
    new-instance v12, Ljava/util/ArrayList;

    .line 146
    .line 147
    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 148
    .line 149
    .line 150
    new-instance v19, Lkj;

    .line 151
    .line 152
    new-instance v13, Ljava/util/ArrayList;

    .line 153
    .line 154
    invoke-direct {v13, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 155
    .line 156
    .line 157
    invoke-static {v7}, Lhu0;->a(Lio;)Lhu0;

    .line 158
    .line 159
    .line 160
    move-result-object v6

    .line 161
    move-object/from16 v17, v11

    .line 162
    .line 163
    new-instance v11, Ljava/util/ArrayList;

    .line 164
    .line 165
    invoke-direct {v11, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 166
    .line 167
    .line 168
    sget-object v7, Lgf1;->b:Lgf1;

    .line 169
    .line 170
    new-instance v7, Landroid/util/ArrayMap;

    .line 171
    .line 172
    invoke-direct {v7}, Landroid/util/ArrayMap;-><init>()V

    .line 173
    .line 174
    .line 175
    iget-object v8, v9, Lgf1;->a:Landroid/util/ArrayMap;

    .line 176
    .line 177
    invoke-virtual {v8}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 178
    .line 179
    .line 180
    move-result-object v9

    .line 181
    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 182
    .line 183
    .line 184
    move-result-object v9

    .line 185
    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 186
    .line 187
    .line 188
    move-result v16

    .line 189
    if-eqz v16, :cond_5

    .line 190
    .line 191
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    move-result-object v16

    .line 195
    move-object/from16 v10, v16

    .line 196
    .line 197
    check-cast v10, Ljava/lang/String;

    .line 198
    .line 199
    move-object/from16 v16, v5

    .line 200
    .line 201
    invoke-virtual {v8, v10}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    .line 203
    .line 204
    move-result-object v5

    .line 205
    invoke-virtual {v7, v10, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    .line 207
    .line 208
    move-object/from16 v5, v16

    .line 209
    .line 210
    const/4 v10, 0x1

    .line 211
    goto :goto_0

    .line 212
    :cond_5
    move-object/from16 v16, v5

    .line 213
    .line 214
    new-instance v5, Lgf1;

    .line 215
    .line 216
    invoke-direct {v5, v7}, Lgf1;-><init>(Landroid/util/ArrayMap;)V

    .line 217
    .line 218
    .line 219
    move-object v9, v6

    .line 220
    move-object/from16 v18, v12

    .line 221
    .line 222
    move-object v8, v13

    .line 223
    move-object/from16 v7, v19

    .line 224
    .line 225
    const/4 v10, 0x1

    .line 226
    move-object v12, v5

    .line 227
    invoke-direct/range {v7 .. v12}, Lkj;-><init>(Ljava/util/ArrayList;Lhu0;ILjava/util/ArrayList;Lgf1;)V

    .line 228
    .line 229
    .line 230
    const/16 v20, 0x0

    .line 231
    .line 232
    const/16 v21, 0x0

    .line 233
    .line 234
    const/16 v22, 0x0

    .line 235
    .line 236
    const/16 v23, 0x0

    .line 237
    .line 238
    invoke-direct/range {v14 .. v23}, Lb61;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Lkj;Lx51;Landroid/hardware/camera2/params/InputConfiguration;ILf8;)V

    .line 239
    .line 240
    .line 241
    move-object v6, v14

    .line 242
    :cond_6
    iget-object v5, v6, Lb61;->g:Lkj;

    .line 243
    .line 244
    invoke-static {v3}, Lnf2;->e(Ljava/lang/String;)Z

    .line 245
    .line 246
    .line 247
    move-result v6

    .line 248
    if-eqz v6, :cond_7

    .line 249
    .line 250
    const-string v6, "UseCaseCameraRequestControlImpl: SessionConfig built. Updating state..."

    .line 251
    .line 252
    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    .line 254
    .line 255
    :cond_7
    sget-object v6, Ljj1;->SESSION_CONFIG:Ljj1;

    .line 256
    .line 257
    sget-object v7, Ltj1;->l:Lzm;

    .line 258
    .line 259
    iget-object v7, v1, Ltj1;->e:Lnk1;

    .line 260
    .line 261
    iget-object v7, v7, Lnk1;->d:Lmk1;

    .line 262
    .line 263
    new-instance v8, Lmj1;

    .line 264
    .line 265
    new-instance v9, Lv21;

    .line 266
    .line 267
    invoke-direct {v9}, Lv21;-><init>()V

    .line 268
    .line 269
    .line 270
    invoke-virtual {v5}, Lkj;->a()Landroid/util/Range;

    .line 271
    .line 272
    .line 273
    move-result-object v11

    .line 274
    sget-object v12, Lh8;->h:Landroid/util/Range;

    .line 275
    .line 276
    invoke-virtual {v11, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 277
    .line 278
    .line 279
    move-result v11

    .line 280
    if-nez v11, :cond_8

    .line 281
    .line 282
    sget-object v11, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 283
    .line 284
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 285
    .line 286
    .line 287
    invoke-virtual {v5}, Lkj;->a()Landroid/util/Range;

    .line 288
    .line 289
    .line 290
    move-result-object v12

    .line 291
    invoke-static {v11}, Lvw1;->a(Landroid/hardware/camera2/CaptureRequest$Key;)Lf7;

    .line 292
    .line 293
    .line 294
    move-result-object v11

    .line 295
    iget-object v13, v9, Lv21;->W:Ljava/lang/Object;

    .line 296
    .line 297
    check-cast v13, Lzr0;

    .line 298
    .line 299
    invoke-virtual {v13, v11, v12}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 300
    .line 301
    .line 302
    :cond_8
    iget-object v11, v5, Lkj;->b:Lhu0;

    .line 303
    .line 304
    invoke-virtual {v9, v11}, Lv21;->z(Lio;)V

    .line 305
    .line 306
    .line 307
    iget-object v11, v5, Lkj;->e:Lgf1;

    .line 308
    .line 309
    new-instance v12, Ljava/util/LinkedHashMap;

    .line 310
    .line 311
    invoke-direct {v12}, Ljava/util/LinkedHashMap;-><init>()V

    .line 312
    .line 313
    .line 314
    iget-object v11, v11, Lgf1;->a:Landroid/util/ArrayMap;

    .line 315
    .line 316
    invoke-virtual {v11}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 317
    .line 318
    .line 319
    move-result-object v13

    .line 320
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 321
    .line 322
    .line 323
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 324
    .line 325
    .line 326
    move-result-object v13

    .line 327
    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    .line 328
    .line 329
    .line 330
    move-result v14

    .line 331
    if-eqz v14, :cond_9

    .line 332
    .line 333
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 334
    .line 335
    .line 336
    move-result-object v14

    .line 337
    check-cast v14, Ljava/lang/String;

    .line 338
    .line 339
    invoke-virtual {v11, v14}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    .line 341
    .line 342
    move-result-object v15

    .line 343
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 344
    .line 345
    .line 346
    invoke-interface {v12, v14, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    .line 348
    .line 349
    goto :goto_1

    .line 350
    :cond_9
    new-instance v11, Ljava/util/LinkedHashMap;

    .line 351
    .line 352
    invoke-direct {v11, v12}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 353
    .line 354
    .line 355
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 356
    .line 357
    .line 358
    iget-object v12, v5, Lkj;->d:Ljava/util/List;

    .line 359
    .line 360
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 361
    .line 362
    .line 363
    new-instance v13, Lpd;

    .line 364
    .line 365
    invoke-direct {v13}, Lpd;-><init>()V

    .line 366
    .line 367
    .line 368
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 369
    .line 370
    .line 371
    move-result-object v12

    .line 372
    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    .line 373
    .line 374
    .line 375
    move-result v14

    .line 376
    if-eqz v14, :cond_b

    .line 377
    .line 378
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 379
    .line 380
    .line 381
    move-result-object v14

    .line 382
    check-cast v14, Lqd;

    .line 383
    .line 384
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 385
    .line 386
    .line 387
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 388
    .line 389
    .line 390
    iget-object v15, v13, Lpd;->X:Ljava/util/Map;

    .line 391
    .line 392
    invoke-interface {v15, v14}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 393
    .line 394
    .line 395
    move-result v15

    .line 396
    if-nez v15, :cond_a

    .line 397
    .line 398
    iget-object v15, v13, Lpd;->V:Ljava/util/LinkedHashMap;

    .line 399
    .line 400
    monitor-enter v15

    .line 401
    move/from16 v18, v10

    .line 402
    .line 403
    :try_start_0
    iget-object v10, v13, Lpd;->V:Ljava/util/LinkedHashMap;

    .line 404
    .line 405
    invoke-interface {v10, v14, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    .line 407
    .line 408
    iget-object v10, v13, Lpd;->V:Ljava/util/LinkedHashMap;

    .line 409
    .line 410
    invoke-static {v10}, Lbp0;->f(Ljava/util/LinkedHashMap;)Ljava/util/Map;

    .line 411
    .line 412
    .line 413
    move-result-object v10

    .line 414
    iput-object v10, v13, Lpd;->X:Ljava/util/Map;

    .line 415
    .line 416
    sget-object v10, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 417
    .line 418
    monitor-exit v15

    .line 419
    move/from16 v10, v18

    .line 420
    .line 421
    goto :goto_2

    .line 422
    :catchall_0
    move-exception v0

    .line 423
    monitor-exit v15

    .line 424
    throw v0

    .line 425
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    .line 426
    .line 427
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 428
    .line 429
    .line 430
    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 431
    .line 432
    .line 433
    const-string v1, " was already registered!"

    .line 434
    .line 435
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 436
    .line 437
    .line 438
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 439
    .line 440
    .line 441
    move-result-object v0

    .line 442
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 443
    .line 444
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 445
    .line 446
    .line 447
    move-result-object v0

    .line 448
    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 449
    .line 450
    .line 451
    throw v1

    .line 452
    :cond_b
    move/from16 v18, v10

    .line 453
    .line 454
    const/4 v7, 0x1

    .line 455
    new-array v7, v7, [Ld11;

    .line 456
    .line 457
    const/4 v10, 0x0

    .line 458
    aput-object v13, v7, v10

    .line 459
    .line 460
    new-instance v12, Ljava/util/LinkedHashSet;

    .line 461
    .line 462
    invoke-static/range {v18 .. v18}, Lbp0;->b(I)I

    .line 463
    .line 464
    .line 465
    move-result v13

    .line 466
    invoke-direct {v12, v13}, Ljava/util/LinkedHashSet;-><init>(I)V

    .line 467
    .line 468
    .line 469
    aget-object v7, v7, v10

    .line 470
    .line 471
    invoke-interface {v12, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 472
    .line 473
    .line 474
    iget v7, v5, Lkj;->c:I

    .line 475
    .line 476
    new-instance v10, Ln11;

    .line 477
    .line 478
    invoke-direct {v10, v7}, Ln11;-><init>(I)V

    .line 479
    .line 480
    .line 481
    invoke-direct {v8, v9, v11, v12, v10}, Lmj1;-><init>(Lv21;Ljava/util/Map;Ljava/util/Set;Ln11;)V

    .line 482
    .line 483
    .line 484
    invoke-interface {v2, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 485
    .line 486
    .line 487
    iget-object v6, v1, Ltj1;->c:Lgk1;

    .line 488
    .line 489
    iget-object v5, v5, Lkj;->a:Ljava/util/ArrayList;

    .line 490
    .line 491
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 492
    .line 493
    .line 494
    move-result-object v5

    .line 495
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 496
    .line 497
    .line 498
    invoke-virtual {v6, v5}, Lgk1;->b(Ljava/util/List;)Ljava/util/LinkedHashSet;

    .line 499
    .line 500
    .line 501
    move-result-object v5

    .line 502
    invoke-static {v3}, Lnf2;->e(Ljava/lang/String;)Z

    .line 503
    .line 504
    .line 505
    move-result v6

    .line 506
    if-eqz v6, :cond_c

    .line 507
    .line 508
    const-string v6, "UseCaseCameraRequestControlImpl: State update processing."

    .line 509
    .line 510
    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    .line 512
    .line 513
    :cond_c
    invoke-static {v2}, Ltj1;->m(Ljava/util/LinkedHashMap;)Lmj1;

    .line 514
    .line 515
    .line 516
    move-result-object v2

    .line 517
    move/from16 v10, v18

    .line 518
    .line 519
    iput v10, v0, Lsj1;->Z:I

    .line 520
    .line 521
    invoke-virtual {v1, v2, v5, v0}, Ltj1;->p(Lmj1;Ljava/util/LinkedHashSet;Lap;)Ljava/lang/Object;

    .line 522
    .line 523
    .line 524
    move-result-object v0

    .line 525
    if-ne v0, v4, :cond_d

    .line 526
    .line 527
    return-object v4

    .line 528
    :cond_d
    return-object v0
.end method
