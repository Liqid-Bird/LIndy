.class public final Lxd1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final A:Lo00;

.field public final B:Ld3;

.field public final C:Lke0;

.field public final a:Lcg;

.field public final b:Lpz;

.field public final c:La20;

.field public final d:Ljava/lang/String;

.field public final e:I

.field public final f:Ljava/util/ArrayList;

.field public final g:Ljava/util/ArrayList;

.field public final h:Ljava/util/ArrayList;

.field public final i:Ljava/util/ArrayList;

.field public final j:Ljava/util/ArrayList;

.field public final k:Ljava/util/ArrayList;

.field public final l:Ljava/util/LinkedHashMap;

.field public final m:Ljava/util/ArrayList;

.field public final n:Ljava/util/ArrayList;

.field public final o:Z

.field public final p:Z

.field public final q:Z

.field public final r:Z

.field public final s:Z

.field public final t:Z

.field public final u:Z

.field public v:Lm8;

.field public final w:Ljava/util/ArrayList;

.field public final x:Lhc1;

.field public final y:Lfx;

.field public final z:Lfp0;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcg;Lpz;La20;)V
    .locals 34

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 15
    .line 16
    .line 17
    iput-object v1, v0, Lxd1;->a:Lcg;

    .line 18
    .line 19
    move-object/from16 v2, p3

    .line 20
    .line 21
    iput-object v2, v0, Lxd1;->b:Lpz;

    .line 22
    .line 23
    move-object/from16 v2, p4

    .line 24
    .line 25
    iput-object v2, v0, Lxd1;->c:La20;

    .line 26
    .line 27
    move-object v2, v1

    .line 28
    check-cast v2, Lfc;

    .line 29
    .line 30
    iget-object v3, v2, Lfc;->V:Ljava/lang/String;

    .line 31
    .line 32
    iput-object v3, v0, Lxd1;->d:Ljava/lang/String;

    .line 33
    .line 34
    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->INFO_SUPPORTED_HARDWARE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 35
    .line 36
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v2, v4}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    check-cast v4, Ljava/lang/Integer;

    .line 44
    .line 45
    if-eqz v4, :cond_0

    .line 46
    .line 47
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 48
    .line 49
    .line 50
    move-result v4

    .line 51
    goto :goto_0

    .line 52
    :cond_0
    const/4 v4, 0x2

    .line 53
    :goto_0
    iput v4, v0, Lxd1;->e:I

    .line 54
    .line 55
    new-instance v5, Ljava/util/ArrayList;

    .line 56
    .line 57
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 58
    .line 59
    .line 60
    iput-object v5, v0, Lxd1;->f:Ljava/util/ArrayList;

    .line 61
    .line 62
    new-instance v6, Ljava/util/ArrayList;

    .line 63
    .line 64
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 65
    .line 66
    .line 67
    iput-object v6, v0, Lxd1;->g:Ljava/util/ArrayList;

    .line 68
    .line 69
    new-instance v7, Ljava/util/ArrayList;

    .line 70
    .line 71
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 72
    .line 73
    .line 74
    iput-object v7, v0, Lxd1;->h:Ljava/util/ArrayList;

    .line 75
    .line 76
    new-instance v8, Ljava/util/ArrayList;

    .line 77
    .line 78
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 79
    .line 80
    .line 81
    iput-object v8, v0, Lxd1;->i:Ljava/util/ArrayList;

    .line 82
    .line 83
    new-instance v9, Ljava/util/ArrayList;

    .line 84
    .line 85
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 86
    .line 87
    .line 88
    iput-object v9, v0, Lxd1;->j:Ljava/util/ArrayList;

    .line 89
    .line 90
    new-instance v10, Ljava/util/ArrayList;

    .line 91
    .line 92
    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 93
    .line 94
    .line 95
    iput-object v10, v0, Lxd1;->k:Ljava/util/ArrayList;

    .line 96
    .line 97
    new-instance v10, Ljava/util/LinkedHashMap;

    .line 98
    .line 99
    invoke-direct {v10}, Ljava/util/LinkedHashMap;-><init>()V

    .line 100
    .line 101
    .line 102
    iput-object v10, v0, Lxd1;->l:Ljava/util/LinkedHashMap;

    .line 103
    .line 104
    new-instance v10, Ljava/util/ArrayList;

    .line 105
    .line 106
    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 107
    .line 108
    .line 109
    iput-object v10, v0, Lxd1;->m:Ljava/util/ArrayList;

    .line 110
    .line 111
    new-instance v11, Ljava/util/ArrayList;

    .line 112
    .line 113
    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 114
    .line 115
    .line 116
    iput-object v11, v0, Lxd1;->n:Ljava/util/ArrayList;

    .line 117
    .line 118
    sget-object v11, Lcg;->g:Lbg;

    .line 119
    .line 120
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 121
    .line 122
    .line 123
    invoke-static {v1}, Lbg;->b(Lcg;)Z

    .line 124
    .line 125
    .line 126
    move-result v11

    .line 127
    iput-boolean v11, v0, Lxd1;->t:Z

    .line 128
    .line 129
    new-instance v12, Ljava/util/ArrayList;

    .line 130
    .line 131
    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 132
    .line 133
    .line 134
    iput-object v12, v0, Lxd1;->w:Ljava/util/ArrayList;

    .line 135
    .line 136
    invoke-virtual {v0}, Lxd1;->j()Lhc1;

    .line 137
    .line 138
    .line 139
    move-result-object v12

    .line 140
    iput-object v12, v0, Lxd1;->x:Lhc1;

    .line 141
    .line 142
    sget-object v12, Llw;->a:Lrz0;

    .line 143
    .line 144
    const-class v12, Landroidx/camera/camera2/compat/quirk/ExtraSupportedSurfaceCombinationsQuirk;

    .line 145
    .line 146
    invoke-static {}, Llw;->a()Lrz0;

    .line 147
    .line 148
    .line 149
    move-result-object v13

    .line 150
    invoke-virtual {v13, v12}, Lrz0;->b(Ljava/lang/Class;)Lnz0;

    .line 151
    .line 152
    .line 153
    move-result-object v12

    .line 154
    check-cast v12, Landroidx/camera/camera2/compat/quirk/ExtraSupportedSurfaceCombinationsQuirk;

    .line 155
    .line 156
    sget-object v13, Lfx;->g:Lmo2;

    .line 157
    .line 158
    move-object/from16 v14, p1

    .line 159
    .line 160
    invoke-virtual {v13, v14}, Lmo2;->i(Landroid/content/Context;)Lfx;

    .line 161
    .line 162
    .line 163
    move-result-object v13

    .line 164
    iput-object v13, v0, Lxd1;->y:Lfx;

    .line 165
    .line 166
    new-instance v13, Lfp0;

    .line 167
    .line 168
    const/4 v15, 0x1

    .line 169
    invoke-direct {v13, v15}, Lfp0;-><init>(I)V

    .line 170
    .line 171
    .line 172
    iput-object v13, v0, Lxd1;->z:Lfp0;

    .line 173
    .line 174
    new-instance v13, Lo00;

    .line 175
    .line 176
    const/16 v15, 0x18

    .line 177
    .line 178
    invoke-direct {v13, v15}, Lo00;-><init>(I)V

    .line 179
    .line 180
    .line 181
    iput-object v13, v0, Lxd1;->A:Lo00;

    .line 182
    .line 183
    new-instance v13, Ld3;

    .line 184
    .line 185
    invoke-direct {v13, v1}, Ld3;-><init>(Lcg;)V

    .line 186
    .line 187
    .line 188
    iput-object v13, v0, Lxd1;->B:Ld3;

    .line 189
    .line 190
    new-instance v15, Lke0;

    .line 191
    .line 192
    invoke-direct {v15, v1}, Lke0;-><init>(Lcg;)V

    .line 193
    .line 194
    .line 195
    iput-object v15, v0, Lxd1;->C:Lke0;

    .line 196
    .line 197
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_CAPABILITIES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 198
    .line 199
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 200
    .line 201
    .line 202
    invoke-virtual {v2, v1}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 203
    .line 204
    .line 205
    move-result-object v1

    .line 206
    check-cast v1, [I

    .line 207
    .line 208
    const/4 v15, 0x3

    .line 209
    if-eqz v1, :cond_1

    .line 210
    .line 211
    move/from16 p4, v11

    .line 212
    .line 213
    invoke-static {v15, v1}, La5;->c(I[I)Z

    .line 214
    .line 215
    .line 216
    move-result v11

    .line 217
    iput-boolean v11, v0, Lxd1;->o:Z

    .line 218
    .line 219
    const/4 v11, 0x6

    .line 220
    invoke-static {v11, v1}, La5;->c(I[I)Z

    .line 221
    .line 222
    .line 223
    move-result v11

    .line 224
    iput-boolean v11, v0, Lxd1;->p:Z

    .line 225
    .line 226
    const/16 v11, 0x10

    .line 227
    .line 228
    invoke-static {v11, v1}, La5;->c(I[I)Z

    .line 229
    .line 230
    .line 231
    move-result v11

    .line 232
    iput-boolean v11, v0, Lxd1;->s:Z

    .line 233
    .line 234
    const/4 v11, 0x1

    .line 235
    invoke-static {v11, v1}, La5;->c(I[I)Z

    .line 236
    .line 237
    .line 238
    move-result v1

    .line 239
    iput-boolean v1, v0, Lxd1;->u:Z

    .line 240
    .line 241
    goto :goto_1

    .line 242
    :cond_1
    move/from16 p4, v11

    .line 243
    .line 244
    :goto_1
    iget-boolean v1, v0, Lxd1;->o:Z

    .line 245
    .line 246
    iget-boolean v11, v0, Lxd1;->p:Z

    .line 247
    .line 248
    sget-object v16, Lzd0;->a:Lcf1;

    .line 249
    .line 250
    new-instance v15, Ljava/util/ArrayList;

    .line 251
    .line 252
    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 253
    .line 254
    .line 255
    move/from16 v16, v1

    .line 256
    .line 257
    new-instance v1, Ljava/util/ArrayList;

    .line 258
    .line 259
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 260
    .line 261
    .line 262
    move/from16 v17, v11

    .line 263
    .line 264
    new-instance v11, Lyd1;

    .line 265
    .line 266
    invoke-direct {v11}, Lyd1;-><init>()V

    .line 267
    .line 268
    .line 269
    sget-object v18, Lde1;->e:Ltc1;

    .line 270
    .line 271
    move-object/from16 v18, v12

    .line 272
    .line 273
    sget-object v12, Lbe1;->PRIV:Lbe1;

    .line 274
    .line 275
    sget-object v14, Lzd1;->MAXIMUM:Lzd1;

    .line 276
    .line 277
    move-object/from16 v19, v7

    .line 278
    .line 279
    sget-object v7, Lde1;->e:Ltc1;

    .line 280
    .line 281
    move-object/from16 v20, v2

    .line 282
    .line 283
    invoke-static {v12, v14, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 284
    .line 285
    .line 286
    move-result-object v2

    .line 287
    invoke-virtual {v11, v2}, Lyd1;->a(Lde1;)V

    .line 288
    .line 289
    .line 290
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 291
    .line 292
    .line 293
    new-instance v2, Lyd1;

    .line 294
    .line 295
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 296
    .line 297
    .line 298
    sget-object v11, Lbe1;->JPEG:Lbe1;

    .line 299
    .line 300
    move-object/from16 v21, v9

    .line 301
    .line 302
    invoke-static {v11, v14, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 303
    .line 304
    .line 305
    move-result-object v9

    .line 306
    invoke-virtual {v2, v9}, Lyd1;->a(Lde1;)V

    .line 307
    .line 308
    .line 309
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 310
    .line 311
    .line 312
    new-instance v2, Lyd1;

    .line 313
    .line 314
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 315
    .line 316
    .line 317
    sget-object v9, Lbe1;->YUV:Lbe1;

    .line 318
    .line 319
    move-object/from16 v22, v10

    .line 320
    .line 321
    invoke-static {v9, v14, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 322
    .line 323
    .line 324
    move-result-object v10

    .line 325
    invoke-virtual {v2, v10}, Lyd1;->a(Lde1;)V

    .line 326
    .line 327
    .line 328
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 329
    .line 330
    .line 331
    new-instance v2, Lyd1;

    .line 332
    .line 333
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 334
    .line 335
    .line 336
    sget-object v10, Lzd1;->PREVIEW:Lzd1;

    .line 337
    .line 338
    move-object/from16 v23, v13

    .line 339
    .line 340
    invoke-static {v12, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 341
    .line 342
    .line 343
    move-result-object v13

    .line 344
    invoke-static {v2, v13, v11, v14, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 345
    .line 346
    .line 347
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 348
    .line 349
    .line 350
    move-result-object v2

    .line 351
    invoke-static {v9, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 352
    .line 353
    .line 354
    move-result-object v13

    .line 355
    invoke-static {v2, v13, v11, v14, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 356
    .line 357
    .line 358
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 359
    .line 360
    .line 361
    move-result-object v2

    .line 362
    invoke-static {v12, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 363
    .line 364
    .line 365
    move-result-object v13

    .line 366
    invoke-static {v2, v13, v12, v10, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 367
    .line 368
    .line 369
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 370
    .line 371
    .line 372
    move-result-object v2

    .line 373
    invoke-static {v12, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 374
    .line 375
    .line 376
    move-result-object v13

    .line 377
    invoke-static {v2, v13, v9, v10, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 378
    .line 379
    .line 380
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 381
    .line 382
    .line 383
    move-result-object v2

    .line 384
    invoke-static {v12, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 385
    .line 386
    .line 387
    move-result-object v13

    .line 388
    invoke-static {v2, v13, v9, v10, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 389
    .line 390
    .line 391
    invoke-static {v11, v14, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 392
    .line 393
    .line 394
    move-result-object v13

    .line 395
    invoke-virtual {v2, v13}, Lyd1;->a(Lde1;)V

    .line 396
    .line 397
    .line 398
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 399
    .line 400
    .line 401
    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 402
    .line 403
    .line 404
    if-eqz v4, :cond_2

    .line 405
    .line 406
    const/4 v1, 0x1

    .line 407
    if-eq v4, v1, :cond_2

    .line 408
    .line 409
    const/4 v1, 0x3

    .line 410
    if-eq v4, v1, :cond_2

    .line 411
    .line 412
    const/4 v1, 0x4

    .line 413
    if-eq v4, v1, :cond_2

    .line 414
    .line 415
    move-object/from16 v24, v5

    .line 416
    .line 417
    :goto_2
    const/4 v1, 0x1

    .line 418
    goto/16 :goto_3

    .line 419
    .line 420
    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    .line 421
    .line 422
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 423
    .line 424
    .line 425
    new-instance v2, Lyd1;

    .line 426
    .line 427
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 428
    .line 429
    .line 430
    invoke-static {v12, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 431
    .line 432
    .line 433
    move-result-object v13

    .line 434
    invoke-virtual {v2, v13}, Lyd1;->a(Lde1;)V

    .line 435
    .line 436
    .line 437
    sget-object v13, Lzd1;->RECORD:Lzd1;

    .line 438
    .line 439
    move-object/from16 v24, v5

    .line 440
    .line 441
    invoke-static {v12, v13, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 442
    .line 443
    .line 444
    move-result-object v5

    .line 445
    invoke-virtual {v2, v5}, Lyd1;->a(Lde1;)V

    .line 446
    .line 447
    .line 448
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 449
    .line 450
    .line 451
    new-instance v2, Lyd1;

    .line 452
    .line 453
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 454
    .line 455
    .line 456
    invoke-static {v12, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 457
    .line 458
    .line 459
    move-result-object v5

    .line 460
    invoke-static {v2, v5, v9, v13, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 461
    .line 462
    .line 463
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 464
    .line 465
    .line 466
    move-result-object v2

    .line 467
    invoke-static {v9, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 468
    .line 469
    .line 470
    move-result-object v5

    .line 471
    invoke-static {v2, v5, v9, v13, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 472
    .line 473
    .line 474
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 475
    .line 476
    .line 477
    move-result-object v2

    .line 478
    invoke-static {v12, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 479
    .line 480
    .line 481
    move-result-object v5

    .line 482
    invoke-static {v2, v5, v12, v13, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 483
    .line 484
    .line 485
    invoke-static {v11, v13, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 486
    .line 487
    .line 488
    move-result-object v5

    .line 489
    invoke-virtual {v2, v5}, Lyd1;->a(Lde1;)V

    .line 490
    .line 491
    .line 492
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 493
    .line 494
    .line 495
    new-instance v2, Lyd1;

    .line 496
    .line 497
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 498
    .line 499
    .line 500
    invoke-static {v12, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 501
    .line 502
    .line 503
    move-result-object v5

    .line 504
    invoke-static {v2, v5, v9, v13, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 505
    .line 506
    .line 507
    invoke-static {v11, v13, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 508
    .line 509
    .line 510
    move-result-object v5

    .line 511
    invoke-virtual {v2, v5}, Lyd1;->a(Lde1;)V

    .line 512
    .line 513
    .line 514
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 515
    .line 516
    .line 517
    new-instance v2, Lyd1;

    .line 518
    .line 519
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 520
    .line 521
    .line 522
    invoke-static {v9, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 523
    .line 524
    .line 525
    move-result-object v5

    .line 526
    invoke-static {v2, v5, v9, v10, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 527
    .line 528
    .line 529
    invoke-static {v11, v14, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 530
    .line 531
    .line 532
    move-result-object v5

    .line 533
    invoke-virtual {v2, v5}, Lyd1;->a(Lde1;)V

    .line 534
    .line 535
    .line 536
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 537
    .line 538
    .line 539
    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 540
    .line 541
    .line 542
    goto :goto_2

    .line 543
    :goto_3
    if-eq v4, v1, :cond_3

    .line 544
    .line 545
    const/4 v2, 0x3

    .line 546
    if-eq v4, v2, :cond_3

    .line 547
    .line 548
    goto :goto_4

    .line 549
    :cond_3
    new-instance v2, Ljava/util/ArrayList;

    .line 550
    .line 551
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 552
    .line 553
    .line 554
    new-instance v5, Lyd1;

    .line 555
    .line 556
    invoke-direct {v5}, Lyd1;-><init>()V

    .line 557
    .line 558
    .line 559
    invoke-static {v12, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 560
    .line 561
    .line 562
    move-result-object v13

    .line 563
    invoke-static {v5, v13, v12, v14, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 564
    .line 565
    .line 566
    invoke-static {v2, v5}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 567
    .line 568
    .line 569
    move-result-object v5

    .line 570
    invoke-static {v12, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 571
    .line 572
    .line 573
    move-result-object v13

    .line 574
    invoke-static {v5, v13, v9, v14, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 575
    .line 576
    .line 577
    invoke-static {v2, v5}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 578
    .line 579
    .line 580
    move-result-object v5

    .line 581
    invoke-static {v9, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 582
    .line 583
    .line 584
    move-result-object v13

    .line 585
    invoke-static {v5, v13, v9, v14, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 586
    .line 587
    .line 588
    invoke-static {v2, v5}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 589
    .line 590
    .line 591
    move-result-object v5

    .line 592
    invoke-static {v12, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 593
    .line 594
    .line 595
    move-result-object v13

    .line 596
    invoke-static {v5, v13, v12, v10, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 597
    .line 598
    .line 599
    invoke-static {v11, v14, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 600
    .line 601
    .line 602
    move-result-object v13

    .line 603
    invoke-virtual {v5, v13}, Lyd1;->a(Lde1;)V

    .line 604
    .line 605
    .line 606
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 607
    .line 608
    .line 609
    new-instance v5, Lyd1;

    .line 610
    .line 611
    invoke-direct {v5}, Lyd1;-><init>()V

    .line 612
    .line 613
    .line 614
    sget-object v13, Lzd1;->VGA:Lzd1;

    .line 615
    .line 616
    invoke-static {v9, v13, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 617
    .line 618
    .line 619
    move-result-object v1

    .line 620
    invoke-static {v5, v1, v12, v10, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 621
    .line 622
    .line 623
    invoke-static {v9, v14, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 624
    .line 625
    .line 626
    move-result-object v1

    .line 627
    invoke-virtual {v5, v1}, Lyd1;->a(Lde1;)V

    .line 628
    .line 629
    .line 630
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 631
    .line 632
    .line 633
    new-instance v1, Lyd1;

    .line 634
    .line 635
    invoke-direct {v1}, Lyd1;-><init>()V

    .line 636
    .line 637
    .line 638
    invoke-static {v9, v13, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 639
    .line 640
    .line 641
    move-result-object v5

    .line 642
    invoke-static {v1, v5, v9, v10, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 643
    .line 644
    .line 645
    invoke-static {v9, v14, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 646
    .line 647
    .line 648
    move-result-object v5

    .line 649
    invoke-virtual {v1, v5}, Lyd1;->a(Lde1;)V

    .line 650
    .line 651
    .line 652
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 653
    .line 654
    .line 655
    invoke-virtual {v15, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 656
    .line 657
    .line 658
    :goto_4
    if-eqz v16, :cond_4

    .line 659
    .line 660
    new-instance v1, Ljava/util/ArrayList;

    .line 661
    .line 662
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 663
    .line 664
    .line 665
    new-instance v2, Lyd1;

    .line 666
    .line 667
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 668
    .line 669
    .line 670
    sget-object v5, Lbe1;->RAW:Lbe1;

    .line 671
    .line 672
    invoke-static {v5, v14, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 673
    .line 674
    .line 675
    move-result-object v13

    .line 676
    invoke-virtual {v2, v13}, Lyd1;->a(Lde1;)V

    .line 677
    .line 678
    .line 679
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 680
    .line 681
    .line 682
    new-instance v2, Lyd1;

    .line 683
    .line 684
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 685
    .line 686
    .line 687
    invoke-static {v12, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 688
    .line 689
    .line 690
    move-result-object v13

    .line 691
    invoke-static {v2, v13, v5, v14, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 692
    .line 693
    .line 694
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 695
    .line 696
    .line 697
    move-result-object v2

    .line 698
    invoke-static {v9, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 699
    .line 700
    .line 701
    move-result-object v13

    .line 702
    invoke-static {v2, v13, v5, v14, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 703
    .line 704
    .line 705
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 706
    .line 707
    .line 708
    move-result-object v2

    .line 709
    invoke-static {v12, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 710
    .line 711
    .line 712
    move-result-object v13

    .line 713
    invoke-static {v2, v13, v12, v10, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 714
    .line 715
    .line 716
    invoke-static {v5, v14, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 717
    .line 718
    .line 719
    move-result-object v13

    .line 720
    invoke-virtual {v2, v13}, Lyd1;->a(Lde1;)V

    .line 721
    .line 722
    .line 723
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 724
    .line 725
    .line 726
    new-instance v2, Lyd1;

    .line 727
    .line 728
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 729
    .line 730
    .line 731
    invoke-static {v12, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 732
    .line 733
    .line 734
    move-result-object v13

    .line 735
    invoke-static {v2, v13, v9, v10, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 736
    .line 737
    .line 738
    invoke-static {v5, v14, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 739
    .line 740
    .line 741
    move-result-object v13

    .line 742
    invoke-virtual {v2, v13}, Lyd1;->a(Lde1;)V

    .line 743
    .line 744
    .line 745
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 746
    .line 747
    .line 748
    new-instance v2, Lyd1;

    .line 749
    .line 750
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 751
    .line 752
    .line 753
    invoke-static {v9, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 754
    .line 755
    .line 756
    move-result-object v13

    .line 757
    invoke-static {v2, v13, v9, v10, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 758
    .line 759
    .line 760
    invoke-static {v5, v14, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 761
    .line 762
    .line 763
    move-result-object v13

    .line 764
    invoke-virtual {v2, v13}, Lyd1;->a(Lde1;)V

    .line 765
    .line 766
    .line 767
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 768
    .line 769
    .line 770
    new-instance v2, Lyd1;

    .line 771
    .line 772
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 773
    .line 774
    .line 775
    invoke-static {v12, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 776
    .line 777
    .line 778
    move-result-object v13

    .line 779
    invoke-static {v2, v13, v11, v14, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 780
    .line 781
    .line 782
    invoke-static {v5, v14, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 783
    .line 784
    .line 785
    move-result-object v13

    .line 786
    invoke-virtual {v2, v13}, Lyd1;->a(Lde1;)V

    .line 787
    .line 788
    .line 789
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 790
    .line 791
    .line 792
    new-instance v2, Lyd1;

    .line 793
    .line 794
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 795
    .line 796
    .line 797
    invoke-static {v9, v10, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 798
    .line 799
    .line 800
    move-result-object v13

    .line 801
    invoke-static {v2, v13, v11, v14, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 802
    .line 803
    .line 804
    invoke-static {v5, v14, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 805
    .line 806
    .line 807
    move-result-object v5

    .line 808
    invoke-virtual {v2, v5}, Lyd1;->a(Lde1;)V

    .line 809
    .line 810
    .line 811
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 812
    .line 813
    .line 814
    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 815
    .line 816
    .line 817
    :cond_4
    if-eqz v17, :cond_5

    .line 818
    .line 819
    if-nez v4, :cond_5

    .line 820
    .line 821
    new-instance v1, Ljava/util/ArrayList;

    .line 822
    .line 823
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 824
    .line 825
    .line 826
    new-instance v2, Lyd1;

    .line 827
    .line 828
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 829
    .line 830
    .line 831
    invoke-static {v12, v10, v2, v12, v14}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 832
    .line 833
    .line 834
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 835
    .line 836
    .line 837
    move-result-object v2

    .line 838
    invoke-static {v12, v10, v2, v9, v14}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 839
    .line 840
    .line 841
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 842
    .line 843
    .line 844
    move-result-object v2

    .line 845
    invoke-static {v9, v10, v2, v9, v14}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 846
    .line 847
    .line 848
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 849
    .line 850
    .line 851
    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 852
    .line 853
    .line 854
    :cond_5
    const/4 v1, 0x3

    .line 855
    if-ne v4, v1, :cond_6

    .line 856
    .line 857
    new-instance v1, Ljava/util/ArrayList;

    .line 858
    .line 859
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 860
    .line 861
    .line 862
    new-instance v2, Lyd1;

    .line 863
    .line 864
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 865
    .line 866
    .line 867
    invoke-static {v12, v10}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 868
    .line 869
    .line 870
    move-result-object v4

    .line 871
    invoke-virtual {v2, v4}, Lyd1;->a(Lde1;)V

    .line 872
    .line 873
    .line 874
    sget-object v4, Lzd1;->VGA:Lzd1;

    .line 875
    .line 876
    invoke-static {v12, v4, v2, v9, v14}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 877
    .line 878
    .line 879
    sget-object v5, Lbe1;->RAW:Lbe1;

    .line 880
    .line 881
    invoke-static {v5, v14}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 882
    .line 883
    .line 884
    move-result-object v7

    .line 885
    invoke-virtual {v2, v7}, Lyd1;->a(Lde1;)V

    .line 886
    .line 887
    .line 888
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 889
    .line 890
    .line 891
    new-instance v2, Lyd1;

    .line 892
    .line 893
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 894
    .line 895
    .line 896
    invoke-static {v12, v10, v2, v12, v4}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 897
    .line 898
    .line 899
    invoke-static {v11, v14, v2, v5, v14}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 900
    .line 901
    .line 902
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 903
    .line 904
    .line 905
    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 906
    .line 907
    .line 908
    :cond_6
    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 909
    .line 910
    .line 911
    sget-object v1, Ljz;->V:Ljz;

    .line 912
    .line 913
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 914
    .line 915
    .line 916
    if-eqz v18, :cond_a

    .line 917
    .line 918
    sget-object v2, Landroidx/camera/camera2/compat/quirk/ExtraSupportedSurfaceCombinationsQuirk;->a:Lyd1;

    .line 919
    .line 920
    sget-object v2, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    .line 921
    .line 922
    const-string v4, "heroqltevzw"

    .line 923
    .line 924
    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 925
    .line 926
    .line 927
    move-result v4

    .line 928
    if-nez v4, :cond_9

    .line 929
    .line 930
    const-string v4, "heroqltetmo"

    .line 931
    .line 932
    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 933
    .line 934
    .line 935
    move-result v2

    .line 936
    if-eqz v2, :cond_7

    .line 937
    .line 938
    goto :goto_5

    .line 939
    :cond_7
    invoke-static {}, Lkc2;->a()Z

    .line 940
    .line 941
    .line 942
    move-result v2

    .line 943
    if-nez v2, :cond_8

    .line 944
    .line 945
    invoke-static {}, Lkc2;->b()Z

    .line 946
    .line 947
    .line 948
    move-result v2

    .line 949
    if-eqz v2, :cond_a

    .line 950
    .line 951
    :cond_8
    sget-object v1, Landroidx/camera/camera2/compat/quirk/ExtraSupportedSurfaceCombinationsQuirk;->b:Lyd1;

    .line 952
    .line 953
    invoke-static {v1}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 954
    .line 955
    .line 956
    move-result-object v1

    .line 957
    goto :goto_6

    .line 958
    :cond_9
    :goto_5
    new-instance v1, Ljava/util/ArrayList;

    .line 959
    .line 960
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 961
    .line 962
    .line 963
    const-string v2, "1"

    .line 964
    .line 965
    invoke-static {v3, v2}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 966
    .line 967
    .line 968
    move-result v2

    .line 969
    if-eqz v2, :cond_a

    .line 970
    .line 971
    sget-object v2, Landroidx/camera/camera2/compat/quirk/ExtraSupportedSurfaceCombinationsQuirk;->a:Lyd1;

    .line 972
    .line 973
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 974
    .line 975
    .line 976
    :cond_a
    :goto_6
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 977
    .line 978
    .line 979
    iget-boolean v1, v0, Lxd1;->s:Z

    .line 980
    .line 981
    if-eqz v1, :cond_b

    .line 982
    .line 983
    new-instance v1, Ljava/util/ArrayList;

    .line 984
    .line 985
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 986
    .line 987
    .line 988
    new-instance v2, Lyd1;

    .line 989
    .line 990
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 991
    .line 992
    .line 993
    sget-object v3, Lzd1;->ULTRA_MAXIMUM:Lzd1;

    .line 994
    .line 995
    invoke-static {v9, v3, v2, v12, v10}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 996
    .line 997
    .line 998
    sget-object v4, Lzd1;->RECORD:Lzd1;

    .line 999
    .line 1000
    invoke-static {v12, v4}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1001
    .line 1002
    .line 1003
    move-result-object v5

    .line 1004
    invoke-virtual {v2, v5}, Lyd1;->a(Lde1;)V

    .line 1005
    .line 1006
    .line 1007
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1008
    .line 1009
    .line 1010
    new-instance v2, Lyd1;

    .line 1011
    .line 1012
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1013
    .line 1014
    .line 1015
    invoke-static {v11, v3, v2, v12, v10}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1016
    .line 1017
    .line 1018
    invoke-static {v12, v4}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1019
    .line 1020
    .line 1021
    move-result-object v5

    .line 1022
    invoke-virtual {v2, v5}, Lyd1;->a(Lde1;)V

    .line 1023
    .line 1024
    .line 1025
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1026
    .line 1027
    .line 1028
    new-instance v2, Lyd1;

    .line 1029
    .line 1030
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1031
    .line 1032
    .line 1033
    sget-object v5, Lbe1;->RAW:Lbe1;

    .line 1034
    .line 1035
    invoke-static {v5, v3, v2, v12, v10}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1036
    .line 1037
    .line 1038
    invoke-static {v12, v4}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1039
    .line 1040
    .line 1041
    move-result-object v4

    .line 1042
    invoke-virtual {v2, v4}, Lyd1;->a(Lde1;)V

    .line 1043
    .line 1044
    .line 1045
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1046
    .line 1047
    .line 1048
    new-instance v2, Lyd1;

    .line 1049
    .line 1050
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1051
    .line 1052
    .line 1053
    invoke-static {v9, v3, v2, v12, v10}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1054
    .line 1055
    .line 1056
    invoke-static {v11, v14}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1057
    .line 1058
    .line 1059
    move-result-object v4

    .line 1060
    invoke-virtual {v2, v4}, Lyd1;->a(Lde1;)V

    .line 1061
    .line 1062
    .line 1063
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1064
    .line 1065
    .line 1066
    new-instance v2, Lyd1;

    .line 1067
    .line 1068
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1069
    .line 1070
    .line 1071
    invoke-static {v11, v3, v2, v12, v10}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1072
    .line 1073
    .line 1074
    invoke-static {v11, v14}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1075
    .line 1076
    .line 1077
    move-result-object v4

    .line 1078
    invoke-virtual {v2, v4}, Lyd1;->a(Lde1;)V

    .line 1079
    .line 1080
    .line 1081
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1082
    .line 1083
    .line 1084
    new-instance v2, Lyd1;

    .line 1085
    .line 1086
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1087
    .line 1088
    .line 1089
    invoke-static {v5, v3, v2, v12, v10}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1090
    .line 1091
    .line 1092
    invoke-static {v11, v14}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1093
    .line 1094
    .line 1095
    move-result-object v4

    .line 1096
    invoke-virtual {v2, v4}, Lyd1;->a(Lde1;)V

    .line 1097
    .line 1098
    .line 1099
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1100
    .line 1101
    .line 1102
    new-instance v2, Lyd1;

    .line 1103
    .line 1104
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1105
    .line 1106
    .line 1107
    invoke-static {v9, v3, v2, v12, v10}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1108
    .line 1109
    .line 1110
    invoke-static {v9, v14}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1111
    .line 1112
    .line 1113
    move-result-object v4

    .line 1114
    invoke-virtual {v2, v4}, Lyd1;->a(Lde1;)V

    .line 1115
    .line 1116
    .line 1117
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1118
    .line 1119
    .line 1120
    new-instance v2, Lyd1;

    .line 1121
    .line 1122
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1123
    .line 1124
    .line 1125
    invoke-static {v11, v3, v2, v12, v10}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1126
    .line 1127
    .line 1128
    invoke-static {v9, v14}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1129
    .line 1130
    .line 1131
    move-result-object v4

    .line 1132
    invoke-virtual {v2, v4}, Lyd1;->a(Lde1;)V

    .line 1133
    .line 1134
    .line 1135
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1136
    .line 1137
    .line 1138
    new-instance v2, Lyd1;

    .line 1139
    .line 1140
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1141
    .line 1142
    .line 1143
    invoke-static {v5, v3, v2, v12, v10}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1144
    .line 1145
    .line 1146
    invoke-static {v9, v14}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1147
    .line 1148
    .line 1149
    move-result-object v4

    .line 1150
    invoke-virtual {v2, v4}, Lyd1;->a(Lde1;)V

    .line 1151
    .line 1152
    .line 1153
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1154
    .line 1155
    .line 1156
    new-instance v2, Lyd1;

    .line 1157
    .line 1158
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1159
    .line 1160
    .line 1161
    invoke-static {v9, v3, v2, v12, v10}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1162
    .line 1163
    .line 1164
    invoke-static {v5, v14}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1165
    .line 1166
    .line 1167
    move-result-object v4

    .line 1168
    invoke-virtual {v2, v4}, Lyd1;->a(Lde1;)V

    .line 1169
    .line 1170
    .line 1171
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1172
    .line 1173
    .line 1174
    new-instance v2, Lyd1;

    .line 1175
    .line 1176
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1177
    .line 1178
    .line 1179
    invoke-static {v11, v3, v2, v12, v10}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1180
    .line 1181
    .line 1182
    invoke-static {v5, v14}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1183
    .line 1184
    .line 1185
    move-result-object v4

    .line 1186
    invoke-virtual {v2, v4}, Lyd1;->a(Lde1;)V

    .line 1187
    .line 1188
    .line 1189
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1190
    .line 1191
    .line 1192
    new-instance v2, Lyd1;

    .line 1193
    .line 1194
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1195
    .line 1196
    .line 1197
    invoke-static {v5, v3, v2, v12, v10}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1198
    .line 1199
    .line 1200
    invoke-static {v5, v14}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1201
    .line 1202
    .line 1203
    move-result-object v3

    .line 1204
    invoke-virtual {v2, v3}, Lyd1;->a(Lde1;)V

    .line 1205
    .line 1206
    .line 1207
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1208
    .line 1209
    .line 1210
    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1211
    .line 1212
    .line 1213
    :cond_b
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 1214
    .line 1215
    .line 1216
    move-result-object v1

    .line 1217
    const-string v2, "android.hardware.camera.concurrent"

    .line 1218
    .line 1219
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 1220
    .line 1221
    .line 1222
    move-result v1

    .line 1223
    iput-boolean v1, v0, Lxd1;->q:Z

    .line 1224
    .line 1225
    if-eqz v1, :cond_c

    .line 1226
    .line 1227
    new-instance v1, Ljava/util/ArrayList;

    .line 1228
    .line 1229
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1230
    .line 1231
    .line 1232
    new-instance v2, Lyd1;

    .line 1233
    .line 1234
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1235
    .line 1236
    .line 1237
    sget-object v3, Lzd1;->S1440P_4_3:Lzd1;

    .line 1238
    .line 1239
    invoke-static {v9, v3}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1240
    .line 1241
    .line 1242
    move-result-object v4

    .line 1243
    invoke-virtual {v2, v4}, Lyd1;->a(Lde1;)V

    .line 1244
    .line 1245
    .line 1246
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1247
    .line 1248
    .line 1249
    new-instance v2, Lyd1;

    .line 1250
    .line 1251
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1252
    .line 1253
    .line 1254
    invoke-static {v12, v3}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1255
    .line 1256
    .line 1257
    move-result-object v4

    .line 1258
    invoke-virtual {v2, v4}, Lyd1;->a(Lde1;)V

    .line 1259
    .line 1260
    .line 1261
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1262
    .line 1263
    .line 1264
    new-instance v2, Lyd1;

    .line 1265
    .line 1266
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1267
    .line 1268
    .line 1269
    invoke-static {v11, v3}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1270
    .line 1271
    .line 1272
    move-result-object v4

    .line 1273
    invoke-virtual {v2, v4}, Lyd1;->a(Lde1;)V

    .line 1274
    .line 1275
    .line 1276
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1277
    .line 1278
    .line 1279
    new-instance v2, Lyd1;

    .line 1280
    .line 1281
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1282
    .line 1283
    .line 1284
    sget-object v4, Lzd1;->S720P_16_9:Lzd1;

    .line 1285
    .line 1286
    invoke-static {v9, v4, v2, v11, v3}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1287
    .line 1288
    .line 1289
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 1290
    .line 1291
    .line 1292
    move-result-object v2

    .line 1293
    invoke-static {v12, v4, v2, v11, v3}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1294
    .line 1295
    .line 1296
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 1297
    .line 1298
    .line 1299
    move-result-object v2

    .line 1300
    invoke-static {v9, v4, v2, v9, v3}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1301
    .line 1302
    .line 1303
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 1304
    .line 1305
    .line 1306
    move-result-object v2

    .line 1307
    invoke-static {v9, v4, v2, v12, v3}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1308
    .line 1309
    .line 1310
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 1311
    .line 1312
    .line 1313
    move-result-object v2

    .line 1314
    invoke-static {v12, v4, v2, v9, v3}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1315
    .line 1316
    .line 1317
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 1318
    .line 1319
    .line 1320
    move-result-object v2

    .line 1321
    invoke-static {v12, v4, v2, v12, v3}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1322
    .line 1323
    .line 1324
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1325
    .line 1326
    .line 1327
    move-object/from16 v2, v24

    .line 1328
    .line 1329
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1330
    .line 1331
    .line 1332
    :cond_c
    move-object/from16 v1, v23

    .line 1333
    .line 1334
    iget-boolean v1, v1, Ld3;->V:Z

    .line 1335
    .line 1336
    if-eqz v1, :cond_d

    .line 1337
    .line 1338
    new-instance v1, Lyd1;

    .line 1339
    .line 1340
    invoke-direct {v1}, Lyd1;-><init>()V

    .line 1341
    .line 1342
    .line 1343
    invoke-static {v12, v14}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1344
    .line 1345
    .line 1346
    move-result-object v2

    .line 1347
    invoke-virtual {v1, v2}, Lyd1;->a(Lde1;)V

    .line 1348
    .line 1349
    .line 1350
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1351
    .line 1352
    new-instance v2, Lyd1;

    .line 1353
    .line 1354
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1355
    .line 1356
    .line 1357
    invoke-static {v9, v14}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1358
    .line 1359
    .line 1360
    move-result-object v3

    .line 1361
    invoke-virtual {v2, v3}, Lyd1;->a(Lde1;)V

    .line 1362
    .line 1363
    .line 1364
    new-instance v3, Lyd1;

    .line 1365
    .line 1366
    invoke-direct {v3}, Lyd1;-><init>()V

    .line 1367
    .line 1368
    .line 1369
    invoke-static {v12, v10}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1370
    .line 1371
    .line 1372
    move-result-object v4

    .line 1373
    invoke-virtual {v3, v4}, Lyd1;->a(Lde1;)V

    .line 1374
    .line 1375
    .line 1376
    invoke-static {v11, v14}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1377
    .line 1378
    .line 1379
    move-result-object v4

    .line 1380
    invoke-virtual {v3, v4}, Lyd1;->a(Lde1;)V

    .line 1381
    .line 1382
    .line 1383
    new-instance v4, Lyd1;

    .line 1384
    .line 1385
    invoke-direct {v4}, Lyd1;-><init>()V

    .line 1386
    .line 1387
    .line 1388
    invoke-static {v12, v10}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1389
    .line 1390
    .line 1391
    move-result-object v5

    .line 1392
    invoke-virtual {v4, v5}, Lyd1;->a(Lde1;)V

    .line 1393
    .line 1394
    .line 1395
    invoke-static {v9, v14}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1396
    .line 1397
    .line 1398
    move-result-object v5

    .line 1399
    invoke-virtual {v4, v5}, Lyd1;->a(Lde1;)V

    .line 1400
    .line 1401
    .line 1402
    new-instance v5, Lyd1;

    .line 1403
    .line 1404
    invoke-direct {v5}, Lyd1;-><init>()V

    .line 1405
    .line 1406
    .line 1407
    invoke-static {v9, v10}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1408
    .line 1409
    .line 1410
    move-result-object v6

    .line 1411
    invoke-virtual {v5, v6}, Lyd1;->a(Lde1;)V

    .line 1412
    .line 1413
    .line 1414
    invoke-static {v9, v14}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1415
    .line 1416
    .line 1417
    move-result-object v6

    .line 1418
    invoke-virtual {v5, v6}, Lyd1;->a(Lde1;)V

    .line 1419
    .line 1420
    .line 1421
    new-instance v6, Lyd1;

    .line 1422
    .line 1423
    invoke-direct {v6}, Lyd1;-><init>()V

    .line 1424
    .line 1425
    .line 1426
    invoke-static {v12, v10}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1427
    .line 1428
    .line 1429
    move-result-object v7

    .line 1430
    invoke-virtual {v6, v7}, Lyd1;->a(Lde1;)V

    .line 1431
    .line 1432
    .line 1433
    sget-object v7, Lzd1;->RECORD:Lzd1;

    .line 1434
    .line 1435
    invoke-static {v12, v7}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1436
    .line 1437
    .line 1438
    move-result-object v8

    .line 1439
    invoke-virtual {v6, v8}, Lyd1;->a(Lde1;)V

    .line 1440
    .line 1441
    .line 1442
    new-instance v8, Lyd1;

    .line 1443
    .line 1444
    invoke-direct {v8}, Lyd1;-><init>()V

    .line 1445
    .line 1446
    .line 1447
    invoke-static {v12, v10, v8, v12, v7}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1448
    .line 1449
    .line 1450
    invoke-static {v9, v7}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1451
    .line 1452
    .line 1453
    move-result-object v13

    .line 1454
    invoke-virtual {v8, v13}, Lyd1;->a(Lde1;)V

    .line 1455
    .line 1456
    .line 1457
    new-instance v13, Lyd1;

    .line 1458
    .line 1459
    invoke-direct {v13}, Lyd1;-><init>()V

    .line 1460
    .line 1461
    .line 1462
    invoke-static {v12, v10, v13, v12, v7}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1463
    .line 1464
    .line 1465
    invoke-static {v11, v7}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1466
    .line 1467
    .line 1468
    move-result-object v7

    .line 1469
    invoke-virtual {v13, v7}, Lyd1;->a(Lde1;)V

    .line 1470
    .line 1471
    .line 1472
    move-object/from16 v23, v1

    .line 1473
    .line 1474
    move-object/from16 v24, v2

    .line 1475
    .line 1476
    move-object/from16 v25, v3

    .line 1477
    .line 1478
    move-object/from16 v26, v4

    .line 1479
    .line 1480
    move-object/from16 v27, v5

    .line 1481
    .line 1482
    move-object/from16 v28, v6

    .line 1483
    .line 1484
    move-object/from16 v29, v8

    .line 1485
    .line 1486
    move-object/from16 v30, v13

    .line 1487
    .line 1488
    filled-new-array/range {v23 .. v30}, [Lyd1;

    .line 1489
    .line 1490
    .line 1491
    move-result-object v1

    .line 1492
    invoke-static {v1}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 1493
    .line 1494
    .line 1495
    move-result-object v1

    .line 1496
    move-object/from16 v2, v22

    .line 1497
    .line 1498
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1499
    .line 1500
    .line 1501
    :cond_d
    if-eqz p4, :cond_e

    .line 1502
    .line 1503
    new-instance v1, Ljava/util/ArrayList;

    .line 1504
    .line 1505
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1506
    .line 1507
    .line 1508
    new-instance v2, Lyd1;

    .line 1509
    .line 1510
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1511
    .line 1512
    .line 1513
    sget-object v3, Lzd1;->S1440P_4_3:Lzd1;

    .line 1514
    .line 1515
    invoke-static {v12, v3}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1516
    .line 1517
    .line 1518
    move-result-object v4

    .line 1519
    invoke-virtual {v2, v4}, Lyd1;->a(Lde1;)V

    .line 1520
    .line 1521
    .line 1522
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1523
    .line 1524
    .line 1525
    new-instance v2, Lyd1;

    .line 1526
    .line 1527
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1528
    .line 1529
    .line 1530
    invoke-static {v9, v3}, Lo00;->d(Lbe1;Lzd1;)Lde1;

    .line 1531
    .line 1532
    .line 1533
    move-result-object v4

    .line 1534
    invoke-virtual {v2, v4}, Lyd1;->a(Lde1;)V

    .line 1535
    .line 1536
    .line 1537
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1538
    .line 1539
    .line 1540
    new-instance v2, Lyd1;

    .line 1541
    .line 1542
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1543
    .line 1544
    .line 1545
    invoke-static {v12, v3, v2, v11, v14}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1546
    .line 1547
    .line 1548
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 1549
    .line 1550
    .line 1551
    move-result-object v2

    .line 1552
    invoke-static {v9, v3, v2, v11, v14}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1553
    .line 1554
    .line 1555
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 1556
    .line 1557
    .line 1558
    move-result-object v2

    .line 1559
    invoke-static {v12, v3, v2, v9, v14}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1560
    .line 1561
    .line 1562
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 1563
    .line 1564
    .line 1565
    move-result-object v2

    .line 1566
    invoke-static {v9, v3, v2, v9, v14}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1567
    .line 1568
    .line 1569
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 1570
    .line 1571
    .line 1572
    move-result-object v2

    .line 1573
    invoke-static {v12, v10, v2, v12, v3}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1574
    .line 1575
    .line 1576
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 1577
    .line 1578
    .line 1579
    move-result-object v2

    .line 1580
    invoke-static {v9, v10, v2, v12, v3}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1581
    .line 1582
    .line 1583
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 1584
    .line 1585
    .line 1586
    move-result-object v2

    .line 1587
    invoke-static {v12, v10, v2, v9, v3}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1588
    .line 1589
    .line 1590
    invoke-static {v1, v2}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 1591
    .line 1592
    .line 1593
    move-result-object v2

    .line 1594
    invoke-static {v9, v10, v2, v9, v3}, Lgp;->v(Lbe1;Lzd1;Lyd1;Lbe1;Lzd1;)V

    .line 1595
    .line 1596
    .line 1597
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1598
    .line 1599
    .line 1600
    move-object/from16 v2, v21

    .line 1601
    .line 1602
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1603
    .line 1604
    .line 1605
    :cond_e
    sget-object v1, Lvc1;->a:Lf7;

    .line 1606
    .line 1607
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1608
    .line 1609
    const/16 v2, 0x21

    .line 1610
    .line 1611
    const/4 v3, 0x0

    .line 1612
    if-ge v1, v2, :cond_10

    .line 1613
    .line 1614
    :cond_f
    :goto_7
    move v15, v3

    .line 1615
    goto :goto_8

    .line 1616
    :cond_10
    invoke-static {}, Ll1;->f()Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 1617
    .line 1618
    .line 1619
    move-result-object v4

    .line 1620
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1621
    .line 1622
    .line 1623
    move-object/from16 v5, v20

    .line 1624
    .line 1625
    invoke-virtual {v5, v4}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 1626
    .line 1627
    .line 1628
    move-result-object v4

    .line 1629
    check-cast v4, [J

    .line 1630
    .line 1631
    if-eqz v4, :cond_f

    .line 1632
    .line 1633
    array-length v4, v4

    .line 1634
    if-nez v4, :cond_11

    .line 1635
    .line 1636
    goto :goto_7

    .line 1637
    :cond_11
    const/4 v15, 0x1

    .line 1638
    :goto_8
    iput-boolean v15, v0, Lxd1;->r:Z

    .line 1639
    .line 1640
    if-eqz v15, :cond_12

    .line 1641
    .line 1642
    if-lt v1, v2, :cond_12

    .line 1643
    .line 1644
    new-instance v1, Lyd1;

    .line 1645
    .line 1646
    invoke-direct {v1}, Lyd1;-><init>()V

    .line 1647
    .line 1648
    .line 1649
    sget-object v2, Lzd1;->S1440P_4_3:Lzd1;

    .line 1650
    .line 1651
    sget-object v3, Ltc1;->PREVIEW_VIDEO_STILL:Ltc1;

    .line 1652
    .line 1653
    invoke-static {v12, v2, v3}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1654
    .line 1655
    .line 1656
    move-result-object v4

    .line 1657
    invoke-virtual {v1, v4}, Lyd1;->a(Lde1;)V

    .line 1658
    .line 1659
    .line 1660
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1661
    .line 1662
    new-instance v4, Lyd1;

    .line 1663
    .line 1664
    invoke-direct {v4}, Lyd1;-><init>()V

    .line 1665
    .line 1666
    .line 1667
    invoke-static {v9, v2, v3}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1668
    .line 1669
    .line 1670
    move-result-object v2

    .line 1671
    invoke-virtual {v4, v2}, Lyd1;->a(Lde1;)V

    .line 1672
    .line 1673
    .line 1674
    new-instance v2, Lyd1;

    .line 1675
    .line 1676
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1677
    .line 1678
    .line 1679
    sget-object v3, Lzd1;->RECORD:Lzd1;

    .line 1680
    .line 1681
    sget-object v5, Ltc1;->VIDEO_RECORD:Ltc1;

    .line 1682
    .line 1683
    invoke-static {v12, v3, v5}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1684
    .line 1685
    .line 1686
    move-result-object v6

    .line 1687
    invoke-virtual {v2, v6}, Lyd1;->a(Lde1;)V

    .line 1688
    .line 1689
    .line 1690
    new-instance v6, Lyd1;

    .line 1691
    .line 1692
    invoke-direct {v6}, Lyd1;-><init>()V

    .line 1693
    .line 1694
    .line 1695
    invoke-static {v9, v3, v5}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1696
    .line 1697
    .line 1698
    move-result-object v7

    .line 1699
    invoke-virtual {v6, v7}, Lyd1;->a(Lde1;)V

    .line 1700
    .line 1701
    .line 1702
    new-instance v7, Lyd1;

    .line 1703
    .line 1704
    invoke-direct {v7}, Lyd1;-><init>()V

    .line 1705
    .line 1706
    .line 1707
    sget-object v8, Ltc1;->STILL_CAPTURE:Ltc1;

    .line 1708
    .line 1709
    invoke-static {v11, v14, v8}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1710
    .line 1711
    .line 1712
    move-result-object v13

    .line 1713
    invoke-virtual {v7, v13}, Lyd1;->a(Lde1;)V

    .line 1714
    .line 1715
    .line 1716
    new-instance v13, Lyd1;

    .line 1717
    .line 1718
    invoke-direct {v13}, Lyd1;-><init>()V

    .line 1719
    .line 1720
    .line 1721
    invoke-static {v9, v14, v8}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1722
    .line 1723
    .line 1724
    move-result-object v15

    .line 1725
    invoke-virtual {v13, v15}, Lyd1;->a(Lde1;)V

    .line 1726
    .line 1727
    .line 1728
    new-instance v15, Lyd1;

    .line 1729
    .line 1730
    invoke-direct {v15}, Lyd1;-><init>()V

    .line 1731
    .line 1732
    .line 1733
    sget-object v0, Ltc1;->PREVIEW:Ltc1;

    .line 1734
    .line 1735
    move-object/from16 v20, v1

    .line 1736
    .line 1737
    invoke-static {v12, v10, v0}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1738
    .line 1739
    .line 1740
    move-result-object v1

    .line 1741
    invoke-virtual {v15, v1}, Lyd1;->a(Lde1;)V

    .line 1742
    .line 1743
    .line 1744
    invoke-static {v11, v14, v8}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1745
    .line 1746
    .line 1747
    move-result-object v1

    .line 1748
    invoke-virtual {v15, v1}, Lyd1;->a(Lde1;)V

    .line 1749
    .line 1750
    .line 1751
    new-instance v1, Lyd1;

    .line 1752
    .line 1753
    invoke-direct {v1}, Lyd1;-><init>()V

    .line 1754
    .line 1755
    .line 1756
    move-object/from16 v22, v2

    .line 1757
    .line 1758
    invoke-static {v12, v10, v0}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1759
    .line 1760
    .line 1761
    move-result-object v2

    .line 1762
    invoke-virtual {v1, v2}, Lyd1;->a(Lde1;)V

    .line 1763
    .line 1764
    .line 1765
    invoke-static {v9, v14, v8}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1766
    .line 1767
    .line 1768
    move-result-object v2

    .line 1769
    invoke-virtual {v1, v2}, Lyd1;->a(Lde1;)V

    .line 1770
    .line 1771
    .line 1772
    new-instance v2, Lyd1;

    .line 1773
    .line 1774
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1775
    .line 1776
    .line 1777
    move-object/from16 v27, v1

    .line 1778
    .line 1779
    invoke-static {v12, v10, v0}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1780
    .line 1781
    .line 1782
    move-result-object v1

    .line 1783
    invoke-virtual {v2, v1}, Lyd1;->a(Lde1;)V

    .line 1784
    .line 1785
    .line 1786
    invoke-static {v12, v3, v5}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1787
    .line 1788
    .line 1789
    move-result-object v1

    .line 1790
    invoke-virtual {v2, v1}, Lyd1;->a(Lde1;)V

    .line 1791
    .line 1792
    .line 1793
    new-instance v1, Lyd1;

    .line 1794
    .line 1795
    invoke-direct {v1}, Lyd1;-><init>()V

    .line 1796
    .line 1797
    .line 1798
    move-object/from16 v28, v2

    .line 1799
    .line 1800
    invoke-static {v12, v10, v0}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1801
    .line 1802
    .line 1803
    move-result-object v2

    .line 1804
    invoke-virtual {v1, v2}, Lyd1;->a(Lde1;)V

    .line 1805
    .line 1806
    .line 1807
    invoke-static {v9, v3, v5}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1808
    .line 1809
    .line 1810
    move-result-object v2

    .line 1811
    invoke-virtual {v1, v2}, Lyd1;->a(Lde1;)V

    .line 1812
    .line 1813
    .line 1814
    new-instance v2, Lyd1;

    .line 1815
    .line 1816
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1817
    .line 1818
    .line 1819
    move-object/from16 v29, v1

    .line 1820
    .line 1821
    invoke-static {v12, v10, v0}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1822
    .line 1823
    .line 1824
    move-result-object v1

    .line 1825
    invoke-virtual {v2, v1}, Lyd1;->a(Lde1;)V

    .line 1826
    .line 1827
    .line 1828
    invoke-static {v9, v10, v0}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1829
    .line 1830
    .line 1831
    move-result-object v1

    .line 1832
    invoke-virtual {v2, v1}, Lyd1;->a(Lde1;)V

    .line 1833
    .line 1834
    .line 1835
    new-instance v1, Lyd1;

    .line 1836
    .line 1837
    invoke-direct {v1}, Lyd1;-><init>()V

    .line 1838
    .line 1839
    .line 1840
    move-object/from16 v30, v2

    .line 1841
    .line 1842
    invoke-static {v12, v10, v0}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1843
    .line 1844
    .line 1845
    move-result-object v2

    .line 1846
    invoke-static {v1, v2, v12, v3, v5}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 1847
    .line 1848
    .line 1849
    invoke-static {v11, v3, v8}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1850
    .line 1851
    .line 1852
    move-result-object v2

    .line 1853
    invoke-virtual {v1, v2}, Lyd1;->a(Lde1;)V

    .line 1854
    .line 1855
    .line 1856
    new-instance v2, Lyd1;

    .line 1857
    .line 1858
    invoke-direct {v2}, Lyd1;-><init>()V

    .line 1859
    .line 1860
    .line 1861
    move-object/from16 v31, v1

    .line 1862
    .line 1863
    invoke-static {v12, v10, v0}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1864
    .line 1865
    .line 1866
    move-result-object v1

    .line 1867
    invoke-static {v2, v1, v9, v3, v5}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 1868
    .line 1869
    .line 1870
    invoke-static {v11, v3, v8}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1871
    .line 1872
    .line 1873
    move-result-object v1

    .line 1874
    invoke-virtual {v2, v1}, Lyd1;->a(Lde1;)V

    .line 1875
    .line 1876
    .line 1877
    new-instance v1, Lyd1;

    .line 1878
    .line 1879
    invoke-direct {v1}, Lyd1;-><init>()V

    .line 1880
    .line 1881
    .line 1882
    invoke-static {v12, v10, v0}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1883
    .line 1884
    .line 1885
    move-result-object v3

    .line 1886
    invoke-static {v1, v3, v9, v10, v0}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 1887
    .line 1888
    .line 1889
    invoke-static {v11, v14, v8}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 1890
    .line 1891
    .line 1892
    move-result-object v0

    .line 1893
    invoke-virtual {v1, v0}, Lyd1;->a(Lde1;)V

    .line 1894
    .line 1895
    .line 1896
    move-object/from16 v33, v1

    .line 1897
    .line 1898
    move-object/from16 v32, v2

    .line 1899
    .line 1900
    move-object/from16 v21, v4

    .line 1901
    .line 1902
    move-object/from16 v23, v6

    .line 1903
    .line 1904
    move-object/from16 v24, v7

    .line 1905
    .line 1906
    move-object/from16 v25, v13

    .line 1907
    .line 1908
    move-object/from16 v26, v15

    .line 1909
    .line 1910
    filled-new-array/range {v20 .. v33}, [Lyd1;

    .line 1911
    .line 1912
    .line 1913
    move-result-object v0

    .line 1914
    invoke-static {v0}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 1915
    .line 1916
    .line 1917
    move-result-object v0

    .line 1918
    move-object/from16 v1, v19

    .line 1919
    .line 1920
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1921
    .line 1922
    .line 1923
    :cond_12
    invoke-virtual/range {p0 .. p0}, Lxd1;->b()V

    .line 1924
    .line 1925
    .line 1926
    return-void
.end method

.method public static c(Landroid/util/Range;I[Landroid/util/Range;)Landroid/util/Range;
    .locals 19

    .line 1
    move/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    sget-object v2, Lh8;->h:Landroid/util/Range;

    .line 6
    .line 7
    move-object/from16 v3, p0

    .line 8
    .line 9
    invoke-static {v3, v2}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v4

    .line 13
    if-eqz v4, :cond_0

    .line 14
    .line 15
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    return-object v2

    .line 19
    :cond_0
    if-nez v1, :cond_1

    .line 20
    .line 21
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    .line 23
    .line 24
    return-object v2

    .line 25
    :cond_1
    new-instance v4, Landroid/util/Range;

    .line 26
    .line 27
    invoke-virtual {v3}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    check-cast v5, Ljava/lang/Number;

    .line 35
    .line 36
    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    .line 37
    .line 38
    .line 39
    move-result v5

    .line 40
    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    .line 41
    .line 42
    .line 43
    move-result v5

    .line 44
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 45
    .line 46
    .line 47
    move-result-object v5

    .line 48
    invoke-virtual {v3}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 49
    .line 50
    .line 51
    move-result-object v3

    .line 52
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 53
    .line 54
    .line 55
    check-cast v3, Ljava/lang/Number;

    .line 56
    .line 57
    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    .line 58
    .line 59
    .line 60
    move-result v3

    .line 61
    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    .line 62
    .line 63
    .line 64
    move-result v3

    .line 65
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    invoke-direct {v4, v5, v3}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    .line 70
    .line 71
    .line 72
    array-length v3, v1

    .line 73
    const/4 v5, 0x0

    .line 74
    move v6, v5

    .line 75
    :goto_0
    if-ge v5, v3, :cond_f

    .line 76
    .line 77
    aget-object v7, v1, v5

    .line 78
    .line 79
    invoke-virtual {v7}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    .line 80
    .line 81
    .line 82
    move-result-object v8

    .line 83
    check-cast v8, Ljava/lang/Number;

    .line 84
    .line 85
    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    .line 86
    .line 87
    .line 88
    move-result v8

    .line 89
    if-ge v0, v8, :cond_2

    .line 90
    .line 91
    goto/16 :goto_3

    .line 92
    .line 93
    :cond_2
    sget-object v8, Lh8;->h:Landroid/util/Range;

    .line 94
    .line 95
    invoke-static {v2, v8}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    move-result v8

    .line 99
    if-eqz v8, :cond_3

    .line 100
    .line 101
    move-object v2, v7

    .line 102
    :cond_3
    invoke-virtual {v7, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    move-result v8

    .line 106
    if-eqz v8, :cond_4

    .line 107
    .line 108
    move-object v2, v7

    .line 109
    goto/16 :goto_4

    .line 110
    .line 111
    :cond_4
    :try_start_0
    invoke-virtual {v7, v4}, Landroid/util/Range;->intersect(Landroid/util/Range;)Landroid/util/Range;

    .line 112
    .line 113
    .line 114
    move-result-object v8

    .line 115
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 116
    .line 117
    .line 118
    invoke-static {v8}, Lxd1;->h(Landroid/util/Range;)I

    .line 119
    .line 120
    .line 121
    move-result v8

    .line 122
    if-nez v6, :cond_5

    .line 123
    .line 124
    move-object v2, v7

    .line 125
    move v6, v8

    .line 126
    goto/16 :goto_3

    .line 127
    .line 128
    :cond_5
    if-lt v8, v6, :cond_e

    .line 129
    .line 130
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 131
    .line 132
    .line 133
    invoke-virtual {v2, v4}, Landroid/util/Range;->intersect(Landroid/util/Range;)Landroid/util/Range;

    .line 134
    .line 135
    .line 136
    move-result-object v8

    .line 137
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 138
    .line 139
    .line 140
    invoke-static {v8}, Lxd1;->h(Landroid/util/Range;)I

    .line 141
    .line 142
    .line 143
    move-result v8

    .line 144
    int-to-double v8, v8

    .line 145
    invoke-virtual {v7, v4}, Landroid/util/Range;->intersect(Landroid/util/Range;)Landroid/util/Range;

    .line 146
    .line 147
    .line 148
    move-result-object v10

    .line 149
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 150
    .line 151
    .line 152
    invoke-static {v10}, Lxd1;->h(Landroid/util/Range;)I

    .line 153
    .line 154
    .line 155
    move-result v10

    .line 156
    int-to-double v10, v10

    .line 157
    invoke-static {v7}, Lxd1;->h(Landroid/util/Range;)I

    .line 158
    .line 159
    .line 160
    move-result v12

    .line 161
    int-to-double v12, v12

    .line 162
    div-double v12, v10, v12

    .line 163
    .line 164
    invoke-static {v2}, Lxd1;->h(Landroid/util/Range;)I

    .line 165
    .line 166
    .line 167
    move-result v14

    .line 168
    int-to-double v14, v14

    .line 169
    div-double v14, v8, v14

    .line 170
    .line 171
    cmpl-double v16, v10, v8

    .line 172
    .line 173
    const-wide/high16 v17, 0x3fe0000000000000L    # 0.5

    .line 174
    .line 175
    if-lez v16, :cond_6

    .line 176
    .line 177
    cmpl-double v8, v12, v17

    .line 178
    .line 179
    if-gez v8, :cond_9

    .line 180
    .line 181
    cmpl-double v8, v12, v14

    .line 182
    .line 183
    if-ltz v8, :cond_a

    .line 184
    .line 185
    goto :goto_1

    .line 186
    :cond_6
    cmpg-double v8, v10, v8

    .line 187
    .line 188
    if-nez v8, :cond_8

    .line 189
    .line 190
    cmpl-double v8, v12, v14

    .line 191
    .line 192
    if-lez v8, :cond_7

    .line 193
    .line 194
    goto :goto_1

    .line 195
    :cond_7
    cmpg-double v8, v12, v14

    .line 196
    .line 197
    if-nez v8, :cond_a

    .line 198
    .line 199
    invoke-virtual {v7}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    .line 200
    .line 201
    .line 202
    move-result-object v8

    .line 203
    check-cast v8, Ljava/lang/Number;

    .line 204
    .line 205
    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    .line 206
    .line 207
    .line 208
    move-result v8

    .line 209
    invoke-virtual {v2}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    .line 210
    .line 211
    .line 212
    move-result-object v9

    .line 213
    check-cast v9, Ljava/lang/Number;

    .line 214
    .line 215
    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    .line 216
    .line 217
    .line 218
    move-result v9

    .line 219
    if-le v8, v9, :cond_a

    .line 220
    .line 221
    goto :goto_1

    .line 222
    :cond_8
    cmpg-double v8, v14, v17

    .line 223
    .line 224
    if-gez v8, :cond_a

    .line 225
    .line 226
    cmpl-double v8, v12, v14

    .line 227
    .line 228
    if-lez v8, :cond_a

    .line 229
    .line 230
    :cond_9
    :goto_1
    move-object v2, v7

    .line 231
    :cond_a
    invoke-virtual {v4, v2}, Landroid/util/Range;->intersect(Landroid/util/Range;)Landroid/util/Range;

    .line 232
    .line 233
    .line 234
    move-result-object v8

    .line 235
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 236
    .line 237
    .line 238
    invoke-static {v8}, Lxd1;->h(Landroid/util/Range;)I

    .line 239
    .line 240
    .line 241
    move-result v6
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 242
    goto :goto_3

    .line 243
    :catch_0
    if-eqz v6, :cond_b

    .line 244
    .line 245
    goto :goto_3

    .line 246
    :cond_b
    invoke-static {v7, v4}, Lxd1;->g(Landroid/util/Range;Landroid/util/Range;)I

    .line 247
    .line 248
    .line 249
    move-result v8

    .line 250
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 251
    .line 252
    .line 253
    invoke-static {v2, v4}, Lxd1;->g(Landroid/util/Range;Landroid/util/Range;)I

    .line 254
    .line 255
    .line 256
    move-result v9

    .line 257
    if-ge v8, v9, :cond_c

    .line 258
    .line 259
    goto :goto_2

    .line 260
    :cond_c
    invoke-static {v7, v4}, Lxd1;->g(Landroid/util/Range;Landroid/util/Range;)I

    .line 261
    .line 262
    .line 263
    move-result v8

    .line 264
    invoke-static {v2, v4}, Lxd1;->g(Landroid/util/Range;Landroid/util/Range;)I

    .line 265
    .line 266
    .line 267
    move-result v9

    .line 268
    if-ne v8, v9, :cond_e

    .line 269
    .line 270
    invoke-virtual {v7}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    .line 271
    .line 272
    .line 273
    move-result-object v8

    .line 274
    check-cast v8, Ljava/lang/Number;

    .line 275
    .line 276
    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    .line 277
    .line 278
    .line 279
    move-result v8

    .line 280
    invoke-virtual {v2}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 281
    .line 282
    .line 283
    move-result-object v9

    .line 284
    check-cast v9, Ljava/lang/Number;

    .line 285
    .line 286
    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    .line 287
    .line 288
    .line 289
    move-result v9

    .line 290
    if-le v8, v9, :cond_d

    .line 291
    .line 292
    goto :goto_2

    .line 293
    :cond_d
    invoke-static {v7}, Lxd1;->h(Landroid/util/Range;)I

    .line 294
    .line 295
    .line 296
    move-result v8

    .line 297
    invoke-static {v2}, Lxd1;->h(Landroid/util/Range;)I

    .line 298
    .line 299
    .line 300
    move-result v9

    .line 301
    if-ge v8, v9, :cond_e

    .line 302
    .line 303
    :goto_2
    move-object v2, v7

    .line 304
    :cond_e
    :goto_3
    add-int/lit8 v5, v5, 0x1

    .line 305
    .line 306
    goto/16 :goto_0

    .line 307
    .line 308
    :cond_f
    :goto_4
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 309
    .line 310
    .line 311
    return-object v2
.end method

.method public static e(Landroid/hardware/camera2/params/StreamConfigurationMap;IZLandroid/util/Rational;)Landroid/util/Size;
    .locals 8

    .line 1
    const/16 v0, 0x22

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-ne p1, v0, :cond_1

    .line 5
    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    :try_start_0
    const-class v0, Landroid/graphics/SurfaceTexture;

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    goto :goto_0

    .line 15
    :catchall_0
    move-exception v0

    .line 16
    goto :goto_1

    .line 17
    :cond_0
    move-object v0, v1

    .line 18
    goto :goto_0

    .line 19
    :cond_1
    if-eqz p0, :cond_0

    .line 20
    .line 21
    invoke-virtual {p0, p1}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    :goto_0
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    goto :goto_2

    .line 30
    :goto_1
    new-instance v2, Lkotlin/Result$Failure;

    .line 31
    .line 32
    invoke-direct {v2, v0}, Lkotlin/Result$Failure;-><init>(Ljava/lang/Throwable;)V

    .line 33
    .line 34
    .line 35
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    :goto_2
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    if-eqz v2, :cond_2

    .line 44
    .line 45
    move-object v0, v1

    .line 46
    :cond_2
    check-cast v0, [Landroid/util/Size;

    .line 47
    .line 48
    const/4 v2, 0x0

    .line 49
    if-eqz v0, :cond_5

    .line 50
    .line 51
    if-eqz p3, :cond_6

    .line 52
    .line 53
    new-instance v3, Ljava/util/ArrayList;

    .line 54
    .line 55
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 56
    .line 57
    .line 58
    array-length v4, v0

    .line 59
    move v5, v2

    .line 60
    :goto_3
    if-ge v5, v4, :cond_4

    .line 61
    .line 62
    aget-object v6, v0, v5

    .line 63
    .line 64
    invoke-static {p3, v6}, Lg5;->a(Landroid/util/Rational;Landroid/util/Size;)Z

    .line 65
    .line 66
    .line 67
    move-result v7

    .line 68
    if-eqz v7, :cond_3

    .line 69
    .line 70
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    :cond_3
    add-int/lit8 v5, v5, 0x1

    .line 74
    .line 75
    goto :goto_3

    .line 76
    :cond_4
    new-array p3, v2, [Landroid/util/Size;

    .line 77
    .line 78
    invoke-virtual {v3, p3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object p3

    .line 82
    move-object v0, p3

    .line 83
    check-cast v0, [Landroid/util/Size;

    .line 84
    .line 85
    goto :goto_4

    .line 86
    :cond_5
    move-object v0, v1

    .line 87
    :cond_6
    :goto_4
    if-eqz v0, :cond_b

    .line 88
    .line 89
    array-length p3, v0

    .line 90
    if-nez p3, :cond_7

    .line 91
    .line 92
    goto :goto_6

    .line 93
    :cond_7
    new-instance p3, Lym;

    .line 94
    .line 95
    invoke-direct {p3, v2}, Lym;-><init>(Z)V

    .line 96
    .line 97
    .line 98
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 103
    .line 104
    .line 105
    invoke-static {v0, p3}, Ljava/util/Collections;->max(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    check-cast v0, Landroid/util/Size;

    .line 110
    .line 111
    sget-object v2, Lla1;->a:Landroid/util/Size;

    .line 112
    .line 113
    if-eqz p2, :cond_a

    .line 114
    .line 115
    if-eqz p0, :cond_8

    .line 116
    .line 117
    invoke-virtual {p0, p1}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getHighResolutionOutputSizes(I)[Landroid/util/Size;

    .line 118
    .line 119
    .line 120
    move-result-object v1

    .line 121
    :cond_8
    if-eqz v1, :cond_a

    .line 122
    .line 123
    array-length p0, v1

    .line 124
    if-nez p0, :cond_9

    .line 125
    .line 126
    goto :goto_5

    .line 127
    :cond_9
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 132
    .line 133
    .line 134
    invoke-static {p0, p3}, Ljava/util/Collections;->max(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    move-result-object p0

    .line 138
    move-object v2, p0

    .line 139
    check-cast v2, Landroid/util/Size;

    .line 140
    .line 141
    :cond_a
    :goto_5
    filled-new-array {v0, v2}, [Landroid/util/Size;

    .line 142
    .line 143
    .line 144
    move-result-object p0

    .line 145
    invoke-static {p0}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 146
    .line 147
    .line 148
    move-result-object p0

    .line 149
    invoke-static {p0, p3}, Ljava/util/Collections;->max(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    .line 150
    .line 151
    .line 152
    move-result-object p0

    .line 153
    check-cast p0, Landroid/util/Size;

    .line 154
    .line 155
    return-object p0

    .line 156
    :cond_b
    :goto_6
    return-object v1
.end method

.method public static g(Landroid/util/Range;Landroid/util/Range;)I
    .locals 2

    .line 1
    invoke-virtual {p1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0, v0}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_1

    .line 10
    .line 11
    invoke-virtual {p1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {p0, v0}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-nez v0, :cond_1

    .line 20
    .line 21
    invoke-virtual {p0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    check-cast v0, Ljava/lang/Number;

    .line 26
    .line 27
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    invoke-virtual {p1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    check-cast v1, Ljava/lang/Number;

    .line 36
    .line 37
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    if-le v0, v1, :cond_0

    .line 42
    .line 43
    invoke-virtual {p0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    check-cast p0, Ljava/lang/Number;

    .line 48
    .line 49
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    .line 50
    .line 51
    .line 52
    move-result p0

    .line 53
    invoke-virtual {p1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 58
    .line 59
    .line 60
    check-cast p1, Ljava/lang/Number;

    .line 61
    .line 62
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    .line 63
    .line 64
    .line 65
    move-result p1

    .line 66
    sub-int/2addr p0, p1

    .line 67
    return p0

    .line 68
    :cond_0
    invoke-virtual {p1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    check-cast p1, Ljava/lang/Number;

    .line 73
    .line 74
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    .line 75
    .line 76
    .line 77
    move-result p1

    .line 78
    invoke-virtual {p0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 83
    .line 84
    .line 85
    check-cast p0, Ljava/lang/Number;

    .line 86
    .line 87
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    .line 88
    .line 89
    .line 90
    move-result p0

    .line 91
    sub-int/2addr p1, p0

    .line 92
    return p1

    .line 93
    :cond_1
    const-string p0, "Ranges must not intersect"

    .line 94
    .line 95
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    const/4 p0, 0x0

    .line 99
    return p0
.end method

.method public static h(Landroid/util/Range;)I
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Ljava/lang/Number;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    invoke-virtual {p0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    check-cast p0, Ljava/lang/Number;

    .line 19
    .line 20
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    sub-int/2addr v0, p0

    .line 25
    add-int/lit8 v0, v0, 0x1

    .line 26
    .line 27
    return v0
.end method

.method public static n(Landroid/util/Range;Landroid/util/Range;Z)Landroid/util/Range;
    .locals 2

    .line 1
    sget-object v0, Lh8;->h:Landroid/util/Range;

    .line 2
    .line 3
    invoke-static {p1, v0}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    invoke-static {p0, v0}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    return-object v0

    .line 19
    :cond_0
    invoke-static {p1, v0}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-eqz v1, :cond_1

    .line 24
    .line 25
    return-object p0

    .line 26
    :cond_1
    invoke-static {p0, v0}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-eqz v0, :cond_2

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_2
    if-eqz p2, :cond_3

    .line 34
    .line 35
    invoke-static {p0, p1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    const-string p2, "All targetFrameRate should be the same if strict fps is required"

    .line 40
    .line 41
    invoke-static {p2, p1}, Lng2;->f(Ljava/lang/String;Z)V

    .line 42
    .line 43
    .line 44
    return-object p0

    .line 45
    :cond_3
    :try_start_0
    invoke-virtual {p1, p0}, Landroid/util/Range;->intersect(Landroid/util/Range;)Landroid/util/Range;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 50
    .line 51
    .line 52
    return-object p0

    .line 53
    :catch_0
    :goto_0
    return-object p1
.end method


# virtual methods
.method public final a(Lvd1;Ljava/util/ArrayList;Ljava/util/Map;Ljava/util/List;Ljava/util/List;)Z
    .locals 23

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
    move-object/from16 v3, p4

    .line 8
    .line 9
    const/4 v4, 0x2

    .line 10
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 11
    .line 12
    .line 13
    move-result-object v5

    .line 14
    iget-object v6, v1, Lvd1;->d:Lll1;

    .line 15
    .line 16
    iget-boolean v7, v1, Lvd1;->h:Z

    .line 17
    .line 18
    iget-object v8, v0, Lxd1;->l:Ljava/util/LinkedHashMap;

    .line 19
    .line 20
    invoke-interface {v8, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result v9

    .line 24
    const-string v10, "Required value was null."

    .line 25
    .line 26
    if-eqz v9, :cond_0

    .line 27
    .line 28
    invoke-virtual {v8, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v8

    .line 32
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    .line 34
    .line 35
    check-cast v8, Ljava/util/List;

    .line 36
    .line 37
    move-object/from16 v20, v5

    .line 38
    .line 39
    move/from16 v18, v7

    .line 40
    .line 41
    move-object/from16 v19, v10

    .line 42
    .line 43
    const/16 v16, 0x0

    .line 44
    .line 45
    goto/16 :goto_5

    .line 46
    .line 47
    :cond_0
    new-instance v9, Ljava/util/ArrayList;

    .line 48
    .line 49
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 50
    .line 51
    .line 52
    iget v13, v1, Lvd1;->a:I

    .line 53
    .line 54
    if-eqz v7, :cond_4

    .line 55
    .line 56
    sget-object v13, Lzd0;->a:Lcf1;

    .line 57
    .line 58
    iget-object v13, v0, Lxd1;->a:Lcg;

    .line 59
    .line 60
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    new-instance v14, Ljava/util/ArrayList;

    .line 67
    .line 68
    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 69
    .line 70
    .line 71
    sget v15, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 72
    .line 73
    const/16 v16, 0x0

    .line 74
    .line 75
    const/16 v11, 0x23

    .line 76
    .line 77
    if-lt v15, v11, :cond_3

    .line 78
    .line 79
    invoke-static {}, Lu3;->s()Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 80
    .line 81
    .line 82
    move-result-object v15

    .line 83
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 84
    .line 85
    .line 86
    check-cast v13, Lfc;

    .line 87
    .line 88
    invoke-virtual {v13, v15}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v13

    .line 92
    if-eqz v13, :cond_2

    .line 93
    .line 94
    check-cast v13, Ljava/lang/Number;

    .line 95
    .line 96
    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    .line 97
    .line 98
    .line 99
    move-result v13

    .line 100
    if-lt v13, v11, :cond_1

    .line 101
    .line 102
    sget-object v11, Lll1;->ON:Lll1;

    .line 103
    .line 104
    if-eq v6, v11, :cond_1

    .line 105
    .line 106
    sget-object v11, Lzd0;->a:Lcf1;

    .line 107
    .line 108
    invoke-virtual {v11}, Lcf1;->getValue()Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    move-result-object v11

    .line 112
    check-cast v11, Ljava/util/List;

    .line 113
    .line 114
    invoke-virtual {v14, v11}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 115
    .line 116
    .line 117
    :cond_1
    const/16 v11, 0x24

    .line 118
    .line 119
    if-lt v13, v11, :cond_3

    .line 120
    .line 121
    sget-object v11, Lll1;->PREVIEW:Lll1;

    .line 122
    .line 123
    if-eq v6, v11, :cond_3

    .line 124
    .line 125
    sget-object v11, Lzd0;->b:Lcf1;

    .line 126
    .line 127
    invoke-virtual {v11}, Lcf1;->getValue()Ljava/lang/Object;

    .line 128
    .line 129
    .line 130
    move-result-object v11

    .line 131
    check-cast v11, Ljava/util/List;

    .line 132
    .line 133
    invoke-virtual {v14, v11}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 134
    .line 135
    .line 136
    goto :goto_0

    .line 137
    :cond_2
    invoke-static {v10}, Lb5;->v(Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    return v16

    .line 141
    :cond_3
    :goto_0
    invoke-virtual {v9, v14}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 142
    .line 143
    .line 144
    move-object/from16 v20, v5

    .line 145
    .line 146
    move/from16 v18, v7

    .line 147
    .line 148
    move-object/from16 v19, v10

    .line 149
    .line 150
    goto/16 :goto_3

    .line 151
    .line 152
    :cond_4
    const/16 v16, 0x0

    .line 153
    .line 154
    iget-boolean v11, v1, Lvd1;->e:Z

    .line 155
    .line 156
    if-eqz v11, :cond_6

    .line 157
    .line 158
    iget-object v11, v0, Lxd1;->n:Ljava/util/ArrayList;

    .line 159
    .line 160
    invoke-virtual {v11}, Ljava/util/ArrayList;->isEmpty()Z

    .line 161
    .line 162
    .line 163
    move-result v14

    .line 164
    if-eqz v14, :cond_5

    .line 165
    .line 166
    sget-object v14, Lzd0;->a:Lcf1;

    .line 167
    .line 168
    new-instance v14, Ljava/util/ArrayList;

    .line 169
    .line 170
    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 171
    .line 172
    .line 173
    new-instance v15, Lyd1;

    .line 174
    .line 175
    invoke-direct {v15}, Lyd1;-><init>()V

    .line 176
    .line 177
    .line 178
    sget-object v17, Lde1;->e:Ltc1;

    .line 179
    .line 180
    sget-object v4, Lbe1;->JPEG_R:Lbe1;

    .line 181
    .line 182
    sget-object v12, Lzd1;->MAXIMUM:Lzd1;

    .line 183
    .line 184
    move/from16 v18, v7

    .line 185
    .line 186
    sget-object v7, Lde1;->e:Ltc1;

    .line 187
    .line 188
    move-object/from16 v19, v10

    .line 189
    .line 190
    invoke-static {v4, v12, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 191
    .line 192
    .line 193
    move-result-object v10

    .line 194
    invoke-virtual {v15, v10}, Lyd1;->a(Lde1;)V

    .line 195
    .line 196
    .line 197
    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 198
    .line 199
    .line 200
    new-instance v10, Lyd1;

    .line 201
    .line 202
    invoke-direct {v10}, Lyd1;-><init>()V

    .line 203
    .line 204
    .line 205
    sget-object v15, Lbe1;->PRIV:Lbe1;

    .line 206
    .line 207
    move-object/from16 v20, v5

    .line 208
    .line 209
    sget-object v5, Lzd1;->PREVIEW:Lzd1;

    .line 210
    .line 211
    invoke-static {v15, v5, v7}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 212
    .line 213
    .line 214
    move-result-object v5

    .line 215
    invoke-static {v10, v5, v4, v12, v7}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 216
    .line 217
    .line 218
    invoke-virtual {v14, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 219
    .line 220
    .line 221
    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 222
    .line 223
    .line 224
    goto :goto_1

    .line 225
    :cond_5
    move-object/from16 v20, v5

    .line 226
    .line 227
    move/from16 v18, v7

    .line 228
    .line 229
    move-object/from16 v19, v10

    .line 230
    .line 231
    :goto_1
    if-nez v13, :cond_e

    .line 232
    .line 233
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 234
    .line 235
    .line 236
    goto/16 :goto_3

    .line 237
    .line 238
    :cond_6
    move-object/from16 v20, v5

    .line 239
    .line 240
    move/from16 v18, v7

    .line 241
    .line 242
    move-object/from16 v19, v10

    .line 243
    .line 244
    iget-boolean v4, v1, Lvd1;->f:Z

    .line 245
    .line 246
    if-eqz v4, :cond_9

    .line 247
    .line 248
    iget-object v4, v0, Lxd1;->k:Ljava/util/ArrayList;

    .line 249
    .line 250
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 251
    .line 252
    .line 253
    move-result v5

    .line 254
    if-eqz v5, :cond_8

    .line 255
    .line 256
    iget-object v5, v0, Lxd1;->C:Lke0;

    .line 257
    .line 258
    iget-object v7, v5, Lke0;->b:Lcf1;

    .line 259
    .line 260
    invoke-virtual {v7}, Lcf1;->getValue()Ljava/lang/Object;

    .line 261
    .line 262
    .line 263
    move-result-object v7

    .line 264
    check-cast v7, Ljava/lang/Boolean;

    .line 265
    .line 266
    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    .line 267
    .line 268
    .line 269
    move-result v7

    .line 270
    if-nez v7, :cond_7

    .line 271
    .line 272
    goto :goto_2

    .line 273
    :cond_7
    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    .line 274
    .line 275
    .line 276
    iget-object v5, v5, Lke0;->c:Lcf1;

    .line 277
    .line 278
    invoke-virtual {v5}, Lcf1;->getValue()Ljava/lang/Object;

    .line 279
    .line 280
    .line 281
    move-result-object v5

    .line 282
    move-object v11, v5

    .line 283
    check-cast v11, Landroid/util/Size;

    .line 284
    .line 285
    if-eqz v11, :cond_8

    .line 286
    .line 287
    const/16 v5, 0x22

    .line 288
    .line 289
    invoke-virtual {v0, v5}, Lxd1;->m(I)Lm8;

    .line 290
    .line 291
    .line 292
    move-result-object v12

    .line 293
    sget-object v5, Lzd0;->a:Lcf1;

    .line 294
    .line 295
    new-instance v5, Ljava/util/ArrayList;

    .line 296
    .line 297
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 298
    .line 299
    .line 300
    sget-object v7, Lde1;->e:Ltc1;

    .line 301
    .line 302
    sget-object v14, Lae1;->CAPTURE_SESSION_TABLES:Lae1;

    .line 303
    .line 304
    sget-object v15, Lde1;->e:Ltc1;

    .line 305
    .line 306
    const/16 v10, 0x22

    .line 307
    .line 308
    const/4 v13, 0x0

    .line 309
    invoke-static/range {v10 .. v15}, Lo00;->q(ILandroid/util/Size;Lm8;ILae1;Ltc1;)Lde1;

    .line 310
    .line 311
    .line 312
    move-result-object v7

    .line 313
    new-instance v10, Lyd1;

    .line 314
    .line 315
    invoke-direct {v10}, Lyd1;-><init>()V

    .line 316
    .line 317
    .line 318
    invoke-virtual {v10, v7}, Lyd1;->a(Lde1;)V

    .line 319
    .line 320
    .line 321
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 322
    .line 323
    .line 324
    new-instance v10, Lyd1;

    .line 325
    .line 326
    invoke-direct {v10}, Lyd1;-><init>()V

    .line 327
    .line 328
    .line 329
    invoke-virtual {v10, v7}, Lyd1;->a(Lde1;)V

    .line 330
    .line 331
    .line 332
    invoke-virtual {v10, v7}, Lyd1;->a(Lde1;)V

    .line 333
    .line 334
    .line 335
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 336
    .line 337
    .line 338
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 339
    .line 340
    .line 341
    :cond_8
    :goto_2
    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 342
    .line 343
    .line 344
    goto :goto_3

    .line 345
    :cond_9
    iget v4, v1, Lvd1;->b:I

    .line 346
    .line 347
    const/16 v5, 0x8

    .line 348
    .line 349
    if-ne v4, v5, :cond_d

    .line 350
    .line 351
    const/4 v5, 0x1

    .line 352
    if-eq v13, v5, :cond_c

    .line 353
    .line 354
    iget-object v4, v0, Lxd1;->g:Ljava/util/ArrayList;

    .line 355
    .line 356
    const/4 v5, 0x2

    .line 357
    if-eq v13, v5, :cond_b

    .line 358
    .line 359
    sget-object v5, Lll1;->PREVIEW:Lll1;

    .line 360
    .line 361
    if-ne v6, v5, :cond_a

    .line 362
    .line 363
    iget-object v4, v0, Lxd1;->j:Ljava/util/ArrayList;

    .line 364
    .line 365
    :cond_a
    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 366
    .line 367
    .line 368
    goto :goto_3

    .line 369
    :cond_b
    iget-object v5, v0, Lxd1;->i:Ljava/util/ArrayList;

    .line 370
    .line 371
    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 372
    .line 373
    .line 374
    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 375
    .line 376
    .line 377
    goto :goto_3

    .line 378
    :cond_c
    iget-object v4, v0, Lxd1;->f:Ljava/util/ArrayList;

    .line 379
    .line 380
    goto :goto_4

    .line 381
    :cond_d
    const/16 v5, 0xa

    .line 382
    .line 383
    if-ne v4, v5, :cond_e

    .line 384
    .line 385
    if-nez v13, :cond_e

    .line 386
    .line 387
    iget-object v4, v0, Lxd1;->m:Ljava/util/ArrayList;

    .line 388
    .line 389
    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 390
    .line 391
    .line 392
    :cond_e
    :goto_3
    move-object v4, v9

    .line 393
    :goto_4
    invoke-interface {v8, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 394
    .line 395
    .line 396
    move-object v8, v4

    .line 397
    :goto_5
    if-eqz v8, :cond_10

    .line 398
    .line 399
    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    .line 400
    .line 401
    .line 402
    move-result v4

    .line 403
    if-eqz v4, :cond_10

    .line 404
    .line 405
    :cond_f
    move/from16 v5, v16

    .line 406
    .line 407
    goto :goto_6

    .line 408
    :cond_10
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 409
    .line 410
    .line 411
    move-result-object v4

    .line 412
    :cond_11
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 413
    .line 414
    .line 415
    move-result v5

    .line 416
    if-eqz v5, :cond_f

    .line 417
    .line 418
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 419
    .line 420
    .line 421
    move-result-object v5

    .line 422
    check-cast v5, Lyd1;

    .line 423
    .line 424
    invoke-virtual {v5, v2}, Lyd1;->c(Ljava/util/ArrayList;)Ljava/util/List;

    .line 425
    .line 426
    .line 427
    move-result-object v5

    .line 428
    if-eqz v5, :cond_11

    .line 429
    .line 430
    const/4 v5, 0x1

    .line 431
    :goto_6
    if-eqz v5, :cond_21

    .line 432
    .line 433
    if-eqz v18, :cond_21

    .line 434
    .line 435
    new-instance v4, Lz51;

    .line 436
    .line 437
    invoke-direct {v4}, Lz51;-><init>()V

    .line 438
    .line 439
    .line 440
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 441
    .line 442
    .line 443
    move-result v5

    .line 444
    move/from16 v7, v16

    .line 445
    .line 446
    move v8, v7

    .line 447
    :goto_7
    if-ge v8, v5, :cond_1f

    .line 448
    .line 449
    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 450
    .line 451
    .line 452
    move-result-object v9

    .line 453
    add-int/lit8 v8, v8, 0x1

    .line 454
    .line 455
    add-int/lit8 v10, v7, 0x1

    .line 456
    .line 457
    if-ltz v7, :cond_1e

    .line 458
    .line 459
    check-cast v9, Lde1;

    .line 460
    .line 461
    iget v12, v9, Lde1;->d:I

    .line 462
    .line 463
    invoke-virtual {v0, v12}, Lxd1;->m(I)Lm8;

    .line 464
    .line 465
    .line 466
    move-result-object v12

    .line 467
    iget-object v13, v12, Lm8;->f:Ljava/util/LinkedHashMap;

    .line 468
    .line 469
    iget v14, v9, Lde1;->d:I

    .line 470
    .line 471
    iget-object v15, v9, Lde1;->b:Lzd1;

    .line 472
    .line 473
    sget-object v18, Lce1;->a:[I

    .line 474
    .line 475
    invoke-virtual {v15}, Ljava/lang/Enum;->ordinal()I

    .line 476
    .line 477
    .line 478
    move-result v21

    .line 479
    aget v18, v18, v21

    .line 480
    .line 481
    packed-switch v18, :pswitch_data_0

    .line 482
    .line 483
    .line 484
    invoke-virtual {v15}, Lzd1;->b()Landroid/util/Size;

    .line 485
    .line 486
    .line 487
    move-result-object v12

    .line 488
    goto :goto_8

    .line 489
    :pswitch_0
    const-string v0, "Not supported config size"

    .line 490
    .line 491
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 492
    .line 493
    .line 494
    return v16

    .line 495
    :pswitch_1
    iget-object v12, v12, Lm8;->i:Ljava/util/LinkedHashMap;

    .line 496
    .line 497
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 498
    .line 499
    .line 500
    move-result-object v13

    .line 501
    invoke-virtual {v12, v13}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 502
    .line 503
    .line 504
    move-result-object v12

    .line 505
    check-cast v12, Landroid/util/Size;

    .line 506
    .line 507
    goto :goto_8

    .line 508
    :pswitch_2
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 509
    .line 510
    .line 511
    move-result-object v12

    .line 512
    invoke-virtual {v13, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 513
    .line 514
    .line 515
    move-result-object v12

    .line 516
    check-cast v12, Landroid/util/Size;

    .line 517
    .line 518
    goto :goto_8

    .line 519
    :pswitch_3
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 520
    .line 521
    .line 522
    move-result-object v12

    .line 523
    invoke-virtual {v13, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 524
    .line 525
    .line 526
    move-result-object v12

    .line 527
    check-cast v12, Landroid/util/Size;

    .line 528
    .line 529
    goto :goto_8

    .line 530
    :pswitch_4
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 531
    .line 532
    .line 533
    move-result-object v12

    .line 534
    invoke-virtual {v13, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 535
    .line 536
    .line 537
    move-result-object v12

    .line 538
    check-cast v12, Landroid/util/Size;

    .line 539
    .line 540
    goto :goto_8

    .line 541
    :pswitch_5
    iget-object v12, v12, Lm8;->e:Landroid/util/Size;

    .line 542
    .line 543
    goto :goto_8

    .line 544
    :pswitch_6
    iget-object v12, v12, Lm8;->c:Landroid/util/Size;

    .line 545
    .line 546
    :goto_8
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 547
    .line 548
    .line 549
    move-object/from16 v13, p5

    .line 550
    .line 551
    invoke-interface {v13, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 552
    .line 553
    .line 554
    move-result-object v7

    .line 555
    check-cast v7, Ljava/lang/Number;

    .line 556
    .line 557
    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    .line 558
    .line 559
    .line 560
    move-result v7

    .line 561
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 562
    .line 563
    .line 564
    move-result-object v7

    .line 565
    check-cast v7, Lbk1;

    .line 566
    .line 567
    move-object/from16 v14, p3

    .line 568
    .line 569
    invoke-interface {v14, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 570
    .line 571
    .line 572
    move-result-object v15

    .line 573
    if-eqz v15, :cond_1d

    .line 574
    .line 575
    check-cast v15, Lay;

    .line 576
    .line 577
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 578
    .line 579
    .line 580
    const/16 v18, 0x0

    .line 581
    .line 582
    invoke-interface {v7}, Lsf0;->s()I

    .line 583
    .line 584
    .line 585
    move-result v11

    .line 586
    move/from16 v21, v5

    .line 587
    .line 588
    new-instance v5, Lz10;

    .line 589
    .line 590
    invoke-direct {v5, v11, v12}, Lnv;-><init>(ILandroid/util/Size;)V

    .line 591
    .line 592
    .line 593
    sget-object v11, Lrk1;->Companion:Lpk1;

    .line 594
    .line 595
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 596
    .line 597
    .line 598
    invoke-interface {v7}, Lbk1;->k()Ldk1;

    .line 599
    .line 600
    .line 601
    move-result-object v11

    .line 602
    sget-object v22, Lok1;->a:[I

    .line 603
    .line 604
    invoke-virtual {v11}, Ljava/lang/Enum;->ordinal()I

    .line 605
    .line 606
    .line 607
    move-result v11

    .line 608
    aget v11, v22, v11

    .line 609
    .line 610
    move/from16 v22, v8

    .line 611
    .line 612
    const/4 v8, 0x1

    .line 613
    if-eq v11, v8, :cond_16

    .line 614
    .line 615
    const/4 v8, 0x2

    .line 616
    if-eq v11, v8, :cond_15

    .line 617
    .line 618
    const/4 v8, 0x3

    .line 619
    if-eq v11, v8, :cond_14

    .line 620
    .line 621
    const/4 v8, 0x4

    .line 622
    if-eq v11, v8, :cond_13

    .line 623
    .line 624
    const/4 v8, 0x5

    .line 625
    if-eq v11, v8, :cond_12

    .line 626
    .line 627
    sget-object v8, Lrk1;->UNDEFINED:Lrk1;

    .line 628
    .line 629
    goto :goto_9

    .line 630
    :cond_12
    sget-object v8, Lrk1;->STREAM_SHARING:Lrk1;

    .line 631
    .line 632
    goto :goto_9

    .line 633
    :cond_13
    sget-object v8, Lrk1;->VIDEO_CAPTURE:Lrk1;

    .line 634
    .line 635
    goto :goto_9

    .line 636
    :cond_14
    sget-object v8, Lrk1;->PREVIEW:Lrk1;

    .line 637
    .line 638
    goto :goto_9

    .line 639
    :cond_15
    sget-object v8, Lrk1;->IMAGE_CAPTURE:Lrk1;

    .line 640
    .line 641
    goto :goto_9

    .line 642
    :cond_16
    sget-object v8, Lrk1;->IMAGE_ANALYSIS:Lrk1;

    .line 643
    .line 644
    :goto_9
    invoke-virtual {v8}, Lrk1;->a()Ljava/lang/Class;

    .line 645
    .line 646
    .line 647
    move-result-object v8

    .line 648
    if-eqz v8, :cond_17

    .line 649
    .line 650
    iput-object v8, v5, Lnv;->j:Ljava/lang/Class;

    .line 651
    .line 652
    :cond_17
    invoke-static {v7, v12}, Lv51;->d(Lbk1;Landroid/util/Size;)Lv51;

    .line 653
    .line 654
    .line 655
    move-result-object v8

    .line 656
    iget-object v11, v8, Lu51;->b:Ljj;

    .line 657
    .line 658
    const/4 v12, -0x1

    .line 659
    invoke-virtual {v8, v5, v15, v12}, Lv51;->b(Lnv;Lay;I)V

    .line 660
    .line 661
    .line 662
    iget-object v5, v1, Lvd1;->i:Landroid/util/Range;

    .line 663
    .line 664
    sget-object v12, Lh8;->h:Landroid/util/Range;

    .line 665
    .line 666
    invoke-static {v5, v12}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 667
    .line 668
    .line 669
    move-result v12

    .line 670
    if-nez v12, :cond_18

    .line 671
    .line 672
    move-object/from16 v18, v5

    .line 673
    .line 674
    :cond_18
    if-nez v18, :cond_19

    .line 675
    .line 676
    sget-object v18, Ls70;->a:Landroid/util/Range;

    .line 677
    .line 678
    :cond_19
    move-object/from16 v5, v18

    .line 679
    .line 680
    sget-object v12, Lkj;->f:Lf7;

    .line 681
    .line 682
    iget-object v15, v11, Ljj;->Y:Ljava/lang/Object;

    .line 683
    .line 684
    check-cast v15, Lzr0;

    .line 685
    .line 686
    invoke-virtual {v15, v12, v5}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 687
    .line 688
    .line 689
    sget-object v5, Lll1;->PREVIEW:Lll1;

    .line 690
    .line 691
    if-ne v6, v5, :cond_1a

    .line 692
    .line 693
    sget-object v5, Lbk1;->P:Lf7;

    .line 694
    .line 695
    iget-object v11, v11, Ljj;->Y:Ljava/lang/Object;

    .line 696
    .line 697
    check-cast v11, Lzr0;

    .line 698
    .line 699
    move-object/from16 v12, v20

    .line 700
    .line 701
    invoke-virtual {v11, v5, v12}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 702
    .line 703
    .line 704
    goto :goto_a

    .line 705
    :cond_1a
    move-object/from16 v12, v20

    .line 706
    .line 707
    sget-object v5, Lll1;->ON:Lll1;

    .line 708
    .line 709
    if-ne v6, v5, :cond_1b

    .line 710
    .line 711
    sget-object v5, Lbk1;->Q:Lf7;

    .line 712
    .line 713
    iget-object v11, v11, Ljj;->Y:Ljava/lang/Object;

    .line 714
    .line 715
    check-cast v11, Lzr0;

    .line 716
    .line 717
    invoke-virtual {v11, v5, v12}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 718
    .line 719
    .line 720
    :cond_1b
    :goto_a
    invoke-virtual {v8}, Lv51;->c()Lb61;

    .line 721
    .line 722
    .line 723
    move-result-object v5

    .line 724
    invoke-virtual {v4, v5}, Lz51;->a(Lb61;)V

    .line 725
    .line 726
    .line 727
    invoke-virtual {v4}, Lz51;->c()Z

    .line 728
    .line 729
    .line 730
    move-result v5

    .line 731
    new-instance v8, Ljava/lang/StringBuilder;

    .line 732
    .line 733
    const-string v11, "Cannot create a combined SessionConfig for feature combo after adding "

    .line 734
    .line 735
    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 736
    .line 737
    .line 738
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 739
    .line 740
    .line 741
    const-string v7, " with "

    .line 742
    .line 743
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 744
    .line 745
    .line 746
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 747
    .line 748
    .line 749
    const-string v7, " due to ["

    .line 750
    .line 751
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 752
    .line 753
    .line 754
    iget-boolean v7, v4, Lz51;->m:Z

    .line 755
    .line 756
    if-nez v7, :cond_1c

    .line 757
    .line 758
    const-string v7, "Template is not set"

    .line 759
    .line 760
    goto :goto_b

    .line 761
    :cond_1c
    iget-object v7, v4, Lz51;->l:Ljava/lang/StringBuilder;

    .line 762
    .line 763
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 764
    .line 765
    .line 766
    move-result-object v7

    .line 767
    :goto_b
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 768
    .line 769
    .line 770
    const-string v7, "]; surfaceConfigList = "

    .line 771
    .line 772
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 773
    .line 774
    .line 775
    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 776
    .line 777
    .line 778
    const-string v7, ", featureSettings = "

    .line 779
    .line 780
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 781
    .line 782
    .line 783
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 784
    .line 785
    .line 786
    const-string v7, ", newUseCaseConfigs = "

    .line 787
    .line 788
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 789
    .line 790
    .line 791
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 792
    .line 793
    .line 794
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 795
    .line 796
    .line 797
    move-result-object v7

    .line 798
    invoke-static {v7, v5}, Lng2;->f(Ljava/lang/String;Z)V

    .line 799
    .line 800
    .line 801
    move v7, v10

    .line 802
    move-object/from16 v20, v12

    .line 803
    .line 804
    move/from16 v5, v21

    .line 805
    .line 806
    move/from16 v8, v22

    .line 807
    .line 808
    goto/16 :goto_7

    .line 809
    .line 810
    :cond_1d
    invoke-static/range {v19 .. v19}, Lb5;->v(Ljava/lang/String;)V

    .line 811
    .line 812
    .line 813
    return v16

    .line 814
    :cond_1e
    const/16 v18, 0x0

    .line 815
    .line 816
    invoke-static {}, Lgm;->f()V

    .line 817
    .line 818
    .line 819
    throw v18

    .line 820
    :cond_1f
    invoke-virtual {v4}, Lz51;->b()Lb61;

    .line 821
    .line 822
    .line 823
    move-result-object v1

    .line 824
    iget-object v0, v0, Lxd1;->c:La20;

    .line 825
    .line 826
    invoke-interface {v0, v1}, La20;->c(Lb61;)Z

    .line 827
    .line 828
    .line 829
    move-result v0

    .line 830
    invoke-virtual {v1}, Lb61;->b()Ljava/util/List;

    .line 831
    .line 832
    .line 833
    move-result-object v1

    .line 834
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 835
    .line 836
    .line 837
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 838
    .line 839
    .line 840
    move-result-object v1

    .line 841
    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 842
    .line 843
    .line 844
    move-result v2

    .line 845
    if-eqz v2, :cond_20

    .line 846
    .line 847
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 848
    .line 849
    .line 850
    move-result-object v2

    .line 851
    check-cast v2, Lnv;

    .line 852
    .line 853
    invoke-virtual {v2}, Lnv;->a()V

    .line 854
    .line 855
    .line 856
    goto :goto_c

    .line 857
    :cond_20
    return v0

    .line 858
    :cond_21
    return v5

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final b()V
    .locals 11

    .line 1
    iget-object v0, p0, Lxd1;->y:Lfx;

    .line 2
    .line 3
    invoke-virtual {v0}, Lfx;->c()Landroid/util/Size;

    .line 4
    .line 5
    .line 6
    move-result-object v4

    .line 7
    :try_start_0
    iget-object v0, p0, Lxd1;->d:Ljava/lang/String;

    .line 8
    .line 9
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0}, Lxd1;->i()Landroid/util/Size;

    .line 13
    .line 14
    .line 15
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 16
    if-eqz v0, :cond_0

    .line 17
    .line 18
    :goto_0
    move-object v6, v0

    .line 19
    goto/16 :goto_6

    .line 20
    .line 21
    :catch_0
    :cond_0
    iget-object v0, p0, Lxd1;->x:Lhc1;

    .line 22
    .line 23
    iget-object v0, v0, Lhc1;->c:Lyc0;

    .line 24
    .line 25
    iget-object v0, v0, Lyc0;->W:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast v0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 28
    .line 29
    const/4 v1, 0x0

    .line 30
    if-eqz v0, :cond_1

    .line 31
    .line 32
    :try_start_1
    const-class v2, Landroid/media/MediaRecorder;

    .line 33
    .line 34
    invoke-virtual {v0, v2}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    goto :goto_1

    .line 39
    :catchall_0
    move-exception v0

    .line 40
    goto :goto_2

    .line 41
    :cond_1
    move-object v0, v1

    .line 42
    :goto_1
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 46
    goto :goto_3

    .line 47
    :goto_2
    new-instance v2, Lkotlin/Result$Failure;

    .line 48
    .line 49
    invoke-direct {v2, v0}, Lkotlin/Result$Failure;-><init>(Ljava/lang/Throwable;)V

    .line 50
    .line 51
    .line 52
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    :goto_3
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    if-eqz v2, :cond_2

    .line 61
    .line 62
    move-object v0, v1

    .line 63
    :cond_2
    check-cast v0, [Landroid/util/Size;

    .line 64
    .line 65
    if-nez v0, :cond_4

    .line 66
    .line 67
    :cond_3
    move-object v0, v1

    .line 68
    goto :goto_5

    .line 69
    :cond_4
    new-instance v2, Lym;

    .line 70
    .line 71
    const/4 v3, 0x1

    .line 72
    invoke-direct {v2, v3}, Lym;-><init>(Z)V

    .line 73
    .line 74
    .line 75
    invoke-static {v0, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 76
    .line 77
    .line 78
    array-length v2, v0

    .line 79
    const/4 v3, 0x0

    .line 80
    :goto_4
    if-ge v3, v2, :cond_3

    .line 81
    .line 82
    aget-object v5, v0, v3

    .line 83
    .line 84
    invoke-virtual {v5}, Landroid/util/Size;->getWidth()I

    .line 85
    .line 86
    .line 87
    move-result v6

    .line 88
    sget-object v7, Lla1;->e:Landroid/util/Size;

    .line 89
    .line 90
    invoke-virtual {v7}, Landroid/util/Size;->getWidth()I

    .line 91
    .line 92
    .line 93
    move-result v8

    .line 94
    if-gt v6, v8, :cond_5

    .line 95
    .line 96
    invoke-virtual {v5}, Landroid/util/Size;->getHeight()I

    .line 97
    .line 98
    .line 99
    move-result v6

    .line 100
    invoke-virtual {v7}, Landroid/util/Size;->getHeight()I

    .line 101
    .line 102
    .line 103
    move-result v7

    .line 104
    if-gt v6, v7, :cond_5

    .line 105
    .line 106
    move-object v0, v5

    .line 107
    goto :goto_5

    .line 108
    :cond_5
    add-int/lit8 v3, v3, 0x1

    .line 109
    .line 110
    goto :goto_4

    .line 111
    :goto_5
    if-eqz v0, :cond_6

    .line 112
    .line 113
    goto :goto_0

    .line 114
    :cond_6
    sget-object v0, Lla1;->c:Landroid/util/Size;

    .line 115
    .line 116
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 117
    .line 118
    .line 119
    goto :goto_0

    .line 120
    :goto_6
    sget-object v2, Lla1;->b:Landroid/util/Size;

    .line 121
    .line 122
    new-instance v3, Ljava/util/LinkedHashMap;

    .line 123
    .line 124
    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 125
    .line 126
    .line 127
    new-instance v5, Ljava/util/LinkedHashMap;

    .line 128
    .line 129
    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 130
    .line 131
    .line 132
    new-instance v7, Ljava/util/LinkedHashMap;

    .line 133
    .line 134
    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 135
    .line 136
    .line 137
    new-instance v8, Ljava/util/LinkedHashMap;

    .line 138
    .line 139
    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    .line 140
    .line 141
    .line 142
    new-instance v9, Ljava/util/LinkedHashMap;

    .line 143
    .line 144
    invoke-direct {v9}, Ljava/util/LinkedHashMap;-><init>()V

    .line 145
    .line 146
    .line 147
    new-instance v10, Ljava/util/LinkedHashMap;

    .line 148
    .line 149
    invoke-direct {v10}, Ljava/util/LinkedHashMap;-><init>()V

    .line 150
    .line 151
    .line 152
    new-instance v1, Lm8;

    .line 153
    .line 154
    invoke-direct/range {v1 .. v10}, Lm8;-><init>(Landroid/util/Size;Ljava/util/LinkedHashMap;Landroid/util/Size;Ljava/util/LinkedHashMap;Landroid/util/Size;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashMap;)V

    .line 155
    .line 156
    .line 157
    iput-object v1, p0, Lxd1;->v:Lm8;

    .line 158
    .line 159
    return-void
.end method

.method public final d(ILandroid/util/Size;ZI)I
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p3, :cond_6

    .line 3
    .line 4
    const/16 p3, 0x22

    .line 5
    .line 6
    if-ne p1, p3, :cond_5

    .line 7
    .line 8
    iget-object p0, p0, Lxd1;->C:Lke0;

    .line 9
    .line 10
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, p2}, Lke0;->c(Landroid/util/Size;)Ljava/util/List;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    if-nez p1, :cond_0

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    const/4 p0, 0x0

    .line 28
    :goto_0
    if-nez p0, :cond_1

    .line 29
    .line 30
    new-instance p0, Ljava/lang/StringBuilder;

    .line 31
    .line 32
    const-string p1, "No supported high speed  fps for "

    .line 33
    .line 34
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    const-string p1, "HighSpeedResolver"

    .line 45
    .line 46
    invoke-static {p1, p0}, Lnf2;->k(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    goto/16 :goto_3

    .line 50
    .line 51
    :cond_1
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 56
    .line 57
    .line 58
    move-result p1

    .line 59
    if-eqz p1, :cond_4

    .line 60
    .line 61
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    check-cast p1, Landroid/util/Range;

    .line 66
    .line 67
    invoke-virtual {p1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    check-cast p1, Ljava/lang/Integer;

    .line 72
    .line 73
    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 74
    .line 75
    .line 76
    move-result p2

    .line 77
    if-eqz p2, :cond_3

    .line 78
    .line 79
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object p2

    .line 83
    check-cast p2, Landroid/util/Range;

    .line 84
    .line 85
    invoke-virtual {p2}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 86
    .line 87
    .line 88
    move-result-object p2

    .line 89
    check-cast p2, Ljava/lang/Integer;

    .line 90
    .line 91
    invoke-virtual {p1, p2}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    .line 92
    .line 93
    .line 94
    move-result p3

    .line 95
    if-gez p3, :cond_2

    .line 96
    .line 97
    move-object p1, p2

    .line 98
    goto :goto_1

    .line 99
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 100
    .line 101
    .line 102
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    .line 103
    .line 104
    .line 105
    move-result v0

    .line 106
    goto/16 :goto_3

    .line 107
    .line 108
    :cond_4
    invoke-static {}, Lb5;->r()V

    .line 109
    .line 110
    .line 111
    return v0

    .line 112
    :cond_5
    const-string p0, "Check failed."

    .line 113
    .line 114
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    return v0

    .line 118
    :cond_6
    invoke-virtual {p0}, Lxd1;->j()Lhc1;

    .line 119
    .line 120
    .line 121
    move-result-object p3

    .line 122
    const-string v1, "CXCP"

    .line 123
    .line 124
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 125
    .line 126
    .line 127
    const-wide/16 v2, 0x0

    .line 128
    .line 129
    :try_start_0
    iget-object p3, p3, Lhc1;->c:Lyc0;

    .line 130
    .line 131
    invoke-virtual {p3, p1, p2}, Lyc0;->z(ILandroid/util/Size;)J

    .line 132
    .line 133
    .line 134
    move-result-wide v4
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 135
    goto :goto_2

    .line 136
    :catch_0
    move-exception p3

    .line 137
    invoke-static {}, Lnf2;->i()Z

    .line 138
    .line 139
    .line 140
    move-result v4

    .line 141
    if-eqz v4, :cond_7

    .line 142
    .line 143
    new-instance v4, Ljava/lang/StringBuilder;

    .line 144
    .line 145
    const-string v5, "Unable to get min frame duration for format = "

    .line 146
    .line 147
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 148
    .line 149
    .line 150
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 151
    .line 152
    .line 153
    const-string v5, " and size = "

    .line 154
    .line 155
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 159
    .line 160
    .line 161
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v4

    .line 165
    invoke-static {v1, v4, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 166
    .line 167
    .line 168
    :cond_7
    move-wide v4, v2

    .line 169
    :goto_2
    cmp-long p3, v4, v2

    .line 170
    .line 171
    if-gtz p3, :cond_9

    .line 172
    .line 173
    iget-boolean p0, p0, Lxd1;->u:Z

    .line 174
    .line 175
    if-eqz p0, :cond_8

    .line 176
    .line 177
    invoke-static {}, Lnf2;->i()Z

    .line 178
    .line 179
    .line 180
    move-result p0

    .line 181
    if-eqz p0, :cond_a

    .line 182
    .line 183
    new-instance p0, Ljava/lang/StringBuilder;

    .line 184
    .line 185
    const-string p3, "minFrameDuration: "

    .line 186
    .line 187
    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 188
    .line 189
    .line 190
    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 191
    .line 192
    .line 193
    const-string p3, " is invalid for imageFormat = "

    .line 194
    .line 195
    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    .line 197
    .line 198
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 199
    .line 200
    .line 201
    const-string p1, ", size = "

    .line 202
    .line 203
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 204
    .line 205
    .line 206
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 207
    .line 208
    .line 209
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    move-result-object p0

    .line 213
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    .line 215
    .line 216
    goto :goto_3

    .line 217
    :cond_8
    const v0, 0x7fffffff

    .line 218
    .line 219
    .line 220
    goto :goto_3

    .line 221
    :cond_9
    const-wide p0, 0x41cdcd6500000000L    # 1.0E9

    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    long-to-double p2, v4

    .line 227
    div-double/2addr p0, p2

    .line 228
    double-to-int v0, p0

    .line 229
    :cond_a
    :goto_3
    invoke-static {p4, v0}, Ljava/lang/Math;->min(II)I

    .line 230
    .line 231
    .line 232
    move-result p0

    .line 233
    return p0
.end method

.method public final f(Lvd1;Ljava/util/ArrayList;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashMap;)Ljava/util/List;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    move-object/from16 v3, p4

    .line 8
    .line 9
    sget-object v4, Lvc1;->a:Lf7;

    .line 10
    .line 11
    iget v4, v1, Lvd1;->a:I

    .line 12
    .line 13
    if-nez v4, :cond_8

    .line 14
    .line 15
    iget v4, v1, Lvd1;->b:I

    .line 16
    .line 17
    const/16 v5, 0x8

    .line 18
    .line 19
    if-ne v4, v5, :cond_8

    .line 20
    .line 21
    iget-boolean v1, v1, Lvd1;->f:Z

    .line 22
    .line 23
    if-nez v1, :cond_8

    .line 24
    .line 25
    iget-object v1, v0, Lxd1;->h:Ljava/util/ArrayList;

    .line 26
    .line 27
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    const/4 v5, 0x0

    .line 32
    move v6, v5

    .line 33
    :cond_0
    :goto_0
    if-ge v6, v4, :cond_8

    .line 34
    .line 35
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v7

    .line 39
    add-int/lit8 v6, v6, 0x1

    .line 40
    .line 41
    check-cast v7, Lyd1;

    .line 42
    .line 43
    move-object/from16 v8, p2

    .line 44
    .line 45
    invoke-virtual {v7, v8}, Lyd1;->c(Ljava/util/ArrayList;)Ljava/util/List;

    .line 46
    .line 47
    .line 48
    move-result-object v7

    .line 49
    if-eqz v7, :cond_0

    .line 50
    .line 51
    sget-object v9, Lvc1;->a:Lf7;

    .line 52
    .line 53
    invoke-interface {v7}, Ljava/util/Collection;->size()I

    .line 54
    .line 55
    .line 56
    move-result v9

    .line 57
    move v10, v5

    .line 58
    :goto_1
    const/4 v11, 0x1

    .line 59
    if-ge v10, v9, :cond_6

    .line 60
    .line 61
    invoke-interface {v7, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v12

    .line 65
    check-cast v12, Lde1;

    .line 66
    .line 67
    iget-object v12, v12, Lde1;->c:Ltc1;

    .line 68
    .line 69
    invoke-virtual {v12}, Ltc1;->a()J

    .line 70
    .line 71
    .line 72
    move-result-wide v12

    .line 73
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 74
    .line 75
    .line 76
    move-result-object v14

    .line 77
    invoke-interface {v2, v14}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result v14

    .line 81
    if-eqz v14, :cond_2

    .line 82
    .line 83
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 84
    .line 85
    .line 86
    move-result-object v14

    .line 87
    invoke-virtual {v2, v14}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v14

    .line 91
    check-cast v14, Lx6;

    .line 92
    .line 93
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 94
    .line 95
    .line 96
    iget-object v14, v14, Lx6;->e:Ljava/util/List;

    .line 97
    .line 98
    invoke-interface {v14}, Ljava/util/List;->size()I

    .line 99
    .line 100
    .line 101
    move-result v15

    .line 102
    if-ne v15, v11, :cond_1

    .line 103
    .line 104
    invoke-interface {v14, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v11

    .line 108
    check-cast v11, Ldk1;

    .line 109
    .line 110
    goto :goto_2

    .line 111
    :cond_1
    sget-object v11, Ldk1;->STREAM_SHARING:Ldk1;

    .line 112
    .line 113
    :goto_2
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 114
    .line 115
    .line 116
    invoke-static {v11, v12, v13, v14}, Lvc1;->b(Ldk1;JLjava/util/List;)Z

    .line 117
    .line 118
    .line 119
    move-result v11

    .line 120
    if-nez v11, :cond_4

    .line 121
    .line 122
    move v11, v5

    .line 123
    goto :goto_4

    .line 124
    :cond_2
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 125
    .line 126
    .line 127
    move-result-object v11

    .line 128
    invoke-interface {v3, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 129
    .line 130
    .line 131
    move-result v11

    .line 132
    if-eqz v11, :cond_5

    .line 133
    .line 134
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 135
    .line 136
    .line 137
    move-result-object v11

    .line 138
    invoke-virtual {v3, v11}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    move-result-object v11

    .line 142
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 143
    .line 144
    .line 145
    check-cast v11, Lbk1;

    .line 146
    .line 147
    invoke-interface {v11}, Lbk1;->k()Ldk1;

    .line 148
    .line 149
    .line 150
    move-result-object v14

    .line 151
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 152
    .line 153
    .line 154
    invoke-interface {v11}, Lbk1;->k()Ldk1;

    .line 155
    .line 156
    .line 157
    move-result-object v15

    .line 158
    sget-object v5, Ldk1;->STREAM_SHARING:Ldk1;

    .line 159
    .line 160
    if-ne v15, v5, :cond_3

    .line 161
    .line 162
    check-cast v11, Lrc1;

    .line 163
    .line 164
    sget-object v5, Lrc1;->W:Lf7;

    .line 165
    .line 166
    invoke-interface {v11, v5}, Ld01;->f(Lf7;)Ljava/lang/Object;

    .line 167
    .line 168
    .line 169
    move-result-object v5

    .line 170
    check-cast v5, Ljava/util/List;

    .line 171
    .line 172
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 173
    .line 174
    .line 175
    goto :goto_3

    .line 176
    :cond_3
    sget-object v5, Ljz;->V:Ljz;

    .line 177
    .line 178
    :goto_3
    invoke-static {v14, v12, v13, v5}, Lvc1;->b(Ldk1;JLjava/util/List;)Z

    .line 179
    .line 180
    .line 181
    move-result v5

    .line 182
    if-nez v5, :cond_4

    .line 183
    .line 184
    const/4 v11, 0x0

    .line 185
    goto :goto_4

    .line 186
    :cond_4
    add-int/lit8 v10, v10, 0x1

    .line 187
    .line 188
    const/4 v5, 0x0

    .line 189
    goto/16 :goto_1

    .line 190
    .line 191
    :cond_5
    new-instance v0, Ljava/lang/AssertionError;

    .line 192
    .line 193
    const-string v1, "SurfaceConfig does not map to any use case"

    .line 194
    .line 195
    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 196
    .line 197
    .line 198
    throw v0

    .line 199
    :cond_6
    :goto_4
    new-instance v5, Ld1;

    .line 200
    .line 201
    const/16 v9, 0x18

    .line 202
    .line 203
    invoke-direct {v5, v9, v0, v7}, Ld1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 204
    .line 205
    .line 206
    new-instance v9, Lcf1;

    .line 207
    .line 208
    invoke-direct {v9, v5}, Lcf1;-><init>(Lj90;)V

    .line 209
    .line 210
    .line 211
    if-eqz v11, :cond_7

    .line 212
    .line 213
    invoke-virtual {v9}, Lcf1;->getValue()Ljava/lang/Object;

    .line 214
    .line 215
    .line 216
    move-result-object v5

    .line 217
    check-cast v5, Ljava/lang/Boolean;

    .line 218
    .line 219
    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    .line 220
    .line 221
    .line 222
    move-result v5

    .line 223
    if-eqz v5, :cond_7

    .line 224
    .line 225
    return-object v7

    .line 226
    :cond_7
    const/4 v5, 0x0

    .line 227
    goto/16 :goto_0

    .line 228
    .line 229
    :cond_8
    const/4 v0, 0x0

    .line 230
    return-object v0
.end method

.method public final i()Landroid/util/Size;
    .locals 9

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3
    .line 4
    .line 5
    move-result-object v1

    .line 6
    const/16 v0, 0xd

    .line 7
    .line 8
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    const/16 v0, 0xa

    .line 13
    .line 14
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    const/16 v0, 0x8

    .line 19
    .line 20
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 21
    .line 22
    .line 23
    move-result-object v4

    .line 24
    const/16 v0, 0xc

    .line 25
    .line 26
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 27
    .line 28
    .line 29
    move-result-object v5

    .line 30
    const/4 v0, 0x6

    .line 31
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 32
    .line 33
    .line 34
    move-result-object v6

    .line 35
    const/4 v0, 0x5

    .line 36
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 37
    .line 38
    .line 39
    move-result-object v7

    .line 40
    const/4 v0, 0x4

    .line 41
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 42
    .line 43
    .line 44
    move-result-object v8

    .line 45
    filled-new-array/range {v1 .. v8}, [Ljava/lang/Integer;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-static {v0}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    if-eqz v1, :cond_1

    .line 62
    .line 63
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    check-cast v1, Ljava/lang/Number;

    .line 68
    .line 69
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    .line 70
    .line 71
    .line 72
    move-result v1

    .line 73
    iget-object v2, p0, Lxd1;->b:Lpz;

    .line 74
    .line 75
    invoke-interface {v2, v1}, Lpz;->b(I)Z

    .line 76
    .line 77
    .line 78
    move-result v3

    .line 79
    if-eqz v3, :cond_0

    .line 80
    .line 81
    invoke-interface {v2, v1}, Lpz;->a(I)Ll7;

    .line 82
    .line 83
    .line 84
    move-result-object v1

    .line 85
    if-eqz v1, :cond_0

    .line 86
    .line 87
    iget-object v1, v1, Ll7;->d:Ljava/util/List;

    .line 88
    .line 89
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 90
    .line 91
    .line 92
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    .line 93
    .line 94
    .line 95
    move-result v2

    .line 96
    if-nez v2, :cond_0

    .line 97
    .line 98
    const/4 p0, 0x0

    .line 99
    invoke-interface {v1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object p0

    .line 103
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 104
    .line 105
    .line 106
    check-cast p0, Lm7;

    .line 107
    .line 108
    new-instance v0, Landroid/util/Size;

    .line 109
    .line 110
    iget v1, p0, Lm7;->e:I

    .line 111
    .line 112
    iget p0, p0, Lm7;->f:I

    .line 113
    .line 114
    invoke-direct {v0, v1, p0}, Landroid/util/Size;-><init>(II)V

    .line 115
    .line 116
    .line 117
    return-object v0

    .line 118
    :cond_1
    const/4 p0, 0x0

    .line 119
    return-object p0
.end method

.method public final j()Lhc1;
    .locals 3

    .line 1
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lxd1;->a:Lcg;

    .line 7
    .line 8
    move-object v1, p0

    .line 9
    check-cast v1, Lfc;

    .line 10
    .line 11
    invoke-virtual {v1, v0}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 16
    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    new-instance v1, Lhc1;

    .line 20
    .line 21
    new-instance v2, Lru0;

    .line 22
    .line 23
    invoke-direct {v2, p0}, Lru0;-><init>(Lcg;)V

    .line 24
    .line 25
    .line 26
    invoke-direct {v1, v0, v2}, Lhc1;-><init>(Landroid/hardware/camera2/params/StreamConfigurationMap;Lru0;)V

    .line 27
    .line 28
    .line 29
    return-object v1

    .line 30
    :cond_0
    const-string p0, "Cannot retrieve SCALER_STREAM_CONFIGURATION_MAP"

    .line 31
    .line 32
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    const/4 p0, 0x0

    .line 36
    return-object p0
.end method

.method public final k(ILjava/util/ArrayList;Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashMap;Z)Ljava/util/ArrayList;
    .locals 9

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    const/4 v2, 0x0

    .line 11
    move v3, v2

    .line 12
    :goto_0
    if-ge v3, v1, :cond_0

    .line 13
    .line 14
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    add-int/lit8 v3, v3, 0x1

    .line 19
    .line 20
    check-cast v4, Lx6;

    .line 21
    .line 22
    iget-object v5, v4, Lx6;->a:Lde1;

    .line 23
    .line 24
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 28
    .line 29
    .line 30
    move-result v5

    .line 31
    add-int/lit8 v5, v5, -0x1

    .line 32
    .line 33
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 34
    .line 35
    .line 36
    move-result-object v5

    .line 37
    move-object v6, p6

    .line 38
    invoke-interface {p6, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_0
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 43
    .line 44
    .line 45
    move-result-object p2

    .line 46
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 47
    .line 48
    .line 49
    move-result p3

    .line 50
    if-eqz p3, :cond_2

    .line 51
    .line 52
    add-int/lit8 p3, v2, 0x1

    .line 53
    .line 54
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    move-object v4, v1

    .line 59
    check-cast v4, Landroid/util/Size;

    .line 60
    .line 61
    invoke-virtual {p5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v2

    .line 65
    check-cast v2, Ljava/lang/Number;

    .line 66
    .line 67
    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    .line 68
    .line 69
    .line 70
    move-result v2

    .line 71
    invoke-interface {p4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v2

    .line 75
    check-cast v2, Lbk1;

    .line 76
    .line 77
    invoke-interface {v2}, Lsf0;->s()I

    .line 78
    .line 79
    .line 80
    move-result v3

    .line 81
    invoke-interface {v2}, Lbk1;->j()Ltc1;

    .line 82
    .line 83
    .line 84
    move-result-object v8

    .line 85
    sget-object v5, Lde1;->e:Ltc1;

    .line 86
    .line 87
    invoke-virtual {p0, v3}, Lxd1;->m(I)Lm8;

    .line 88
    .line 89
    .line 90
    move-result-object v5

    .line 91
    if-eqz p8, :cond_1

    .line 92
    .line 93
    sget-object v6, Lae1;->FEATURE_COMBINATION_TABLE:Lae1;

    .line 94
    .line 95
    :goto_2
    move-object v7, v6

    .line 96
    move v6, p1

    .line 97
    goto :goto_3

    .line 98
    :cond_1
    sget-object v6, Lae1;->CAPTURE_SESSION_TABLES:Lae1;

    .line 99
    .line 100
    goto :goto_2

    .line 101
    :goto_3
    invoke-static/range {v3 .. v8}, Lo00;->q(ILandroid/util/Size;Lm8;ILae1;Ltc1;)Lde1;

    .line 102
    .line 103
    .line 104
    move-result-object v3

    .line 105
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    .line 107
    .line 108
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 109
    .line 110
    .line 111
    move-result v3

    .line 112
    add-int/lit8 v3, v3, -0x1

    .line 113
    .line 114
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 115
    .line 116
    .line 117
    move-result-object v3

    .line 118
    move-object/from16 v4, p7

    .line 119
    .line 120
    invoke-interface {v4, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move v2, p3

    .line 124
    goto :goto_1

    .line 125
    :cond_2
    return-object v0
.end method

.method public final l()Lm8;
    .locals 0

    .line 1
    iget-object p0, p0, Lxd1;->v:Lm8;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    const-string p0, "surfaceSizeDefinition"

    .line 7
    .line 8
    invoke-static {p0}, Lyh0;->c(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    throw p0
.end method

.method public final m(I)Lm8;
    .locals 5

    .line 1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lxd1;->w:Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_3

    .line 12
    .line 13
    invoke-virtual {p0}, Lxd1;->l()Lm8;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    iget-object v0, v0, Lm8;->b:Ljava/util/LinkedHashMap;

    .line 18
    .line 19
    sget-object v2, Lla1;->d:Landroid/util/Size;

    .line 20
    .line 21
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0, v0, v2, p1}, Lxd1;->r(Ljava/util/LinkedHashMap;Landroid/util/Size;I)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0}, Lxd1;->l()Lm8;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    iget-object v0, v0, Lm8;->d:Ljava/util/LinkedHashMap;

    .line 32
    .line 33
    sget-object v2, Lla1;->f:Landroid/util/Size;

    .line 34
    .line 35
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    invoke-virtual {p0, v0, v2, p1}, Lxd1;->r(Ljava/util/LinkedHashMap;Landroid/util/Size;I)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {p0}, Lxd1;->l()Lm8;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    iget-object v0, v0, Lm8;->f:Ljava/util/LinkedHashMap;

    .line 46
    .line 47
    const/4 v2, 0x0

    .line 48
    invoke-virtual {p0, v0, p1, v2}, Lxd1;->q(Ljava/util/LinkedHashMap;ILandroid/util/Rational;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0}, Lxd1;->l()Lm8;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    iget-object v0, v0, Lm8;->g:Ljava/util/LinkedHashMap;

    .line 56
    .line 57
    sget-object v3, Lg5;->a:Landroid/util/Rational;

    .line 58
    .line 59
    invoke-virtual {p0, v0, p1, v3}, Lxd1;->q(Ljava/util/LinkedHashMap;ILandroid/util/Rational;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p0}, Lxd1;->l()Lm8;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    iget-object v0, v0, Lm8;->h:Ljava/util/LinkedHashMap;

    .line 67
    .line 68
    sget-object v3, Lg5;->c:Landroid/util/Rational;

    .line 69
    .line 70
    invoke-virtual {p0, v0, p1, v3}, Lxd1;->q(Ljava/util/LinkedHashMap;ILandroid/util/Rational;)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {p0}, Lxd1;->l()Lm8;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    iget-object v0, v0, Lm8;->i:Ljava/util/LinkedHashMap;

    .line 78
    .line 79
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 80
    .line 81
    const/16 v4, 0x1f

    .line 82
    .line 83
    if-lt v3, v4, :cond_2

    .line 84
    .line 85
    iget-boolean v3, p0, Lxd1;->s:Z

    .line 86
    .line 87
    if-nez v3, :cond_0

    .line 88
    .line 89
    goto :goto_0

    .line 90
    :cond_0
    invoke-static {}, Lz21;->g()Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 91
    .line 92
    .line 93
    move-result-object v3

    .line 94
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    .line 96
    .line 97
    iget-object v4, p0, Lxd1;->a:Lcg;

    .line 98
    .line 99
    check-cast v4, Lfc;

    .line 100
    .line 101
    invoke-virtual {v4, v3}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object v3

    .line 105
    check-cast v3, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 106
    .line 107
    if-nez v3, :cond_1

    .line 108
    .line 109
    goto :goto_0

    .line 110
    :cond_1
    const/4 v4, 0x1

    .line 111
    invoke-static {v3, p1, v4, v2}, Lxd1;->e(Landroid/hardware/camera2/params/StreamConfigurationMap;IZLandroid/util/Rational;)Landroid/util/Size;

    .line 112
    .line 113
    .line 114
    move-result-object v2

    .line 115
    if-eqz v2, :cond_2

    .line 116
    .line 117
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 118
    .line 119
    .line 120
    move-result-object v3

    .line 121
    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    :cond_2
    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 125
    .line 126
    .line 127
    move-result-object p1

    .line 128
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 129
    .line 130
    .line 131
    :cond_3
    invoke-virtual {p0}, Lxd1;->l()Lm8;

    .line 132
    .line 133
    .line 134
    move-result-object p0

    .line 135
    return-object p0
.end method

.method public final o(Lvd1;Ljava/util/ArrayList;Ljava/util/Map;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/LinkedHashMap;)Lxe1;
    .locals 45

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v6, p2

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    .line 1
    iget-boolean v11, v1, Lvd1;->f:Z

    .line 2
    const-string v12, "CXCP"

    invoke-static {v12}, Lnf2;->e(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 3
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "resolveSpecsBySettings: featureSettings = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4
    invoke-static {v12, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5
    :cond_0
    iget-boolean v13, v1, Lvd1;->g:Z

    iget-object v14, v1, Lvd1;->i:Landroid/util/Range;

    .line 6
    sget-object v4, Ljz;->V:Ljz;

    const-string v15, ". New configs: "

    iget-object v2, v0, Lxd1;->d:Ljava/lang/String;

    const-string v3, "No supported surface combination is found for camera device - Id : "

    if-nez v13, :cond_5

    move-object/from16 v17, v2

    .line 7
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 8
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v5

    move-object/from16 v19, v3

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v5, :cond_1

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v20

    add-int/lit8 v3, v3, 0x1

    move/from16 v21, v3

    move-object/from16 v3, v20

    check-cast v3, Lx6;

    .line 9
    iget-object v3, v3, Lx6;->a:Lde1;

    .line 10
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v3, v21

    goto :goto_0

    .line 11
    :cond_1
    new-instance v3, Lym;

    const/4 v5, 0x0

    .line 12
    invoke-direct {v3, v5}, Lym;-><init>(Z)V

    .line 13
    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v18

    invoke-interface/range {v18 .. v18}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_1
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_3

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v5, v20

    check-cast v5, Lbk1;

    .line 14
    invoke-interface {v7, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v22, v4

    move-object/from16 v4, v20

    check-cast v4, Ljava/util/List;

    if-eqz v4, :cond_2

    .line 15
    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v20

    if-nez v20, :cond_2

    .line 16
    invoke-static {v4, v3}, Ljava/util/Collections;->min(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v24, v4

    check-cast v24, Landroid/util/Size;

    .line 17
    invoke-interface {v5}, Lsf0;->s()I

    move-result v4

    .line 18
    invoke-interface {v5}, Lbk1;->j()Ltc1;

    move-result-object v28

    .line 19
    sget-object v5, Lde1;->e:Ltc1;

    .line 20
    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    invoke-virtual {v0, v4}, Lxd1;->m(I)Lm8;

    move-result-object v25

    .line 22
    iget v5, v1, Lvd1;->a:I

    .line 23
    sget-object v27, Lae1;->CAPTURE_SESSION_TABLES:Lae1;

    move/from16 v23, v4

    move/from16 v26, v5

    .line 24
    invoke-static/range {v23 .. v28}, Lo00;->q(ILandroid/util/Size;Lm8;ILae1;Ltc1;)Lde1;

    move-result-object v4

    .line 25
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v4, v22

    const/4 v5, 0x0

    goto :goto_1

    .line 26
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No available output size is found for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v3, 0x2e

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 27
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3
    move-object/from16 v22, v4

    const/16 v16, 0x2e

    .line 28
    sget-object v3, Lkz;->V:Lkz;

    move-object/from16 v5, v22

    move/from16 v4, v16

    move-object/from16 v16, v12

    move v12, v4

    move/from16 v18, v13

    move-object/from16 v13, v17

    move-object/from16 v10, v19

    move-object/from16 v4, v22

    .line 29
    invoke-virtual/range {v0 .. v5}, Lxd1;->a(Lvd1;Ljava/util/ArrayList;Ljava/util/Map;Ljava/util/List;Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_2

    .line 30
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". May be attempting to bind too many use cases. Existing surfaces: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 31
    const-string v2, ". GroupableFeature settings: "

    .line 32
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 33
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_5
    move-object v10, v3

    move-object/from16 v16, v12

    move/from16 v18, v13

    const/16 v12, 0x2e

    move-object v13, v2

    .line 34
    :goto_2
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 35
    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lbk1;

    .line 36
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v20, v3

    .line 37
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 38
    invoke-interface {v7, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v22

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v22, Ljava/util/List;

    invoke-interface/range {v22 .. v22}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v22

    :goto_4
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_b

    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    move-object/from16 v30, v4

    move-object/from16 v4, v23

    check-cast v4, Landroid/util/Size;

    .line 39
    invoke-interface {v5}, Lsf0;->s()I

    move-result v7

    move-object/from16 v23, v15

    .line 40
    invoke-interface {v5, v4}, Lbk1;->n(Landroid/util/Size;)I

    move-result v15

    .line 41
    invoke-interface {v5}, Lbk1;->j()Ltc1;

    move-result-object v29

    .line 42
    sget-object v24, Lde1;->e:Ltc1;

    .line 43
    invoke-virtual {v0, v7}, Lxd1;->m(I)Lm8;

    move-result-object v26

    move-object/from16 v25, v4

    .line 44
    iget v4, v1, Lvd1;->a:I

    move/from16 v27, v4

    .line 45
    iget-boolean v4, v1, Lvd1;->h:Z

    if-eqz v4, :cond_6

    .line 46
    sget-object v4, Lae1;->FEATURE_COMBINATION_TABLE:Lae1;

    :goto_5
    move-object/from16 v28, v4

    move/from16 v24, v7

    goto :goto_6

    .line 47
    :cond_6
    sget-object v4, Lae1;->CAPTURE_SESSION_TABLES:Lae1;

    goto :goto_5

    .line 48
    :goto_6
    invoke-static/range {v24 .. v29}, Lo00;->q(ILandroid/util/Size;Lm8;ILae1;Ltc1;)Lde1;

    move-result-object v4

    move/from16 v7, v24

    move-object/from16 v24, v13

    move v13, v7

    move-object/from16 v7, v25

    .line 49
    iget-object v4, v4, Lde1;->b:Lzd1;

    move-object/from16 v25, v10

    .line 50
    sget-object v10, Lh8;->h:Landroid/util/Range;

    invoke-static {v14, v10}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v26

    if-eqz v26, :cond_7

    const v13, 0x7fffffff

    goto :goto_7

    .line 51
    :cond_7
    invoke-virtual {v0, v13, v7, v11, v15}, Lxd1;->d(ILandroid/util/Size;ZI)I

    move-result v13

    :goto_7
    if-eqz v18, :cond_8

    .line 52
    sget-object v15, Lzd1;->NOT_SUPPORT:Lzd1;

    if-eq v4, v15, :cond_a

    .line 53
    invoke-static {v14, v10}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_8

    .line 54
    invoke-virtual {v14}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    if-ge v13, v10, :cond_8

    goto :goto_8

    .line 55
    :cond_8
    invoke-virtual {v3, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Set;

    if-nez v10, :cond_9

    .line 56
    new-instance v10, Ljava/util/LinkedHashSet;

    invoke-direct {v10}, Ljava/util/LinkedHashSet;-><init>()V

    .line 57
    invoke-interface {v3, v4, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    :cond_9
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v10, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    .line 59
    invoke-virtual {v12, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 60
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v10, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_a
    :goto_8
    move-object/from16 v7, p3

    move-object/from16 v15, v23

    move-object/from16 v13, v24

    move-object/from16 v10, v25

    move-object/from16 v4, v30

    goto/16 :goto_4

    :cond_b
    move-object/from16 v30, v4

    move-object/from16 v25, v10

    move-object/from16 v24, v13

    move-object/from16 v23, v15

    .line 61
    invoke-interface {v2, v5, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v7, p3

    move-object/from16 v3, v20

    const/16 v12, 0x2e

    goto/16 :goto_3

    :cond_c
    move-object/from16 v30, v4

    move-object/from16 v25, v10

    move-object/from16 v24, v13

    move-object/from16 v23, v15

    .line 62
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 63
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_9
    iget-object v10, v0, Lxd1;->a:Lcg;

    if-ge v5, v4, :cond_17

    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v5, v5, 0x1

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 64
    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v2, v13}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v13, Ljava/util/List;

    .line 65
    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lbk1;

    invoke-interface {v7}, Lsf0;->s()I

    move-result v7

    .line 66
    iget-object v15, v0, Lxd1;->A:Lo00;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 67
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v15, v0, Lxd1;->x:Lhc1;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 p3, 0x0

    .line 68
    new-instance v12, Lbh;

    invoke-direct {v12, v10, v15}, Lbh;-><init>(Lcg;Lhc1;)V

    .line 69
    const-class v10, Landroidx/camera/camera2/compat/quirk/Nexus4AndroidLTargetAspectRatioQuirk;

    .line 70
    invoke-static {}, Llw;->a()Lrz0;

    move-result-object v15

    invoke-virtual {v15, v10}, Lrz0;->b(Ljava/lang/Class;)Lnz0;

    move-result-object v10

    .line 71
    check-cast v10, Landroidx/camera/camera2/compat/quirk/Nexus4AndroidLTargetAspectRatioQuirk;

    if-eqz v10, :cond_d

    goto :goto_a

    .line 72
    :cond_d
    invoke-virtual {v12}, Lbh;->a()Lrz0;

    move-result-object v10

    const-class v12, Landroidx/camera/camera2/compat/quirk/AspectRatioLegacyApi21Quirk;

    invoke-virtual {v10, v12}, Lrz0;->b(Ljava/lang/Class;)Lnz0;

    move-result-object v10

    check-cast v10, Landroidx/camera/camera2/compat/quirk/AspectRatioLegacyApi21Quirk;

    if-eqz v10, :cond_e

    :goto_a
    const/16 v10, 0x100

    .line 73
    invoke-virtual {v0, v10}, Lxd1;->m(I)Lm8;

    move-result-object v12

    .line 74
    iget-object v12, v12, Lm8;->f:Ljava/util/LinkedHashMap;

    .line 75
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v12, v10}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/util/Size;

    if-eqz v10, :cond_e

    .line 76
    new-instance v12, Landroid/util/Rational;

    invoke-virtual {v10}, Landroid/util/Size;->getWidth()I

    move-result v15

    invoke-virtual {v10}, Landroid/util/Size;->getHeight()I

    move-result v10

    invoke-direct {v12, v15, v10}, Landroid/util/Rational;-><init>(II)V

    goto :goto_b

    :cond_e
    move-object/from16 v12, p3

    :goto_b
    if-nez v12, :cond_f

    .line 77
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10, v13}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object/from16 v22, v2

    goto :goto_e

    .line 78
    :cond_f
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 79
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 80
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_c
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_11

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v22, v2

    move-object/from16 v2, v20

    check-cast v2, Landroid/util/Size;

    .line 81
    invoke-static {v12, v2}, Lg5;->a(Landroid/util/Rational;Landroid/util/Size;)Z

    move-result v20

    if-eqz v20, :cond_10

    .line 82
    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 83
    :cond_10
    invoke-virtual {v15, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_d
    move-object/from16 v2, v22

    goto :goto_c

    :cond_11
    move-object/from16 v22, v2

    const/4 v2, 0x0

    .line 84
    invoke-virtual {v15, v2, v10}, Ljava/util/ArrayList;->addAll(ILjava/util/Collection;)Z

    move-object v10, v15

    .line 85
    :goto_e
    sget-object v2, Lde1;->e:Ltc1;

    .line 86
    sget-object v2, Lde1;->h:Ljava/util/LinkedHashMap;

    .line 87
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lbe1;

    if-nez v2, :cond_12

    sget-object v2, Lbe1;->PRIV:Lbe1;

    .line 88
    :cond_12
    iget-object v7, v0, Lxd1;->z:Lfp0;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 89
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 90
    iget-object v7, v7, Lfp0;->a:Landroidx/camera/camera2/compat/quirk/ExtraCroppingQuirk;

    if-nez v7, :cond_13

    goto :goto_10

    .line 91
    :cond_13
    invoke-static {v2}, Landroidx/camera/camera2/compat/quirk/ExtraCroppingQuirk;->b(Lbe1;)Landroid/util/Size;

    move-result-object v2

    if-nez v2, :cond_14

    goto :goto_10

    .line 92
    :cond_14
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 93
    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v12

    const/4 v13, 0x0

    :cond_15
    :goto_f
    if-ge v13, v12, :cond_16

    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v13, v13, 0x1

    check-cast v15, Landroid/util/Size;

    .line 95
    invoke-static {v15, v2}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v20

    if-nez v20, :cond_15

    .line 96
    invoke-virtual {v7, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_16
    move-object v10, v7

    .line 97
    :goto_10
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v22

    goto/16 :goto_9

    :cond_17
    const/16 p3, 0x0

    .line 98
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 99
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 100
    iget-object v12, v0, Lxd1;->C:Lke0;

    if-eqz v11, :cond_1b

    .line 101
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 102
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_18

    move-object/from16 v4, v30

    :goto_11
    move-object/from16 v22, v2

    const/16 v20, 0x1

    goto :goto_14

    .line 103
    :cond_18
    invoke-static {v3}, Lke0;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    .line 104
    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v4}, Lhm;->g(Ljava/lang/Iterable;)I

    move-result v15

    invoke-direct {v5, v15}, Ljava/util/ArrayList;-><init>(I)V

    .line 105
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_12
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_1a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 106
    check-cast v15, Landroid/util/Size;

    const/16 v20, 0x1

    .line 107
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v13

    move-object/from16 v22, v2

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v13}, Ljava/util/ArrayList;-><init>(I)V

    move-object/from16 v26, v4

    const/4 v4, 0x0

    :goto_13
    if-ge v4, v13, :cond_19

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    .line 108
    :cond_19
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v22

    move-object/from16 v4, v26

    goto :goto_12

    :cond_1a
    move-object v4, v5

    goto :goto_11

    :goto_14
    move-object/from16 v29, v4

    :goto_15
    move-object/from16 v28, v7

    goto/16 :goto_1a

    :cond_1b
    move-object/from16 v22, v2

    const/16 v20, 0x1

    .line 109
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    move/from16 v4, v20

    const/4 v5, 0x0

    :goto_16
    if-ge v5, v2, :cond_1c

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v5, v5, 0x1

    check-cast v13, Ljava/util/List;

    .line 110
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    mul-int/2addr v4, v13

    goto :goto_16

    :cond_1c
    if-eqz v4, :cond_70

    .line 111
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    :goto_17
    if-ge v5, v4, :cond_1d

    .line 112
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 113
    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_17

    :cond_1d
    const/4 v5, 0x0

    .line 114
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v5

    div-int v5, v4, v5

    .line 115
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v13

    move/from16 v26, v4

    move v15, v5

    const/4 v5, 0x0

    :goto_18
    if-ge v5, v13, :cond_20

    .line 116
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v27

    move-object/from16 v28, v7

    move-object/from16 v7, v27

    check-cast v7, Ljava/util/List;

    const/4 v8, 0x0

    :goto_19
    if-ge v8, v4, :cond_1e

    .line 117
    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v27

    move-object/from16 v29, v2

    move-object/from16 v2, v27

    check-cast v2, Ljava/util/List;

    .line 118
    rem-int v27, v8, v26

    move/from16 v30, v4

    div-int v4, v27, v15

    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v2, v29

    move/from16 v4, v30

    goto :goto_19

    :cond_1e
    move-object/from16 v29, v2

    move/from16 v30, v4

    .line 119
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v5, v2, :cond_1f

    add-int/lit8 v2, v5, 0x1

    .line 120
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    div-int v2, v15, v2

    move/from16 v26, v15

    move v15, v2

    :cond_1f
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v8, p4

    move-object/from16 v7, v28

    move-object/from16 v2, v29

    move/from16 v4, v30

    goto :goto_18

    :cond_20
    move-object/from16 v29, v2

    goto/16 :goto_15

    .line 121
    :goto_1a
    sget-object v2, Lvc1;->a:Lf7;

    .line 122
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v5, 0x0

    :cond_21
    if-ge v5, v2, :cond_22

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v5, v5, 0x1

    check-cast v3, Lx6;

    .line 123
    iget-object v4, v3, Lx6;->e:Ljava/util/List;

    const/4 v13, 0x0

    .line 124
    invoke-interface {v4, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldk1;

    .line 125
    iget-object v3, v3, Lx6;->f:Lio;

    .line 126
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v4}, Lvc1;->c(Lio;Ldk1;)Z

    move-result v3

    if-eqz v3, :cond_21

    :goto_1b
    move/from16 v5, v20

    goto :goto_1c

    :cond_22
    const/4 v13, 0x0

    .line 127
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_23
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_24

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lbk1;

    .line 128
    invoke-interface {v3}, Lbk1;->k()Ldk1;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v4}, Lvc1;->c(Lio;Ldk1;)Z

    move-result v3

    if-eqz v3, :cond_23

    goto :goto_1b

    :cond_24
    move v5, v13

    .line 129
    :goto_1c
    iget-boolean v2, v0, Lxd1;->r:Z

    if-eqz v2, :cond_28

    if-nez v5, :cond_28

    .line 130
    invoke-interface/range {v29 .. v29}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    move-object/from16 v2, p3

    :goto_1d
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_26

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/util/List;

    move-object v2, v1

    .line 131
    iget v1, v2, Lvd1;->a:I

    const/4 v8, 0x0

    move-object/from16 v4, p4

    move-object v5, v9

    move-object/from16 v7, v28

    move-object v9, v2

    move-object v2, v6

    move-object/from16 v6, v22

    .line 132
    invoke-virtual/range {v0 .. v8}, Lxd1;->k(ILjava/util/ArrayList;Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashMap;Z)Ljava/util/ArrayList;

    move-result-object v1

    move-object v3, v6

    move-object v4, v7

    move-object v6, v2

    .line 133
    invoke-virtual {v0, v9, v1, v3, v4}, Lxd1;->f(Lvd1;Ljava/util/ArrayList;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashMap;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_25

    goto :goto_1e

    .line 134
    :cond_25
    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->clear()V

    .line 135
    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->clear()V

    move-object/from16 v22, v3

    move-object/from16 v28, v4

    move-object v1, v9

    move-object/from16 v9, p5

    goto :goto_1d

    :cond_26
    move-object v9, v1

    move-object/from16 v3, v22

    move-object/from16 v4, v28

    .line 136
    :goto_1e
    invoke-static/range {v16 .. v16}, Lnf2;->e(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 137
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "orderedSurfaceConfigListForStreamUseCase = "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v15, v16

    .line 138
    invoke-static {v15, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1f

    :cond_27
    move-object/from16 v15, v16

    goto :goto_1f

    :cond_28
    move-object v9, v1

    move-object/from16 v15, v16

    move-object/from16 v3, v22

    move-object/from16 v4, v28

    move-object/from16 v2, p3

    .line 139
    :goto_1f
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    move v5, v13

    const v7, 0x7fffffff

    :goto_20
    if-ge v5, v1, :cond_29

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v5, v5, 0x1

    check-cast v8, Lx6;

    .line 140
    iget v13, v8, Lx6;->b:I

    move/from16 v16, v1

    .line 141
    iget-object v1, v8, Lx6;->c:Landroid/util/Size;

    .line 142
    iget v8, v8, Lx6;->j:I

    .line 143
    invoke-virtual {v0, v13, v1, v11, v8}, Lxd1;->d(ILandroid/util/Size;ZI)I

    move-result v1

    .line 144
    invoke-static {v7, v1}, Ljava/lang/Math;->min(II)I

    move-result v7

    move/from16 v1, v16

    const/4 v13, 0x0

    goto :goto_20

    .line 145
    :cond_29
    invoke-interface/range {v29 .. v29}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    move-object/from16 v26, p3

    move-object/from16 v27, v26

    const v1, 0x7fffffff

    const v5, 0x7fffffff

    const/16 v16, 0x0

    const/16 v22, 0x0

    :goto_21
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const-string v28, "Required value was null."

    if-eqz v8, :cond_39

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    .line 146
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    move/from16 v29, v7

    .line 147
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    move/from16 v30, v1

    .line 148
    iget v1, v9, Lvd1;->a:I

    move-object/from16 v31, v3

    move-object v3, v8

    .line 149
    iget-boolean v8, v9, Lvd1;->h:Z

    move-object/from16 v33, v4

    move/from16 v9, v30

    move-object/from16 v32, v31

    move-object/from16 v4, p4

    move-object/from16 v31, v12

    move-object/from16 v30, v13

    move/from16 v13, v29

    move-object v12, v2

    move-object/from16 v29, v10

    move-object/from16 v2, p2

    move v10, v5

    move-object/from16 v5, p5

    .line 150
    invoke-virtual/range {v0 .. v8}, Lxd1;->k(ILjava/util/ArrayList;Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashMap;Z)Ljava/util/ArrayList;

    move-result-object v1

    move-object v8, v3

    move-object v2, v6

    move-object v3, v7

    .line 151
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object/from16 v35, v6

    move-object/from16 v34, v8

    move v8, v13

    const/4 v6, 0x0

    :goto_22
    invoke-interface/range {v35 .. v35}, Ljava/util/Iterator;->hasNext()Z

    move-result v36

    if-eqz v36, :cond_2a

    add-int/lit8 v36, v6, 0x1

    invoke-interface/range {v35 .. v35}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v37

    move-object/from16 v38, v12

    move-object/from16 v12, v37

    check-cast v12, Landroid/util/Size;

    .line 152
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lbk1;

    .line 153
    invoke-interface {v6}, Lsf0;->s()I

    move-result v4

    .line 154
    invoke-interface {v6, v12}, Lbk1;->n(Landroid/util/Size;)I

    move-result v6

    .line 155
    invoke-virtual {v0, v4, v12, v11, v6}, Lxd1;->d(ILandroid/util/Size;ZI)I

    move-result v4

    .line 156
    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    move-result v8

    move-object/from16 v4, p4

    move/from16 v6, v36

    move-object/from16 v12, v38

    goto :goto_22

    :cond_2a
    move-object/from16 v38, v12

    .line 157
    sget-object v4, Lh8;->h:Landroid/util/Range;

    invoke-static {v14, v4}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2b

    if-ge v8, v13, :cond_2b

    .line 158
    invoke-virtual {v14}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-ge v8, v4, :cond_2b

    const/4 v12, 0x0

    goto :goto_23

    :cond_2b
    move/from16 v12, v20

    .line 159
    :goto_23
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 160
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v0, 0x0

    const/16 v35, 0x0

    :goto_24
    if-ge v0, v6, :cond_30

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v36

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v37, v35, 0x1

    if-ltz v35, :cond_2f

    move/from16 v39, v0

    move-object/from16 v0, v36

    check-cast v0, Lde1;

    move-object/from16 v36, v1

    .line 161
    invoke-static/range {v35 .. v35}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx6;

    if-eqz v1, :cond_2d

    .line 162
    iget-object v1, v1, Lx6;->d:Lay;

    if-nez v1, :cond_2c

    goto :goto_25

    :cond_2c
    move/from16 v35, v11

    move-object/from16 v11, p6

    goto :goto_26

    .line 163
    :cond_2d
    :goto_25
    invoke-static/range {v35 .. v35}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move/from16 v35, v11

    move-object/from16 v11, p6

    invoke-virtual {v11, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2e

    check-cast v1, Lay;

    .line 164
    :goto_26
    invoke-interface {v4, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v11, v35

    move-object/from16 v1, v36

    move/from16 v35, v37

    move/from16 v0, v39

    goto :goto_24

    .line 165
    :cond_2e
    invoke-static/range {v28 .. v28}, Lb5;->v(Ljava/lang/String;)V

    return-object p3

    .line 166
    :cond_2f
    invoke-static {}, Lgm;->f()V

    throw p3

    :cond_30
    move-object/from16 v36, v1

    move/from16 v35, v11

    move-object/from16 v11, p6

    .line 167
    sget-object v0, Luk0;->NONE:Luk0;

    move-object v1, v0

    new-instance v0, Lsd1;

    move v6, v13

    move-object v13, v3

    move-object/from16 v3, v36

    move/from16 v36, v6

    move-object v7, v1

    move-object v6, v5

    move/from16 v37, v12

    move-object/from16 v1, p0

    move-object/from16 v5, p4

    move-object v12, v2

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v6}, Lsd1;-><init>(Lxd1;Lvd1;Ljava/util/ArrayList;Ljava/util/LinkedHashMap;Ljava/util/List;Ljava/util/ArrayList;)V

    move-object v4, v2

    move-object v2, v0

    move-object v0, v1

    move-object v1, v4

    move-object v4, v5

    move-object v5, v6

    invoke-static {v7, v2}, Lbf2;->a(Luk0;Lj90;)Lok0;

    move-result-object v2

    if-nez v16, :cond_34

    .line 168
    invoke-interface {v2}, Lok0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_34

    const v2, 0x7fffffff

    if-ne v9, v2, :cond_31

    goto :goto_27

    :cond_31
    if-ge v9, v8, :cond_32

    :goto_27
    move v9, v8

    move-object/from16 v26, v34

    :cond_32
    if-eqz v37, :cond_34

    if-eqz v22, :cond_33

    move v9, v8

    move/from16 v43, v10

    move-object/from16 v41, v27

    move-object/from16 v40, v34

    goto/16 :goto_2a

    :cond_33
    move v9, v8

    move/from16 v16, v20

    move-object/from16 v26, v34

    :cond_34
    if-eqz v38, :cond_38

    if-nez v22, :cond_38

    .line 169
    invoke-virtual {v0, v1, v3, v12, v13}, Lxd1;->f(Lvd1;Ljava/util/ArrayList;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashMap;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_38

    const v2, 0x7fffffff

    if-ne v10, v2, :cond_35

    goto :goto_28

    :cond_35
    if-ge v10, v8, :cond_36

    :goto_28
    move v10, v8

    move-object/from16 v27, v34

    :cond_36
    if-eqz v37, :cond_38

    if-eqz v16, :cond_37

    move/from16 v43, v8

    move-object/from16 v40, v26

    move-object/from16 v41, v34

    goto/16 :goto_2a

    :cond_37
    move v2, v9

    move-object v9, v1

    move v1, v2

    move-object/from16 v6, p2

    move v5, v8

    move/from16 v22, v20

    move-object/from16 v10, v29

    move-object/from16 v13, v30

    move-object/from16 v12, v31

    move-object/from16 v3, v32

    move-object/from16 v4, v33

    move-object/from16 v27, v34

    :goto_29
    move/from16 v11, v35

    move/from16 v7, v36

    move-object/from16 v2, v38

    goto/16 :goto_21

    :cond_38
    move v2, v9

    move-object v9, v1

    move v1, v2

    move-object/from16 v6, p2

    move v5, v10

    move-object/from16 v10, v29

    move-object/from16 v13, v30

    move-object/from16 v12, v31

    move-object/from16 v3, v32

    move-object/from16 v4, v33

    goto :goto_29

    :cond_39
    move-object/from16 v29, v9

    move v9, v1

    move-object/from16 v1, v29

    move-object/from16 v38, v2

    move-object/from16 v32, v3

    move-object/from16 v33, v4

    move-object/from16 v29, v10

    move/from16 v35, v11

    move-object/from16 v31, v12

    move-object/from16 v4, p4

    move-object/from16 v11, p6

    move v10, v5

    move-object/from16 v5, p5

    move/from16 v43, v10

    move-object/from16 v40, v26

    move-object/from16 v41, v27

    :goto_2a
    if-nez v40, :cond_3b

    :cond_3a
    :goto_2b
    move-object/from16 v2, p3

    goto :goto_2c

    :cond_3b
    if-eqz v18, :cond_3c

    .line 170
    sget-object v2, Lh8;->h:Landroid/util/Range;

    invoke-static {v14, v2}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3c

    const v2, 0x7fffffff

    if-eq v9, v2, :cond_3a

    .line 171
    invoke-virtual {v14}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-ge v9, v2, :cond_3c

    goto :goto_2b

    .line 172
    :cond_3c
    new-instance v39, Ltd1;

    const v44, 0x7fffffff

    move/from16 v42, v9

    invoke-direct/range {v39 .. v44}, Ltd1;-><init>(Ljava/util/List;Ljava/util/List;III)V

    move-object/from16 v2, v39

    :goto_2c
    if-eqz v2, :cond_6f

    .line 173
    iget v0, v2, Ltd1;->c:I

    iget-object v3, v2, Ltd1;->a:Ljava/util/List;

    .line 174
    invoke-static {v15}, Lnf2;->e(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3d

    .line 175
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "resolveSpecsBySettings: bestSizesAndFps = "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 176
    invoke-static {v15, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    :cond_3d
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    .line 178
    sget-object v7, Lh8;->h:Landroid/util/Range;

    .line 179
    invoke-static {v14, v7}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_42

    if-eqz v35, :cond_3e

    move-object/from16 v8, v31

    .line 180
    invoke-virtual {v8, v3}, Lke0;->b(Ljava/util/List;)[Landroid/util/Range;

    move-result-object v7

    goto :goto_2d

    .line 181
    :cond_3e
    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v10, v29

    check-cast v10, Lfc;

    invoke-virtual {v10, v7}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Landroid/util/Range;

    .line 182
    :goto_2d
    invoke-static {v14, v0, v7}, Lxd1;->c(Landroid/util/Range;I[Landroid/util/Range;)Landroid/util/Range;

    move-result-object v8

    if-nez v18, :cond_3f

    .line 183
    iget-boolean v9, v1, Lvd1;->j:Z

    if-eqz v9, :cond_40

    .line 184
    :cond_3f
    invoke-virtual {v8, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_41

    :cond_40
    move-object v7, v8

    goto :goto_2e

    .line 185
    :cond_41
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Target FPS range "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " is not supported. Max FPS supported by the calculated best combination: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 186
    const-string v0, ". Calculated best FPS range for device: "

    .line 187
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 188
    invoke-static {v7}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 189
    const-string v2, ". Device supported FPS ranges: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v12, 0x2e

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 190
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_42
    move-object/from16 v8, v31

    if-eqz v35, :cond_43

    .line 191
    invoke-virtual {v8, v3}, Lke0;->b(Ljava/util/List;)[Landroid/util/Range;

    move-result-object v7

    .line 192
    sget-object v8, Lke0;->f:Landroid/util/Range;

    .line 193
    invoke-static {v8, v0, v7}, Lxd1;->c(Landroid/util/Range;I[Landroid/util/Range;)Landroid/util/Range;

    move-result-object v7

    .line 194
    :cond_43
    :goto_2e
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v8, 0x0

    :goto_2f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v10, "Null expectedFrameRateRange"

    if-eqz v9, :cond_4b

    add-int/lit8 v9, v8, 0x1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lbk1;

    .line 195
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v8

    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/util/Size;

    .line 196
    invoke-static {v8}, Lh8;->a(Landroid/util/Size;)Ldh1;

    move-result-object v8

    .line 197
    invoke-static/range {v35 .. v35}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    iput-object v13, v8, Ldh1;->e:Ljava/lang/Object;

    .line 198
    invoke-virtual {v11, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    if-eqz v13, :cond_4a

    check-cast v13, Lay;

    .line 199
    iput-object v13, v8, Ldh1;->d:Ljava/lang/Object;

    .line 200
    sget-object v13, Lvc1;->a:Lf7;

    .line 201
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 202
    invoke-static {}, Lzr0;->o()Lzr0;

    move-result-object v13

    .line 203
    sget-object v14, Lzc;->d0:Lf7;

    invoke-interface {v12, v14}, Ld01;->b(Lf7;)Z

    move-result v15

    if-eqz v15, :cond_44

    .line 204
    invoke-interface {v12, v14}, Ld01;->f(Lf7;)Ljava/lang/Object;

    move-result-object v15

    .line 205
    invoke-virtual {v13, v14, v15}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 206
    :cond_44
    sget-object v14, Lbk1;->M:Lf7;

    invoke-interface {v12, v14}, Ld01;->b(Lf7;)Z

    move-result v15

    if-eqz v15, :cond_45

    .line 207
    invoke-interface {v12, v14}, Ld01;->f(Lf7;)Ljava/lang/Object;

    move-result-object v15

    .line 208
    invoke-virtual {v13, v14, v15}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 209
    :cond_45
    sget-object v14, Lmf0;->W:Lf7;

    invoke-interface {v12, v14}, Ld01;->b(Lf7;)Z

    move-result v15

    if-eqz v15, :cond_46

    .line 210
    invoke-interface {v12, v14}, Ld01;->f(Lf7;)Ljava/lang/Object;

    move-result-object v15

    .line 211
    invoke-virtual {v13, v14, v15}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 212
    :cond_46
    sget-object v14, Lsf0;->l:Lf7;

    invoke-interface {v12, v14}, Ld01;->b(Lf7;)Z

    move-result v15

    if-eqz v15, :cond_47

    .line 213
    invoke-interface {v12, v14}, Ld01;->f(Lf7;)Ljava/lang/Object;

    move-result-object v15

    .line 214
    invoke-virtual {v13, v14, v15}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 215
    :cond_47
    new-instance v14, Lzc;

    const/4 v15, 0x5

    .line 216
    invoke-direct {v14, v15, v13}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 217
    iput-object v14, v8, Ldh1;->g:Ljava/lang/Object;

    .line 218
    iget-boolean v13, v1, Lvd1;->c:Z

    .line 219
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    iput-object v13, v8, Ldh1;->h:Ljava/lang/Object;

    .line 220
    sget-object v13, Lh8;->h:Landroid/util/Range;

    invoke-static {v7, v13}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_49

    if-eqz v7, :cond_48

    .line 221
    iput-object v7, v8, Ldh1;->f:Ljava/lang/Object;

    goto :goto_30

    .line 222
    :cond_48
    invoke-static {v10}, Lox0;->e(Ljava/lang/String;)V

    return-object p3

    .line 223
    :cond_49
    :goto_30
    invoke-virtual {v8}, Ldh1;->a()Lh8;

    move-result-object v8

    invoke-interface {v6, v12, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v8, v9

    goto/16 :goto_2f

    .line 224
    :cond_4a
    invoke-static/range {v28 .. v28}, Lb5;->g(Ljava/lang/String;)V

    return-object p3

    .line 225
    :cond_4b
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    if-eqz v38, :cond_6e

    .line 226
    iget-object v4, v2, Ltd1;->b:Ljava/util/List;

    .line 227
    iget v5, v2, Ltd1;->d:I

    if-ne v0, v5, :cond_6e

    .line 228
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    .line 229
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-ne v0, v5, :cond_6e

    .line 230
    invoke-static {v3, v4}, Lfm;->F(Ljava/lang/Iterable;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v0

    .line 231
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4c

    goto :goto_31

    .line 232
    :cond_4c
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :cond_4d
    if-ge v5, v3, :cond_4e

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v5, v5, 0x1

    check-cast v4, Lbv0;

    .line 233
    iget-object v7, v4, Lbv0;->V:Ljava/lang/Object;

    .line 234
    iget-object v4, v4, Lbv0;->W:Ljava/lang/Object;

    .line 235
    invoke-static {v7, v4}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4d

    goto/16 :goto_3f

    .line 236
    :cond_4e
    :goto_31
    sget-object v0, Lvc1;->a:Lf7;

    .line 237
    invoke-virtual/range {v29 .. v29}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 238
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    const-string v4, "Null dynamicRange"

    if-ge v0, v3, :cond_4f

    goto/16 :goto_3c

    .line 239
    :cond_4f
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 240
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :goto_32
    if-ge v5, v3, :cond_51

    move-object/from16 v7, p2

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v5, v5, 0x1

    check-cast v8, Lx6;

    .line 241
    iget-object v8, v8, Lx6;->f:Lio;

    if-eqz v8, :cond_50

    goto :goto_32

    .line 242
    :cond_50
    invoke-static/range {v28 .. v28}, Lb5;->g(Ljava/lang/String;)V

    return-object p3

    :cond_51
    move-object/from16 v7, p2

    .line 243
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :goto_33
    if-ge v5, v3, :cond_54

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v5, v5, 0x1

    check-cast v8, Lbk1;

    .line 244
    invoke-virtual {v6, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_53

    check-cast v8, Lh8;

    .line 245
    iget-object v8, v8, Lh8;->f:Lio;

    if-eqz v8, :cond_52

    goto :goto_33

    .line 246
    :cond_52
    invoke-static/range {v28 .. v28}, Lb5;->g(Ljava/lang/String;)V

    return-object p3

    :cond_53
    invoke-static/range {v28 .. v28}, Lb5;->g(Ljava/lang/String;)V

    return-object p3

    .line 247
    :cond_54
    invoke-static {}, Ll1;->f()Landroid/hardware/camera2/CameraCharacteristics$Key;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v5, v29

    check-cast v5, Lfc;

    invoke-virtual {v5, v3}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [J

    if-eqz v3, :cond_67

    .line 248
    array-length v5, v3

    if-nez v5, :cond_55

    goto/16 :goto_3c

    .line 249
    :cond_55
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 250
    array-length v8, v3

    const/4 v9, 0x0

    :goto_34
    if-ge v9, v8, :cond_56

    aget-wide v11, v3, v9

    .line 251
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_34

    .line 252
    :cond_56
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    .line 253
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-wide/16 v11, 0x0

    if-eqz v9, :cond_59

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lx6;

    .line 254
    iget-object v9, v8, Lx6;->f:Lio;

    .line 255
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 256
    sget-object v13, Lzc;->d0:Lf7;

    .line 257
    invoke-interface {v9, v13}, Lio;->b(Lf7;)Z

    move-result v9

    if-nez v9, :cond_57

    :goto_35
    move/from16 v9, v20

    const/4 v8, 0x0

    goto :goto_37

    .line 258
    :cond_57
    iget-object v8, v8, Lx6;->f:Lio;

    .line 259
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v8, v13}, Lio;->f(Lf7;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    cmp-long v8, v8, v11

    if-nez v8, :cond_58

    goto :goto_35

    :cond_58
    move/from16 v8, v20

    :goto_36
    const/4 v9, 0x0

    goto :goto_37

    :cond_59
    const/4 v8, 0x0

    goto :goto_36

    .line 260
    :goto_37
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v13

    move v14, v9

    move v9, v8

    const/4 v8, 0x0

    :goto_38
    if-ge v8, v13, :cond_5f

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v8, v8, 0x1

    check-cast v15, Lbk1;

    move-wide/from16 p0, v11

    .line 261
    sget-object v11, Lzc;->d0:Lf7;

    invoke-interface {v15, v11}, Ld01;->b(Lf7;)Z

    move-result v12

    const-string v16, "Either all use cases must have non-default stream use case assigned or none should have it"

    if-nez v12, :cond_5b

    if-nez v9, :cond_5a

    :goto_39
    move-wide/from16 v11, p0

    move/from16 v14, v20

    goto :goto_38

    .line 262
    :cond_5a
    invoke-static/range {v16 .. v16}, Lb5;->v(Ljava/lang/String;)V

    return-object p3

    .line 263
    :cond_5b
    invoke-interface {v15, v11}, Ld01;->f(Lf7;)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    cmp-long v15, v11, p0

    if-nez v15, :cond_5d

    if-nez v9, :cond_5c

    goto :goto_39

    .line 264
    :cond_5c
    invoke-static/range {v16 .. v16}, Lb5;->v(Ljava/lang/String;)V

    return-object p3

    :cond_5d
    if-nez v14, :cond_5e

    .line 265
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-wide/from16 v11, p0

    move/from16 v9, v20

    goto :goto_38

    .line 266
    :cond_5e
    invoke-static/range {v16 .. v16}, Lb5;->v(Ljava/lang/String;)V

    return-object p3

    :cond_5f
    if-nez v14, :cond_67

    .line 267
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_60
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_61

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    .line 268
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_60

    goto/16 :goto_3c

    .line 269
    :cond_61
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :cond_62
    :goto_3a
    if-ge v5, v3, :cond_65

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v5, v5, 0x1

    check-cast v8, Lx6;

    .line 270
    iget-object v9, v8, Lx6;->f:Lio;

    .line 271
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 272
    sget-object v11, Lzc;->d0:Lf7;

    .line 273
    invoke-interface {v9, v11}, Lio;->f(Lf7;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Long;

    .line 274
    invoke-static {v9, v11}, Lvc1;->a(Lio;Ljava/lang/Long;)Lzc;

    move-result-object v9

    if-eqz v9, :cond_62

    .line 275
    iget-object v11, v8, Lx6;->c:Landroid/util/Size;

    .line 276
    invoke-static {v11}, Lh8;->a(Landroid/util/Size;)Ldh1;

    move-result-object v11

    .line 277
    iget v12, v8, Lx6;->g:I

    .line 278
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    iput-object v12, v11, Ldh1;->e:Ljava/lang/Object;

    .line 279
    iget-object v12, v8, Lx6;->h:Landroid/util/Range;

    if-eqz v12, :cond_64

    .line 280
    iput-object v12, v11, Ldh1;->f:Ljava/lang/Object;

    .line 281
    iget-object v12, v8, Lx6;->d:Lay;

    if-eqz v12, :cond_63

    .line 282
    iput-object v12, v11, Ldh1;->d:Ljava/lang/Object;

    .line 283
    iput-object v9, v11, Ldh1;->g:Ljava/lang/Object;

    .line 284
    invoke-virtual {v11}, Ldh1;->a()Lh8;

    move-result-object v9

    .line 285
    invoke-interface {v1, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3a

    .line 286
    :cond_63
    invoke-static {v4}, Lox0;->e(Ljava/lang/String;)V

    return-object p3

    .line 287
    :cond_64
    invoke-static {v10}, Lox0;->e(Ljava/lang/String;)V

    return-object p3

    .line 288
    :cond_65
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :cond_66
    :goto_3b
    if-ge v5, v3, :cond_6e

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v5, v5, 0x1

    check-cast v4, Lbk1;

    .line 289
    invoke-virtual {v6, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lh8;

    .line 290
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 291
    iget-object v8, v7, Lh8;->f:Lio;

    .line 292
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 293
    sget-object v9, Lzc;->d0:Lf7;

    .line 294
    invoke-interface {v8, v9}, Lio;->f(Lf7;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    .line 295
    invoke-static {v8, v9}, Lvc1;->a(Lio;Ljava/lang/Long;)Lzc;

    move-result-object v8

    if-eqz v8, :cond_66

    .line 296
    invoke-virtual {v7}, Lh8;->b()Ldh1;

    move-result-object v7

    .line 297
    iput-object v8, v7, Ldh1;->g:Ljava/lang/Object;

    .line 298
    invoke-virtual {v7}, Ldh1;->a()Lh8;

    move-result-object v7

    invoke-interface {v6, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3b

    .line 299
    :cond_67
    :goto_3c
    sget-object v0, Lvc1;->a:Lf7;

    .line 300
    invoke-interface/range {v38 .. v38}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v5, 0x0

    :goto_3d
    if-ge v5, v0, :cond_6e

    move-object/from16 v12, v38

    .line 301
    invoke-interface {v12, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde1;

    .line 302
    iget-object v3, v3, Lde1;->c:Ltc1;

    .line 303
    invoke-virtual {v3}, Ltc1;->a()J

    move-result-wide v7

    .line 304
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v9, v32

    invoke-interface {v9, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6b

    .line 305
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx6;

    .line 306
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 307
    iget-object v11, v3, Lx6;->f:Lio;

    .line 308
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 309
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 310
    invoke-static {v11, v7}, Lvc1;->a(Lio;Ljava/lang/Long;)Lzc;

    move-result-object v7

    if-eqz v7, :cond_68

    .line 311
    iget-object v8, v3, Lx6;->c:Landroid/util/Size;

    .line 312
    invoke-static {v8}, Lh8;->a(Landroid/util/Size;)Ldh1;

    move-result-object v8

    .line 313
    iget v11, v3, Lx6;->g:I

    .line 314
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iput-object v11, v8, Ldh1;->e:Ljava/lang/Object;

    .line 315
    iget-object v11, v3, Lx6;->h:Landroid/util/Range;

    if-eqz v11, :cond_6a

    .line 316
    iput-object v11, v8, Ldh1;->f:Ljava/lang/Object;

    .line 317
    iget-object v11, v3, Lx6;->d:Lay;

    if-eqz v11, :cond_69

    .line 318
    iput-object v11, v8, Ldh1;->d:Ljava/lang/Object;

    .line 319
    iput-object v7, v8, Ldh1;->g:Ljava/lang/Object;

    .line 320
    invoke-virtual {v8}, Ldh1;->a()Lh8;

    move-result-object v7

    .line 321
    invoke-interface {v1, v3, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_68
    move-object/from16 v11, v33

    goto :goto_3e

    .line 322
    :cond_69
    invoke-static {v4}, Lox0;->e(Ljava/lang/String;)V

    return-object p3

    .line 323
    :cond_6a
    invoke-static {v10}, Lox0;->e(Ljava/lang/String;)V

    return-object p3

    .line 324
    :cond_6b
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v11, v33

    invoke-interface {v11, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6d

    .line 325
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v11, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v3, Lbk1;

    .line 326
    invoke-virtual {v6, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lh8;

    .line 327
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 328
    iget-object v14, v13, Lh8;->f:Lio;

    .line 329
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 330
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 331
    invoke-static {v14, v7}, Lvc1;->a(Lio;Ljava/lang/Long;)Lzc;

    move-result-object v7

    if-eqz v7, :cond_6c

    .line 332
    invoke-virtual {v13}, Lh8;->b()Ldh1;

    move-result-object v8

    .line 333
    iput-object v7, v8, Ldh1;->g:Ljava/lang/Object;

    .line 334
    invoke-virtual {v8}, Ldh1;->a()Lh8;

    move-result-object v7

    .line 335
    invoke-interface {v6, v3, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6c
    :goto_3e
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v32, v9

    move-object/from16 v33, v11

    move-object/from16 v38, v12

    goto/16 :goto_3d

    .line 336
    :cond_6d
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "SurfaceConfig does not map to any use case"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    .line 337
    :cond_6e
    :goto_3f
    new-instance v0, Lxe1;

    .line 338
    iget v2, v2, Ltd1;->e:I

    .line 339
    invoke-direct {v0, v6, v1, v2}, Lxe1;-><init>(Ljava/util/LinkedHashMap;Ljava/util/LinkedHashMap;I)V

    return-object v0

    :cond_6f
    move-object/from16 v7, p2

    .line 340
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v10, v25

    invoke-direct {v1, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v13, v24

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " and Hardware level: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lxd1;->e:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 341
    const-string v0, ". May be the specified resolution is too large and not supported. Existing surfaces: "

    .line 342
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-object/from16 v0, v23

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v12, 0x2e

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 343
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 344
    :cond_70
    const-string v0, "Failed to find supported resolutions."

    invoke-static {v0}, Lb5;->v(Ljava/lang/String;)V

    return-object p3
.end method

.method public final p(IILandroid/util/Size;Ltc1;)Lde1;
    .locals 7

    .line 1
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object v0, Lde1;->e:Ltc1;

    .line 5
    .line 6
    invoke-virtual {p0, p2}, Lxd1;->m(I)Lm8;

    .line 7
    .line 8
    .line 9
    move-result-object v3

    .line 10
    sget-object v5, Lae1;->CAPTURE_SESSION_TABLES:Lae1;

    .line 11
    .line 12
    move v4, p1

    .line 13
    move v1, p2

    .line 14
    move-object v2, p3

    .line 15
    move-object v6, p4

    .line 16
    invoke-static/range {v1 .. v6}, Lo00;->q(ILandroid/util/Size;Lm8;ILae1;Ltc1;)Lde1;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0
.end method

.method public final q(Ljava/util/LinkedHashMap;ILandroid/util/Rational;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lxd1;->x:Lhc1;

    .line 2
    .line 3
    iget-object p0, p0, Lhc1;->c:Lyc0;

    .line 4
    .line 5
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 8
    .line 9
    const/4 v0, 0x1

    .line 10
    invoke-static {p0, p2, v0, p3}, Lxd1;->e(Landroid/hardware/camera2/params/StreamConfigurationMap;IZLandroid/util/Rational;)Landroid/util/Size;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    if-eqz p0, :cond_0

    .line 15
    .line 16
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 17
    .line 18
    .line 19
    move-result-object p2

    .line 20
    invoke-interface {p1, p2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    :cond_0
    return-void
.end method

.method public final r(Ljava/util/LinkedHashMap;Landroid/util/Size;I)V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lxd1;->q:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object p0, p0, Lxd1;->x:Lhc1;

    .line 7
    .line 8
    iget-object p0, p0, Lhc1;->c:Lyc0;

    .line 9
    .line 10
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 13
    .line 14
    const/4 v0, 0x0

    .line 15
    const/4 v1, 0x0

    .line 16
    invoke-static {p0, p3, v1, v0}, Lxd1;->e(Landroid/hardware/camera2/params/StreamConfigurationMap;IZLandroid/util/Rational;)Landroid/util/Size;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 21
    .line 22
    .line 23
    move-result-object p3

    .line 24
    if-nez p0, :cond_1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_1
    filled-new-array {p2, p0}, [Landroid/util/Size;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-static {p0}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    new-instance p2, Lym;

    .line 36
    .line 37
    invoke-direct {p2, v1}, Lym;-><init>(Z)V

    .line 38
    .line 39
    .line 40
    invoke-static {p0, p2}, Ljava/util/Collections;->min(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    move-object p2, p0

    .line 45
    check-cast p2, Landroid/util/Size;

    .line 46
    .line 47
    :goto_0
    invoke-interface {p1, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    return-void
.end method

.method public final s(Lvd1;)V
    .locals 12

    .line 1
    iget v0, p1, Lvd1;->a:I

    .line 2
    .line 3
    iget-boolean v1, p1, Lvd1;->g:Z

    .line 4
    .line 5
    const-string v2, "CONCURRENT_CAMERA"

    .line 6
    .line 7
    const-string v3, "ULTRA_HIGH_RESOLUTION_CAMERA"

    .line 8
    .line 9
    const-string v4, "DEFAULT"

    .line 10
    .line 11
    const/4 v5, 0x2

    .line 12
    const/4 v6, 0x1

    .line 13
    const-string v7, " camera mode."

    .line 14
    .line 15
    iget-object v8, p0, Lxd1;->d:Ljava/lang/String;

    .line 16
    .line 17
    const-string v9, "Camera device Id is "

    .line 18
    .line 19
    if-eqz v0, :cond_3

    .line 20
    .line 21
    iget-boolean v10, p1, Lvd1;->e:Z

    .line 22
    .line 23
    if-nez v10, :cond_0

    .line 24
    .line 25
    goto :goto_1

    .line 26
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    .line 27
    .line 28
    invoke-direct {p0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    const-string p1, ". Ultra HDR is not currently supported in "

    .line 35
    .line 36
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    if-eq v0, v6, :cond_2

    .line 40
    .line 41
    if-eq v0, v5, :cond_1

    .line 42
    .line 43
    move-object v2, v4

    .line 44
    goto :goto_0

    .line 45
    :cond_1
    move-object v2, v3

    .line 46
    :cond_2
    :goto_0
    invoke-static {p0, v2, v7}, Lgp;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-static {p0}, Lox0;->c(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :cond_3
    :goto_1
    if-eqz v0, :cond_7

    .line 55
    .line 56
    iget v10, p1, Lvd1;->b:I

    .line 57
    .line 58
    const/16 v11, 0xa

    .line 59
    .line 60
    if-eq v10, v11, :cond_4

    .line 61
    .line 62
    goto :goto_3

    .line 63
    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    .line 64
    .line 65
    invoke-direct {p0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    const-string p1, ". 10 bit dynamic range is not currently supported in "

    .line 72
    .line 73
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    if-eq v0, v6, :cond_6

    .line 77
    .line 78
    if-eq v0, v5, :cond_5

    .line 79
    .line 80
    move-object v2, v4

    .line 81
    goto :goto_2

    .line 82
    :cond_5
    move-object v2, v3

    .line 83
    :cond_6
    :goto_2
    invoke-static {p0, v2, v7}, Lgp;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    invoke-static {p0}, Lox0;->c(Ljava/lang/Object;)V

    .line 88
    .line 89
    .line 90
    return-void

    .line 91
    :cond_7
    :goto_3
    if-eqz v0, :cond_b

    .line 92
    .line 93
    if-nez v1, :cond_8

    .line 94
    .line 95
    goto :goto_5

    .line 96
    :cond_8
    new-instance p0, Ljava/lang/StringBuilder;

    .line 97
    .line 98
    invoke-direct {p0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    const-string p1, ". feature combination is not currently supported in "

    .line 105
    .line 106
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    if-eq v0, v6, :cond_a

    .line 110
    .line 111
    if-eq v0, v5, :cond_9

    .line 112
    .line 113
    move-object v2, v4

    .line 114
    goto :goto_4

    .line 115
    :cond_9
    move-object v2, v3

    .line 116
    :cond_a
    :goto_4
    invoke-static {p0, v2, v7}, Lgp;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    invoke-static {p0}, Lox0;->c(Ljava/lang/Object;)V

    .line 121
    .line 122
    .line 123
    return-void

    .line 124
    :cond_b
    :goto_5
    iget-boolean p1, p1, Lvd1;->f:Z

    .line 125
    .line 126
    if-eqz p1, :cond_d

    .line 127
    .line 128
    if-nez v1, :cond_c

    .line 129
    .line 130
    goto :goto_6

    .line 131
    :cond_c
    const-string p0, "High-speed session is not supported with feature combination"

    .line 132
    .line 133
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 134
    .line 135
    .line 136
    return-void

    .line 137
    :cond_d
    :goto_6
    if-eqz p1, :cond_f

    .line 138
    .line 139
    iget-object p0, p0, Lxd1;->C:Lke0;

    .line 140
    .line 141
    iget-object p0, p0, Lke0;->b:Lcf1;

    .line 142
    .line 143
    invoke-virtual {p0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 144
    .line 145
    .line 146
    move-result-object p0

    .line 147
    check-cast p0, Ljava/lang/Boolean;

    .line 148
    .line 149
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 150
    .line 151
    .line 152
    move-result p0

    .line 153
    if-eqz p0, :cond_e

    .line 154
    .line 155
    goto :goto_7

    .line 156
    :cond_e
    const-string p0, "High-speed session is not supported on this device."

    .line 157
    .line 158
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    :cond_f
    :goto_7
    return-void
.end method
