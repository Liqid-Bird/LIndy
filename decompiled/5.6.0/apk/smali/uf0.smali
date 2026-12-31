.class public final synthetic Luf0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Li9;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Lwf0;


# direct methods
.method public synthetic constructor <init>(Lwf0;I)V
    .locals 0

    .line 1
    iput p2, p0, Luf0;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Luf0;->W:Lwf0;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;Lao;)V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    iget v2, v0, Luf0;->V:I

    .line 6
    .line 7
    const-string v3, "android.permission.CAMERA"

    .line 8
    .line 9
    const-string v4, "image/*"

    .line 10
    .line 11
    const-string v5, "video/*"

    .line 12
    .line 13
    const-string v6, "android.intent.extra.ALLOW_MULTIPLE"

    .line 14
    .line 15
    const-string v7, "android.intent.action.GET_CONTENT"

    .line 16
    .line 17
    sget-object v8, Lo1;->a:Lo1;

    .line 18
    .line 19
    const/16 v9, 0x1e

    .line 20
    .line 21
    const/16 v10, 0x21

    .line 22
    .line 23
    const-string v13, "image_picker plugin requires a foreground activity."

    .line 24
    .line 25
    const-string v14, "no_activity"

    .line 26
    .line 27
    const/4 v15, 0x1

    .line 28
    const/4 v12, 0x0

    .line 29
    iget-object v0, v0, Luf0;->W:Lwf0;

    .line 30
    .line 31
    const/4 v11, 0x0

    .line 32
    packed-switch v2, :pswitch_data_0

    .line 33
    .line 34
    .line 35
    :try_start_0
    check-cast v0, Lhg0;

    .line 36
    .line 37
    invoke-virtual {v0}, Lhg0;->a()Lva;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    invoke-static {v0}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 42
    .line 43
    .line 44
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    goto :goto_0

    .line 46
    :catchall_0
    move-exception v0

    .line 47
    instance-of v2, v0, Le50;

    .line 48
    .line 49
    if-eqz v2, :cond_0

    .line 50
    .line 51
    check-cast v0, Le50;

    .line 52
    .line 53
    iget-object v2, v0, Le50;->V:Ljava/lang/String;

    .line 54
    .line 55
    iget-object v0, v0, Le50;->W:Ljava/lang/String;

    .line 56
    .line 57
    filled-new-array {v2, v0, v12}, [Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    invoke-static {v0}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    goto :goto_0

    .line 66
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 67
    .line 68
    .line 69
    move-result-object v2

    .line 70
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v3

    .line 78
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 79
    .line 80
    .line 81
    move-result-object v4

    .line 82
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    new-instance v5, Ljava/lang/StringBuilder;

    .line 87
    .line 88
    const-string v6, "Cause: "

    .line 89
    .line 90
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    const-string v4, ", Stacktrace: "

    .line 97
    .line 98
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    .line 100
    .line 101
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    filled-new-array {v2, v3, v0}, [Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v0

    .line 112
    invoke-static {v0}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 113
    .line 114
    .line 115
    move-result-object v0

    .line 116
    :goto_0
    invoke-virtual {v1, v0}, Lao;->p(Ljava/lang/Object;)V

    .line 117
    .line 118
    .line 119
    return-void

    .line 120
    :pswitch_0
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 121
    .line 122
    .line 123
    move-object/from16 v2, p1

    .line 124
    .line 125
    check-cast v2, Ljava/util/List;

    .line 126
    .line 127
    invoke-interface {v2, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 128
    .line 129
    .line 130
    move-result-object v3

    .line 131
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 132
    .line 133
    .line 134
    check-cast v3, Lmp0;

    .line 135
    .line 136
    invoke-interface {v2, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object v2

    .line 140
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 141
    .line 142
    .line 143
    check-cast v2, Lua0;

    .line 144
    .line 145
    new-instance v15, Lw20;

    .line 146
    .line 147
    const/16 v11, 0x9

    .line 148
    .line 149
    invoke-direct {v15, v11, v1}, Lw20;-><init>(ILao;)V

    .line 150
    .line 151
    .line 152
    check-cast v0, Lhg0;

    .line 153
    .line 154
    iget-object v0, v0, Lhg0;->W:Ldh1;

    .line 155
    .line 156
    if-eqz v0, :cond_2

    .line 157
    .line 158
    iget-object v1, v0, Ldh1;->c:Ljava/lang/Object;

    .line 159
    .line 160
    check-cast v1, Lm40;

    .line 161
    .line 162
    if-nez v1, :cond_1

    .line 163
    .line 164
    goto :goto_1

    .line 165
    :cond_1
    iget-object v0, v0, Ldh1;->d:Ljava/lang/Object;

    .line 166
    .line 167
    check-cast v0, Leg0;

    .line 168
    .line 169
    goto :goto_2

    .line 170
    :cond_2
    :goto_1
    move-object v0, v12

    .line 171
    :goto_2
    if-nez v0, :cond_3

    .line 172
    .line 173
    new-instance v0, Le50;

    .line 174
    .line 175
    invoke-direct {v0, v14, v13}, Le50;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    .line 177
    .line 178
    invoke-static {v15, v0}, Lvg2;->a(Ll90;Le50;)V

    .line 179
    .line 180
    .line 181
    goto/16 :goto_a

    .line 182
    .line 183
    :cond_3
    iget-object v1, v3, Lmp0;->a:Lsg0;

    .line 184
    .line 185
    invoke-virtual {v0, v1, v12, v15}, Leg0;->m(Lsg0;Ljl1;Ll90;)Z

    .line 186
    .line 187
    .line 188
    move-result v1

    .line 189
    if-nez v1, :cond_4

    .line 190
    .line 191
    invoke-static {v15}, Leg0;->c(Ll90;)V

    .line 192
    .line 193
    .line 194
    goto/16 :goto_a

    .line 195
    .line 196
    :cond_4
    iget-object v0, v0, Leg0;->W:Lm40;

    .line 197
    .line 198
    sget-object v1, Lbj2;->X:Lbj2;

    .line 199
    .line 200
    iget-boolean v3, v2, Lua0;->b:Z

    .line 201
    .line 202
    iget-boolean v11, v2, Lua0;->a:Z

    .line 203
    .line 204
    invoke-static {v3}, Lce2;->a(Z)Z

    .line 205
    .line 206
    .line 207
    move-result v3

    .line 208
    if-eqz v3, :cond_e

    .line 209
    .line 210
    if-eqz v11, :cond_9

    .line 211
    .line 212
    invoke-static {v2}, Lce2;->b(Lua0;)I

    .line 213
    .line 214
    .line 215
    move-result v2

    .line 216
    new-instance v3, Lm1;

    .line 217
    .line 218
    invoke-direct {v3, v2}, Lm1;-><init>(I)V

    .line 219
    .line 220
    .line 221
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 222
    .line 223
    if-lt v2, v10, :cond_5

    .line 224
    .line 225
    goto :goto_3

    .line 226
    :cond_5
    if-lt v2, v9, :cond_6

    .line 227
    .line 228
    invoke-static {}, Ln1;->a()I

    .line 229
    .line 230
    .line 231
    move-result v4

    .line 232
    const/4 v5, 0x2

    .line 233
    if-lt v4, v5, :cond_6

    .line 234
    .line 235
    :goto_3
    invoke-static {}, Ll1;->a()I

    .line 236
    .line 237
    .line 238
    move-result v12

    .line 239
    goto :goto_4

    .line 240
    :cond_6
    const v12, 0x7fffffff

    .line 241
    .line 242
    .line 243
    :goto_4
    new-instance v4, Lat;

    .line 244
    .line 245
    const/4 v5, 0x4

    .line 246
    invoke-direct {v4, v5}, Lat;-><init>(I)V

    .line 247
    .line 248
    .line 249
    iput-object v8, v4, Lat;->X:Ljava/lang/Object;

    .line 250
    .line 251
    if-lt v2, v10, :cond_7

    .line 252
    .line 253
    goto :goto_5

    .line 254
    :cond_7
    if-lt v2, v9, :cond_8

    .line 255
    .line 256
    invoke-static {}, Ln1;->a()I

    .line 257
    .line 258
    .line 259
    move-result v2

    .line 260
    const/4 v5, 0x2

    .line 261
    if-lt v2, v5, :cond_8

    .line 262
    .line 263
    :goto_5
    invoke-static {}, Ll1;->a()I

    .line 264
    .line 265
    .line 266
    :cond_8
    iput-object v8, v4, Lat;->X:Ljava/lang/Object;

    .line 267
    .line 268
    iput v12, v4, Lat;->W:I

    .line 269
    .line 270
    iput-object v1, v4, Lat;->Y:Ljava/lang/Object;

    .line 271
    .line 272
    invoke-virtual {v3, v0, v4}, Lm1;->b(Landroid/app/Activity;Lat;)Landroid/content/Intent;

    .line 273
    .line 274
    .line 275
    move-result-object v1

    .line 276
    goto :goto_9

    .line 277
    :cond_9
    new-instance v2, Ls1;

    .line 278
    .line 279
    const/4 v3, 0x0

    .line 280
    invoke-direct {v2, v3}, Ls1;-><init>(I)V

    .line 281
    .line 282
    .line 283
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 284
    .line 285
    if-lt v3, v10, :cond_a

    .line 286
    .line 287
    goto :goto_6

    .line 288
    :cond_a
    if-lt v3, v9, :cond_b

    .line 289
    .line 290
    invoke-static {}, Ln1;->a()I

    .line 291
    .line 292
    .line 293
    move-result v4

    .line 294
    const/4 v5, 0x2

    .line 295
    if-lt v4, v5, :cond_b

    .line 296
    .line 297
    :goto_6
    invoke-static {}, Ll1;->a()I

    .line 298
    .line 299
    .line 300
    move-result v12

    .line 301
    goto :goto_7

    .line 302
    :cond_b
    const v12, 0x7fffffff

    .line 303
    .line 304
    .line 305
    :goto_7
    new-instance v4, Lat;

    .line 306
    .line 307
    const/4 v5, 0x4

    .line 308
    invoke-direct {v4, v5}, Lat;-><init>(I)V

    .line 309
    .line 310
    .line 311
    iput-object v8, v4, Lat;->X:Ljava/lang/Object;

    .line 312
    .line 313
    if-lt v3, v10, :cond_c

    .line 314
    .line 315
    goto :goto_8

    .line 316
    :cond_c
    if-lt v3, v9, :cond_d

    .line 317
    .line 318
    invoke-static {}, Ln1;->a()I

    .line 319
    .line 320
    .line 321
    move-result v3

    .line 322
    const/4 v5, 0x2

    .line 323
    if-lt v3, v5, :cond_d

    .line 324
    .line 325
    :goto_8
    invoke-static {}, Ll1;->a()I

    .line 326
    .line 327
    .line 328
    :cond_d
    iput-object v8, v4, Lat;->X:Ljava/lang/Object;

    .line 329
    .line 330
    iput v12, v4, Lat;->W:I

    .line 331
    .line 332
    iput-object v1, v4, Lat;->Y:Ljava/lang/Object;

    .line 333
    .line 334
    invoke-virtual {v2, v0, v4}, Ls1;->b(Landroid/app/Activity;Lat;)Landroid/content/Intent;

    .line 335
    .line 336
    .line 337
    move-result-object v1

    .line 338
    goto :goto_9

    .line 339
    :cond_e
    new-instance v1, Landroid/content/Intent;

    .line 340
    .line 341
    invoke-direct {v1, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 342
    .line 343
    .line 344
    const-string v2, "*/*"

    .line 345
    .line 346
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 347
    .line 348
    .line 349
    filled-new-array {v5, v4}, [Ljava/lang/String;

    .line 350
    .line 351
    .line 352
    move-result-object v2

    .line 353
    const-string v3, "CONTENT_TYPE"

    .line 354
    .line 355
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 356
    .line 357
    .line 358
    invoke-virtual {v1, v6, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 359
    .line 360
    .line 361
    :goto_9
    const/16 v2, 0x92b

    .line 362
    .line 363
    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 364
    .line 365
    .line 366
    :goto_a
    return-void

    .line 367
    :pswitch_1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 368
    .line 369
    .line 370
    move-object/from16 v2, p1

    .line 371
    .line 372
    check-cast v2, Ljava/util/List;

    .line 373
    .line 374
    const/4 v4, 0x0

    .line 375
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 376
    .line 377
    .line 378
    move-result-object v11

    .line 379
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 380
    .line 381
    .line 382
    check-cast v11, Lwa1;

    .line 383
    .line 384
    invoke-interface {v2, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 385
    .line 386
    .line 387
    move-result-object v4

    .line 388
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 389
    .line 390
    .line 391
    check-cast v4, Ljl1;

    .line 392
    .line 393
    const/4 v9, 0x2

    .line 394
    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 395
    .line 396
    .line 397
    move-result-object v2

    .line 398
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 399
    .line 400
    .line 401
    check-cast v2, Lua0;

    .line 402
    .line 403
    new-instance v9, Lw20;

    .line 404
    .line 405
    const/16 v10, 0x8

    .line 406
    .line 407
    invoke-direct {v9, v10, v1}, Lw20;-><init>(ILao;)V

    .line 408
    .line 409
    .line 410
    check-cast v0, Lhg0;

    .line 411
    .line 412
    sget-object v1, Lbj2;->X:Lbj2;

    .line 413
    .line 414
    iget-object v0, v0, Lhg0;->W:Ldh1;

    .line 415
    .line 416
    if-eqz v0, :cond_10

    .line 417
    .line 418
    iget-object v10, v0, Ldh1;->c:Ljava/lang/Object;

    .line 419
    .line 420
    check-cast v10, Lm40;

    .line 421
    .line 422
    if-nez v10, :cond_f

    .line 423
    .line 424
    goto :goto_b

    .line 425
    :cond_f
    iget-object v0, v0, Ldh1;->d:Ljava/lang/Object;

    .line 426
    .line 427
    check-cast v0, Leg0;

    .line 428
    .line 429
    goto :goto_c

    .line 430
    :cond_10
    :goto_b
    move-object v0, v12

    .line 431
    :goto_c
    if-nez v0, :cond_11

    .line 432
    .line 433
    new-instance v0, Le50;

    .line 434
    .line 435
    invoke-direct {v0, v14, v13}, Le50;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 436
    .line 437
    .line 438
    invoke-static {v9, v0}, Lvg2;->a(Ll90;Le50;)V

    .line 439
    .line 440
    .line 441
    goto/16 :goto_17

    .line 442
    .line 443
    :cond_11
    iget-object v10, v0, Leg0;->W:Lm40;

    .line 444
    .line 445
    iget-object v13, v11, Lwa1;->b:Lva1;

    .line 446
    .line 447
    if-eqz v13, :cond_13

    .line 448
    .line 449
    sget-object v14, Lfg0;->a:[I

    .line 450
    .line 451
    invoke-virtual {v13}, Ljava/lang/Enum;->ordinal()I

    .line 452
    .line 453
    .line 454
    move-result v13

    .line 455
    aget v13, v14, v13

    .line 456
    .line 457
    if-eq v13, v15, :cond_12

    .line 458
    .line 459
    sget-object v13, Lcg0;->REAR:Lcg0;

    .line 460
    .line 461
    goto :goto_d

    .line 462
    :cond_12
    sget-object v13, Lcg0;->FRONT:Lcg0;

    .line 463
    .line 464
    :goto_d
    iput-object v13, v0, Leg0;->c0:Lcg0;

    .line 465
    .line 466
    :cond_13
    iget-boolean v13, v2, Lua0;->a:Z

    .line 467
    .line 468
    iget-boolean v14, v2, Lua0;->b:Z

    .line 469
    .line 470
    sget-object v15, Lq1;->a:Lq1;

    .line 471
    .line 472
    if-eqz v13, :cond_1a

    .line 473
    .line 474
    invoke-static {v2}, Lce2;->b(Lua0;)I

    .line 475
    .line 476
    .line 477
    move-result v2

    .line 478
    invoke-virtual {v0, v12, v4, v9}, Leg0;->m(Lsg0;Ljl1;Ll90;)Z

    .line 479
    .line 480
    .line 481
    move-result v0

    .line 482
    if-nez v0, :cond_14

    .line 483
    .line 484
    invoke-static {v9}, Leg0;->c(Ll90;)V

    .line 485
    .line 486
    .line 487
    goto/16 :goto_17

    .line 488
    .line 489
    :cond_14
    invoke-static {v14}, Lce2;->a(Z)Z

    .line 490
    .line 491
    .line 492
    move-result v0

    .line 493
    if-eqz v0, :cond_19

    .line 494
    .line 495
    new-instance v0, Lm1;

    .line 496
    .line 497
    invoke-direct {v0, v2}, Lm1;-><init>(I)V

    .line 498
    .line 499
    .line 500
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 501
    .line 502
    const/16 v3, 0x21

    .line 503
    .line 504
    if-lt v2, v3, :cond_15

    .line 505
    .line 506
    goto :goto_e

    .line 507
    :cond_15
    const/16 v3, 0x1e

    .line 508
    .line 509
    if-lt v2, v3, :cond_16

    .line 510
    .line 511
    invoke-static {}, Ln1;->a()I

    .line 512
    .line 513
    .line 514
    move-result v3

    .line 515
    const/4 v5, 0x2

    .line 516
    if-lt v3, v5, :cond_16

    .line 517
    .line 518
    :goto_e
    invoke-static {}, Ll1;->a()I

    .line 519
    .line 520
    .line 521
    move-result v12

    .line 522
    goto :goto_f

    .line 523
    :cond_16
    const v12, 0x7fffffff

    .line 524
    .line 525
    .line 526
    :goto_f
    new-instance v3, Lat;

    .line 527
    .line 528
    const/4 v5, 0x4

    .line 529
    invoke-direct {v3, v5}, Lat;-><init>(I)V

    .line 530
    .line 531
    .line 532
    iput-object v8, v3, Lat;->X:Ljava/lang/Object;

    .line 533
    .line 534
    const/16 v4, 0x21

    .line 535
    .line 536
    if-lt v2, v4, :cond_17

    .line 537
    .line 538
    goto :goto_10

    .line 539
    :cond_17
    const/16 v4, 0x1e

    .line 540
    .line 541
    if-lt v2, v4, :cond_18

    .line 542
    .line 543
    invoke-static {}, Ln1;->a()I

    .line 544
    .line 545
    .line 546
    move-result v2

    .line 547
    const/4 v5, 0x2

    .line 548
    if-lt v2, v5, :cond_18

    .line 549
    .line 550
    :goto_10
    invoke-static {}, Ll1;->a()I

    .line 551
    .line 552
    .line 553
    :cond_18
    iput-object v15, v3, Lat;->X:Ljava/lang/Object;

    .line 554
    .line 555
    iput v12, v3, Lat;->W:I

    .line 556
    .line 557
    iput-object v1, v3, Lat;->Y:Ljava/lang/Object;

    .line 558
    .line 559
    invoke-virtual {v0, v10, v3}, Lm1;->b(Landroid/app/Activity;Lat;)Landroid/content/Intent;

    .line 560
    .line 561
    .line 562
    move-result-object v0

    .line 563
    goto :goto_11

    .line 564
    :cond_19
    new-instance v0, Landroid/content/Intent;

    .line 565
    .line 566
    invoke-direct {v0, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 567
    .line 568
    .line 569
    invoke-virtual {v0, v5}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 570
    .line 571
    .line 572
    const/4 v2, 0x1

    .line 573
    invoke-virtual {v0, v6, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 574
    .line 575
    .line 576
    :goto_11
    const/16 v1, 0x92c

    .line 577
    .line 578
    invoke-virtual {v10, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 579
    .line 580
    .line 581
    goto/16 :goto_17

    .line 582
    .line 583
    :cond_1a
    const/4 v2, 0x1

    .line 584
    sget-object v6, Lfg0;->b:[I

    .line 585
    .line 586
    iget-object v11, v11, Lwa1;->a:Lya1;

    .line 587
    .line 588
    invoke-virtual {v11}, Ljava/lang/Enum;->ordinal()I

    .line 589
    .line 590
    .line 591
    move-result v11

    .line 592
    aget v6, v6, v11

    .line 593
    .line 594
    if-eq v6, v2, :cond_1f

    .line 595
    .line 596
    const/4 v2, 0x2

    .line 597
    if-eq v6, v2, :cond_1b

    .line 598
    .line 599
    goto/16 :goto_17

    .line 600
    .line 601
    :cond_1b
    iget-object v1, v0, Leg0;->Z:Lmr1;

    .line 602
    .line 603
    iget-object v1, v1, Lmr1;->W:Ljava/lang/Object;

    .line 604
    .line 605
    check-cast v1, Lm40;

    .line 606
    .line 607
    invoke-virtual {v0, v12, v4, v9}, Leg0;->m(Lsg0;Ljl1;Ll90;)Z

    .line 608
    .line 609
    .line 610
    move-result v2

    .line 611
    if-nez v2, :cond_1c

    .line 612
    .line 613
    invoke-static {v9}, Leg0;->c(Ll90;)V

    .line 614
    .line 615
    .line 616
    goto/16 :goto_17

    .line 617
    .line 618
    :cond_1c
    invoke-virtual {v0}, Leg0;->l()Z

    .line 619
    .line 620
    .line 621
    move-result v2

    .line 622
    if-eqz v2, :cond_1e

    .line 623
    .line 624
    invoke-static {v1, v3}, Lzu1;->a(Landroid/app/Activity;Ljava/lang/String;)I

    .line 625
    .line 626
    .line 627
    move-result v2

    .line 628
    if-nez v2, :cond_1d

    .line 629
    .line 630
    goto :goto_12

    .line 631
    :cond_1d
    const/16 v0, 0x933

    .line 632
    .line 633
    filled-new-array {v3}, [Ljava/lang/String;

    .line 634
    .line 635
    .line 636
    move-result-object v2

    .line 637
    invoke-static {v1, v2, v0}, Lzu1;->d(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 638
    .line 639
    .line 640
    goto :goto_17

    .line 641
    :cond_1e
    :goto_12
    invoke-virtual {v0}, Leg0;->k()V

    .line 642
    .line 643
    .line 644
    goto :goto_17

    .line 645
    :cond_1f
    invoke-virtual {v0, v12, v4, v9}, Leg0;->m(Lsg0;Ljl1;Ll90;)Z

    .line 646
    .line 647
    .line 648
    move-result v0

    .line 649
    if-nez v0, :cond_20

    .line 650
    .line 651
    invoke-static {v9}, Leg0;->c(Ll90;)V

    .line 652
    .line 653
    .line 654
    goto :goto_17

    .line 655
    :cond_20
    invoke-static {v14}, Lce2;->a(Z)Z

    .line 656
    .line 657
    .line 658
    move-result v0

    .line 659
    if-eqz v0, :cond_25

    .line 660
    .line 661
    new-instance v0, Ls1;

    .line 662
    .line 663
    const/4 v3, 0x0

    .line 664
    invoke-direct {v0, v3}, Ls1;-><init>(I)V

    .line 665
    .line 666
    .line 667
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 668
    .line 669
    const/16 v3, 0x21

    .line 670
    .line 671
    if-lt v2, v3, :cond_21

    .line 672
    .line 673
    goto :goto_13

    .line 674
    :cond_21
    const/16 v3, 0x1e

    .line 675
    .line 676
    if-lt v2, v3, :cond_22

    .line 677
    .line 678
    invoke-static {}, Ln1;->a()I

    .line 679
    .line 680
    .line 681
    move-result v3

    .line 682
    const/4 v5, 0x2

    .line 683
    if-lt v3, v5, :cond_22

    .line 684
    .line 685
    :goto_13
    invoke-static {}, Ll1;->a()I

    .line 686
    .line 687
    .line 688
    move-result v12

    .line 689
    goto :goto_14

    .line 690
    :cond_22
    const v12, 0x7fffffff

    .line 691
    .line 692
    .line 693
    :goto_14
    new-instance v3, Lat;

    .line 694
    .line 695
    const/4 v5, 0x4

    .line 696
    invoke-direct {v3, v5}, Lat;-><init>(I)V

    .line 697
    .line 698
    .line 699
    iput-object v8, v3, Lat;->X:Ljava/lang/Object;

    .line 700
    .line 701
    const/16 v4, 0x21

    .line 702
    .line 703
    if-lt v2, v4, :cond_23

    .line 704
    .line 705
    goto :goto_15

    .line 706
    :cond_23
    const/16 v4, 0x1e

    .line 707
    .line 708
    if-lt v2, v4, :cond_24

    .line 709
    .line 710
    invoke-static {}, Ln1;->a()I

    .line 711
    .line 712
    .line 713
    move-result v2

    .line 714
    const/4 v5, 0x2

    .line 715
    if-lt v2, v5, :cond_24

    .line 716
    .line 717
    :goto_15
    invoke-static {}, Ll1;->a()I

    .line 718
    .line 719
    .line 720
    :cond_24
    iput-object v15, v3, Lat;->X:Ljava/lang/Object;

    .line 721
    .line 722
    iput v12, v3, Lat;->W:I

    .line 723
    .line 724
    iput-object v1, v3, Lat;->Y:Ljava/lang/Object;

    .line 725
    .line 726
    invoke-virtual {v0, v10, v3}, Ls1;->b(Landroid/app/Activity;Lat;)Landroid/content/Intent;

    .line 727
    .line 728
    .line 729
    move-result-object v0

    .line 730
    goto :goto_16

    .line 731
    :cond_25
    new-instance v0, Landroid/content/Intent;

    .line 732
    .line 733
    invoke-direct {v0, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 734
    .line 735
    .line 736
    invoke-virtual {v0, v5}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 737
    .line 738
    .line 739
    :goto_16
    const/16 v1, 0x930

    .line 740
    .line 741
    invoke-virtual {v10, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 742
    .line 743
    .line 744
    :goto_17
    return-void

    .line 745
    :pswitch_2
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 746
    .line 747
    .line 748
    move-object/from16 v2, p1

    .line 749
    .line 750
    check-cast v2, Ljava/util/List;

    .line 751
    .line 752
    const/4 v5, 0x0

    .line 753
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 754
    .line 755
    .line 756
    move-result-object v9

    .line 757
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 758
    .line 759
    .line 760
    check-cast v9, Lwa1;

    .line 761
    .line 762
    const/4 v5, 0x1

    .line 763
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 764
    .line 765
    .line 766
    move-result-object v10

    .line 767
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 768
    .line 769
    .line 770
    check-cast v10, Lsg0;

    .line 771
    .line 772
    const/4 v5, 0x2

    .line 773
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 774
    .line 775
    .line 776
    move-result-object v2

    .line 777
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 778
    .line 779
    .line 780
    check-cast v2, Lua0;

    .line 781
    .line 782
    new-instance v5, Lw20;

    .line 783
    .line 784
    const/16 v11, 0xa

    .line 785
    .line 786
    invoke-direct {v5, v11, v1}, Lw20;-><init>(ILao;)V

    .line 787
    .line 788
    .line 789
    check-cast v0, Lhg0;

    .line 790
    .line 791
    sget-object v1, Lbj2;->X:Lbj2;

    .line 792
    .line 793
    iget-object v0, v0, Lhg0;->W:Ldh1;

    .line 794
    .line 795
    if-eqz v0, :cond_27

    .line 796
    .line 797
    iget-object v11, v0, Ldh1;->c:Ljava/lang/Object;

    .line 798
    .line 799
    check-cast v11, Lm40;

    .line 800
    .line 801
    if-nez v11, :cond_26

    .line 802
    .line 803
    goto :goto_18

    .line 804
    :cond_26
    iget-object v0, v0, Ldh1;->d:Ljava/lang/Object;

    .line 805
    .line 806
    check-cast v0, Leg0;

    .line 807
    .line 808
    goto :goto_19

    .line 809
    :cond_27
    :goto_18
    move-object v0, v12

    .line 810
    :goto_19
    if-nez v0, :cond_28

    .line 811
    .line 812
    new-instance v0, Le50;

    .line 813
    .line 814
    invoke-direct {v0, v14, v13}, Le50;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 815
    .line 816
    .line 817
    invoke-static {v5, v0}, Lvg2;->a(Ll90;Le50;)V

    .line 818
    .line 819
    .line 820
    goto/16 :goto_24

    .line 821
    .line 822
    :cond_28
    iget-object v11, v0, Leg0;->W:Lm40;

    .line 823
    .line 824
    iget-object v13, v9, Lwa1;->b:Lva1;

    .line 825
    .line 826
    if-eqz v13, :cond_2a

    .line 827
    .line 828
    sget-object v14, Lfg0;->a:[I

    .line 829
    .line 830
    invoke-virtual {v13}, Ljava/lang/Enum;->ordinal()I

    .line 831
    .line 832
    .line 833
    move-result v13

    .line 834
    aget v13, v14, v13

    .line 835
    .line 836
    const/4 v14, 0x1

    .line 837
    if-eq v13, v14, :cond_29

    .line 838
    .line 839
    sget-object v13, Lcg0;->REAR:Lcg0;

    .line 840
    .line 841
    goto :goto_1a

    .line 842
    :cond_29
    sget-object v13, Lcg0;->FRONT:Lcg0;

    .line 843
    .line 844
    :goto_1a
    iput-object v13, v0, Leg0;->c0:Lcg0;

    .line 845
    .line 846
    :cond_2a
    iget-boolean v13, v2, Lua0;->a:Z

    .line 847
    .line 848
    iget-boolean v14, v2, Lua0;->b:Z

    .line 849
    .line 850
    sget-object v15, Lp1;->a:Lp1;

    .line 851
    .line 852
    if-eqz v13, :cond_31

    .line 853
    .line 854
    invoke-static {v2}, Lce2;->b(Lua0;)I

    .line 855
    .line 856
    .line 857
    move-result v2

    .line 858
    invoke-virtual {v0, v10, v12, v5}, Leg0;->m(Lsg0;Ljl1;Ll90;)Z

    .line 859
    .line 860
    .line 861
    move-result v0

    .line 862
    if-nez v0, :cond_2b

    .line 863
    .line 864
    invoke-static {v5}, Leg0;->c(Ll90;)V

    .line 865
    .line 866
    .line 867
    goto/16 :goto_24

    .line 868
    .line 869
    :cond_2b
    invoke-static {v14}, Lce2;->a(Z)Z

    .line 870
    .line 871
    .line 872
    move-result v0

    .line 873
    if-eqz v0, :cond_30

    .line 874
    .line 875
    new-instance v0, Lm1;

    .line 876
    .line 877
    invoke-direct {v0, v2}, Lm1;-><init>(I)V

    .line 878
    .line 879
    .line 880
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 881
    .line 882
    const/16 v3, 0x21

    .line 883
    .line 884
    if-lt v2, v3, :cond_2c

    .line 885
    .line 886
    goto :goto_1b

    .line 887
    :cond_2c
    const/16 v3, 0x1e

    .line 888
    .line 889
    if-lt v2, v3, :cond_2d

    .line 890
    .line 891
    invoke-static {}, Ln1;->a()I

    .line 892
    .line 893
    .line 894
    move-result v3

    .line 895
    const/4 v5, 0x2

    .line 896
    if-lt v3, v5, :cond_2d

    .line 897
    .line 898
    :goto_1b
    invoke-static {}, Ll1;->a()I

    .line 899
    .line 900
    .line 901
    move-result v12

    .line 902
    goto :goto_1c

    .line 903
    :cond_2d
    const v12, 0x7fffffff

    .line 904
    .line 905
    .line 906
    :goto_1c
    new-instance v3, Lat;

    .line 907
    .line 908
    const/4 v5, 0x4

    .line 909
    invoke-direct {v3, v5}, Lat;-><init>(I)V

    .line 910
    .line 911
    .line 912
    iput-object v8, v3, Lat;->X:Ljava/lang/Object;

    .line 913
    .line 914
    const/16 v4, 0x21

    .line 915
    .line 916
    if-lt v2, v4, :cond_2e

    .line 917
    .line 918
    goto :goto_1d

    .line 919
    :cond_2e
    const/16 v4, 0x1e

    .line 920
    .line 921
    if-lt v2, v4, :cond_2f

    .line 922
    .line 923
    invoke-static {}, Ln1;->a()I

    .line 924
    .line 925
    .line 926
    move-result v2

    .line 927
    const/4 v5, 0x2

    .line 928
    if-lt v2, v5, :cond_2f

    .line 929
    .line 930
    :goto_1d
    invoke-static {}, Ll1;->a()I

    .line 931
    .line 932
    .line 933
    :cond_2f
    iput-object v15, v3, Lat;->X:Ljava/lang/Object;

    .line 934
    .line 935
    iput v12, v3, Lat;->W:I

    .line 936
    .line 937
    iput-object v1, v3, Lat;->Y:Ljava/lang/Object;

    .line 938
    .line 939
    invoke-virtual {v0, v11, v3}, Lm1;->b(Landroid/app/Activity;Lat;)Landroid/content/Intent;

    .line 940
    .line 941
    .line 942
    move-result-object v0

    .line 943
    goto :goto_1e

    .line 944
    :cond_30
    new-instance v0, Landroid/content/Intent;

    .line 945
    .line 946
    invoke-direct {v0, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 947
    .line 948
    .line 949
    invoke-virtual {v0, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 950
    .line 951
    .line 952
    const/4 v2, 0x1

    .line 953
    invoke-virtual {v0, v6, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 954
    .line 955
    .line 956
    :goto_1e
    const/16 v1, 0x92a

    .line 957
    .line 958
    invoke-virtual {v11, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 959
    .line 960
    .line 961
    goto/16 :goto_24

    .line 962
    .line 963
    :cond_31
    const/4 v2, 0x1

    .line 964
    sget-object v6, Lfg0;->b:[I

    .line 965
    .line 966
    iget-object v9, v9, Lwa1;->a:Lya1;

    .line 967
    .line 968
    invoke-virtual {v9}, Ljava/lang/Enum;->ordinal()I

    .line 969
    .line 970
    .line 971
    move-result v9

    .line 972
    aget v6, v6, v9

    .line 973
    .line 974
    if-eq v6, v2, :cond_36

    .line 975
    .line 976
    const/4 v2, 0x2

    .line 977
    if-eq v6, v2, :cond_32

    .line 978
    .line 979
    goto/16 :goto_24

    .line 980
    .line 981
    :cond_32
    iget-object v1, v0, Leg0;->Z:Lmr1;

    .line 982
    .line 983
    iget-object v1, v1, Lmr1;->W:Ljava/lang/Object;

    .line 984
    .line 985
    check-cast v1, Lm40;

    .line 986
    .line 987
    invoke-virtual {v0, v10, v12, v5}, Leg0;->m(Lsg0;Ljl1;Ll90;)Z

    .line 988
    .line 989
    .line 990
    move-result v2

    .line 991
    if-nez v2, :cond_33

    .line 992
    .line 993
    invoke-static {v5}, Leg0;->c(Ll90;)V

    .line 994
    .line 995
    .line 996
    goto/16 :goto_24

    .line 997
    .line 998
    :cond_33
    invoke-virtual {v0}, Leg0;->l()Z

    .line 999
    .line 1000
    .line 1001
    move-result v2

    .line 1002
    if-eqz v2, :cond_35

    .line 1003
    .line 1004
    invoke-static {v1, v3}, Lzu1;->a(Landroid/app/Activity;Ljava/lang/String;)I

    .line 1005
    .line 1006
    .line 1007
    move-result v2

    .line 1008
    if-nez v2, :cond_34

    .line 1009
    .line 1010
    goto :goto_1f

    .line 1011
    :cond_34
    const/16 v0, 0x929

    .line 1012
    .line 1013
    filled-new-array {v3}, [Ljava/lang/String;

    .line 1014
    .line 1015
    .line 1016
    move-result-object v2

    .line 1017
    invoke-static {v1, v2, v0}, Lzu1;->d(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 1018
    .line 1019
    .line 1020
    goto :goto_24

    .line 1021
    :cond_35
    :goto_1f
    invoke-virtual {v0}, Leg0;->j()V

    .line 1022
    .line 1023
    .line 1024
    goto :goto_24

    .line 1025
    :cond_36
    invoke-virtual {v0, v10, v12, v5}, Leg0;->m(Lsg0;Ljl1;Ll90;)Z

    .line 1026
    .line 1027
    .line 1028
    move-result v0

    .line 1029
    if-nez v0, :cond_37

    .line 1030
    .line 1031
    invoke-static {v5}, Leg0;->c(Ll90;)V

    .line 1032
    .line 1033
    .line 1034
    goto :goto_24

    .line 1035
    :cond_37
    invoke-static {v14}, Lce2;->a(Z)Z

    .line 1036
    .line 1037
    .line 1038
    move-result v0

    .line 1039
    if-eqz v0, :cond_3c

    .line 1040
    .line 1041
    new-instance v0, Ls1;

    .line 1042
    .line 1043
    const/4 v3, 0x0

    .line 1044
    invoke-direct {v0, v3}, Ls1;-><init>(I)V

    .line 1045
    .line 1046
    .line 1047
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1048
    .line 1049
    const/16 v3, 0x21

    .line 1050
    .line 1051
    if-lt v2, v3, :cond_38

    .line 1052
    .line 1053
    goto :goto_20

    .line 1054
    :cond_38
    const/16 v3, 0x1e

    .line 1055
    .line 1056
    if-lt v2, v3, :cond_39

    .line 1057
    .line 1058
    invoke-static {}, Ln1;->a()I

    .line 1059
    .line 1060
    .line 1061
    move-result v3

    .line 1062
    const/4 v5, 0x2

    .line 1063
    if-lt v3, v5, :cond_39

    .line 1064
    .line 1065
    :goto_20
    invoke-static {}, Ll1;->a()I

    .line 1066
    .line 1067
    .line 1068
    move-result v12

    .line 1069
    goto :goto_21

    .line 1070
    :cond_39
    const v12, 0x7fffffff

    .line 1071
    .line 1072
    .line 1073
    :goto_21
    new-instance v3, Lat;

    .line 1074
    .line 1075
    const/4 v5, 0x4

    .line 1076
    invoke-direct {v3, v5}, Lat;-><init>(I)V

    .line 1077
    .line 1078
    .line 1079
    iput-object v8, v3, Lat;->X:Ljava/lang/Object;

    .line 1080
    .line 1081
    const/16 v4, 0x21

    .line 1082
    .line 1083
    if-lt v2, v4, :cond_3a

    .line 1084
    .line 1085
    goto :goto_22

    .line 1086
    :cond_3a
    const/16 v4, 0x1e

    .line 1087
    .line 1088
    if-lt v2, v4, :cond_3b

    .line 1089
    .line 1090
    invoke-static {}, Ln1;->a()I

    .line 1091
    .line 1092
    .line 1093
    move-result v2

    .line 1094
    const/4 v5, 0x2

    .line 1095
    if-lt v2, v5, :cond_3b

    .line 1096
    .line 1097
    :goto_22
    invoke-static {}, Ll1;->a()I

    .line 1098
    .line 1099
    .line 1100
    :cond_3b
    iput-object v15, v3, Lat;->X:Ljava/lang/Object;

    .line 1101
    .line 1102
    iput v12, v3, Lat;->W:I

    .line 1103
    .line 1104
    iput-object v1, v3, Lat;->Y:Ljava/lang/Object;

    .line 1105
    .line 1106
    invoke-virtual {v0, v11, v3}, Ls1;->b(Landroid/app/Activity;Lat;)Landroid/content/Intent;

    .line 1107
    .line 1108
    .line 1109
    move-result-object v0

    .line 1110
    goto :goto_23

    .line 1111
    :cond_3c
    new-instance v0, Landroid/content/Intent;

    .line 1112
    .line 1113
    invoke-direct {v0, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1114
    .line 1115
    .line 1116
    invoke-virtual {v0, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1117
    .line 1118
    .line 1119
    :goto_23
    const/16 v1, 0x926

    .line 1120
    .line 1121
    invoke-virtual {v11, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 1122
    .line 1123
    .line 1124
    :goto_24
    return-void

    .line 1125
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
