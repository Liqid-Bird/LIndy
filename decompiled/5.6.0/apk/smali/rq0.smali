.class public final synthetic Lrq0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:Lbr0;

.field public final synthetic W:Ljk;

.field public final synthetic X:Lfr0;

.field public final synthetic Y:Landroid/util/Size;

.field public final synthetic Z:Leh;

.field public final synthetic a0:Lfr0;

.field public final synthetic b0:Z

.field public final synthetic c0:Z

.field public final synthetic d0:Ljava/lang/Double;

.field public final synthetic e0:Ll90;

.field public final synthetic f0:Ll90;


# direct methods
.method public synthetic constructor <init>(Lbr0;Ljk;Lfr0;Landroid/util/Size;Leh;Lfr0;ZZLjava/lang/Double;Ldr0;Ldr0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lrq0;->V:Lbr0;

    .line 5
    .line 6
    iput-object p2, p0, Lrq0;->W:Ljk;

    .line 7
    .line 8
    iput-object p3, p0, Lrq0;->X:Lfr0;

    .line 9
    .line 10
    iput-object p4, p0, Lrq0;->Y:Landroid/util/Size;

    .line 11
    .line 12
    iput-object p5, p0, Lrq0;->Z:Leh;

    .line 13
    .line 14
    iput-object p6, p0, Lrq0;->a0:Lfr0;

    .line 15
    .line 16
    iput-boolean p7, p0, Lrq0;->b0:Z

    .line 17
    .line 18
    iput-boolean p8, p0, Lrq0;->c0:Z

    .line 19
    .line 20
    iput-object p9, p0, Lrq0;->d0:Ljava/lang/Double;

    .line 21
    .line 22
    iput-object p10, p0, Lrq0;->e0:Ll90;

    .line 23
    .line 24
    iput-object p11, p0, Lrq0;->f0:Ll90;

    .line 25
    .line 26
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 29

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lrq0;->V:Lbr0;

    .line 4
    .line 5
    iget-object v2, v0, Lrq0;->W:Ljk;

    .line 6
    .line 7
    iget-object v3, v0, Lrq0;->X:Lfr0;

    .line 8
    .line 9
    iget-object v4, v0, Lrq0;->Y:Landroid/util/Size;

    .line 10
    .line 11
    iget-object v5, v0, Lrq0;->Z:Leh;

    .line 12
    .line 13
    iget-object v6, v0, Lrq0;->a0:Lfr0;

    .line 14
    .line 15
    iget-boolean v7, v0, Lrq0;->b0:Z

    .line 16
    .line 17
    iget-boolean v8, v0, Lrq0;->c0:Z

    .line 18
    .line 19
    iget-object v9, v0, Lrq0;->d0:Ljava/lang/Double;

    .line 20
    .line 21
    iget-object v10, v0, Lrq0;->e0:Ll90;

    .line 22
    .line 23
    iget-object v0, v0, Lrq0;->f0:Ll90;

    .line 24
    .line 25
    const/4 v11, 0x1

    .line 26
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 27
    .line 28
    .line 29
    move-result-object v12

    .line 30
    const/4 v13, 0x0

    .line 31
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 32
    .line 33
    .line 34
    move-result-object v14

    .line 35
    :try_start_0
    invoke-virtual {v2}, Ljk;->get()Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v2

    .line 39
    check-cast v2, Lpx0;

    .line 40
    .line 41
    iput-object v2, v1, Lbr0;->h:Lpx0;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    .line 42
    .line 43
    if-eqz v2, :cond_0

    .line 44
    .line 45
    :try_start_1
    invoke-virtual {v2}, Lpx0;->b()Ljava/util/ArrayList;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 50
    .line 51
    .line 52
    move-result v2

    .line 53
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 54
    .line 55
    .line 56
    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 57
    goto :goto_0

    .line 58
    :catch_0
    const/16 v27, 0x0

    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_0
    const/4 v2, 0x0

    .line 62
    :goto_0
    move-object/from16 v27, v2

    .line 63
    .line 64
    :goto_1
    iget-object v2, v1, Lbr0;->h:Lpx0;

    .line 65
    .line 66
    if-nez v2, :cond_1

    .line 67
    .line 68
    new-instance v0, Lse;

    .line 69
    .line 70
    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v3, v0}, Lfr0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    goto/16 :goto_1a

    .line 77
    .line 78
    :cond_1
    iget-object v2, v2, Lpx0;->a:Lol0;

    .line 79
    .line 80
    invoke-virtual {v2}, Lol0;->g()V

    .line 81
    .line 82
    .line 83
    iget-object v2, v1, Lbr0;->k:Lio/flutter/view/TextureRegistry$SurfaceProducer;

    .line 84
    .line 85
    if-nez v2, :cond_2

    .line 86
    .line 87
    iget-object v2, v1, Lbr0;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 88
    .line 89
    sget-object v15, Lgg1;->manual:Lgg1;

    .line 90
    .line 91
    invoke-virtual {v2, v15}, Lio/flutter/embedding/engine/renderer/e;->c(Lgg1;)Lio/flutter/view/TextureRegistry$SurfaceProducer;

    .line 92
    .line 93
    .line 94
    move-result-object v2

    .line 95
    :cond_2
    iput-object v2, v1, Lbr0;->k:Lio/flutter/view/TextureRegistry$SurfaceProducer;

    .line 96
    .line 97
    new-instance v15, Lwj;

    .line 98
    .line 99
    move/from16 v16, v11

    .line 100
    .line 101
    const/4 v11, 0x6

    .line 102
    invoke-direct {v15, v11, v1, v2}, Lwj;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 103
    .line 104
    .line 105
    new-instance v2, Lxe0;

    .line 106
    .line 107
    const/4 v11, 0x2

    .line 108
    invoke-direct {v2, v11}, Lxe0;-><init>(I)V

    .line 109
    .line 110
    .line 111
    new-instance v11, Lkx0;

    .line 112
    .line 113
    iget-object v2, v2, Lxe0;->W:Lzr0;

    .line 114
    .line 115
    invoke-static {v2}, Lhu0;->a(Lio;)Lhu0;

    .line 116
    .line 117
    .line 118
    move-result-object v2

    .line 119
    invoke-direct {v11, v2}, Lkx0;-><init>(Lhu0;)V

    .line 120
    .line 121
    .line 122
    invoke-static {v11}, Ltf0;->z(Ltf0;)V

    .line 123
    .line 124
    .line 125
    new-instance v2, Ljx0;

    .line 126
    .line 127
    invoke-direct {v2, v11}, Laj1;-><init>(Lbk1;)V

    .line 128
    .line 129
    .line 130
    sget-object v11, Ljx0;->y:Ljava/util/concurrent/ScheduledExecutorService;

    .line 131
    .line 132
    iput-object v11, v2, Ljx0;->r:Ljava/util/concurrent/Executor;

    .line 133
    .line 134
    invoke-virtual {v2, v15}, Ljx0;->G(Lix0;)V

    .line 135
    .line 136
    .line 137
    iput-object v2, v1, Lbr0;->j:Ljx0;

    .line 138
    .line 139
    new-instance v2, Lxe0;

    .line 140
    .line 141
    invoke-direct {v2, v13}, Lxe0;-><init>(I)V

    .line 142
    .line 143
    .line 144
    iget-object v11, v2, Lxe0;->W:Lzr0;

    .line 145
    .line 146
    sget-object v15, Lef0;->W:Lf7;

    .line 147
    .line 148
    invoke-virtual {v11, v15, v14}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 149
    .line 150
    .line 151
    iget-object v11, v2, Lxe0;->W:Lzr0;

    .line 152
    .line 153
    sget-object v15, Lef0;->Z:Lf7;

    .line 154
    .line 155
    invoke-virtual {v11, v15, v12}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 156
    .line 157
    .line 158
    if-nez v4, :cond_3

    .line 159
    .line 160
    new-instance v4, Landroid/util/Size;

    .line 161
    .line 162
    const/16 v11, 0x780

    .line 163
    .line 164
    const/16 v15, 0x438

    .line 165
    .line 166
    invoke-direct {v4, v11, v15}, Landroid/util/Size;-><init>(II)V

    .line 167
    .line 168
    .line 169
    :cond_3
    sget-object v11, Lbj2;->Y:Lbj2;

    .line 170
    .line 171
    new-instance v15, Ls11;

    .line 172
    .line 173
    invoke-direct {v15, v4}, Ls11;-><init>(Landroid/util/Size;)V

    .line 174
    .line 175
    .line 176
    new-instance v4, Lr11;

    .line 177
    .line 178
    invoke-direct {v4, v11, v15}, Lr11;-><init>(Lbj2;Ls11;)V

    .line 179
    .line 180
    .line 181
    iget-object v11, v2, Lxe0;->W:Lzr0;

    .line 182
    .line 183
    sget-object v15, Ltf0;->w:Lf7;

    .line 184
    .line 185
    invoke-virtual {v11, v15, v4}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 186
    .line 187
    .line 188
    new-instance v4, Lef0;

    .line 189
    .line 190
    iget-object v11, v2, Lxe0;->W:Lzr0;

    .line 191
    .line 192
    invoke-static {v11}, Lhu0;->a(Lio;)Lhu0;

    .line 193
    .line 194
    .line 195
    move-result-object v11

    .line 196
    invoke-direct {v4, v11}, Lef0;-><init>(Lhu0;)V

    .line 197
    .line 198
    .line 199
    invoke-static {v4}, Ltf0;->z(Ltf0;)V

    .line 200
    .line 201
    .line 202
    new-instance v11, Laf0;

    .line 203
    .line 204
    invoke-direct {v11, v4}, Laf0;-><init>(Lef0;)V

    .line 205
    .line 206
    .line 207
    iget-object v4, v1, Lbr0;->e:Liw;

    .line 208
    .line 209
    new-instance v11, Lsq0;

    .line 210
    .line 211
    invoke-direct {v11, v1, v13}, Lsq0;-><init>(Lbr0;I)V

    .line 212
    .line 213
    .line 214
    iput-object v11, v4, Liw;->d:Lsq0;

    .line 215
    .line 216
    new-instance v4, Lef0;

    .line 217
    .line 218
    iget-object v2, v2, Lxe0;->W:Lzr0;

    .line 219
    .line 220
    invoke-static {v2}, Lhu0;->a(Lio;)Lhu0;

    .line 221
    .line 222
    .line 223
    move-result-object v2

    .line 224
    invoke-direct {v4, v2}, Lef0;-><init>(Lhu0;)V

    .line 225
    .line 226
    .line 227
    invoke-static {v4}, Ltf0;->z(Ltf0;)V

    .line 228
    .line 229
    .line 230
    new-instance v2, Laf0;

    .line 231
    .line 232
    invoke-direct {v2, v4}, Laf0;-><init>(Lef0;)V

    .line 233
    .line 234
    .line 235
    iget-object v4, v1, Lbr0;->p:Ljava/util/concurrent/ExecutorService;

    .line 236
    .line 237
    iget-object v11, v1, Lbr0;->y:Lep;

    .line 238
    .line 239
    iget-object v15, v2, Laf0;->q:Ljava/lang/Object;

    .line 240
    .line 241
    monitor-enter v15

    .line 242
    move/from16 v18, v13

    .line 243
    .line 244
    :try_start_2
    iget-object v13, v2, Laf0;->r:Lcf0;

    .line 245
    .line 246
    if-eqz v13, :cond_4

    .line 247
    .line 248
    move/from16 v19, v7

    .line 249
    .line 250
    new-instance v7, Lep;

    .line 251
    .line 252
    move-object/from16 v20, v9

    .line 253
    .line 254
    const/16 v9, 0x11

    .line 255
    .line 256
    invoke-direct {v7, v9, v11}, Lep;-><init>(ILjava/lang/Object;)V

    .line 257
    .line 258
    .line 259
    iget-object v9, v13, Lcf0;->o0:Ljava/lang/Object;

    .line 260
    .line 261
    monitor-enter v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 262
    :try_start_3
    iput-object v7, v13, Lcf0;->V:Lep;

    .line 263
    .line 264
    iput-object v4, v13, Lcf0;->b0:Ljava/util/concurrent/Executor;

    .line 265
    .line 266
    monitor-exit v9

    .line 267
    goto :goto_2

    .line 268
    :catchall_0
    move-exception v0

    .line 269
    monitor-exit v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 270
    :try_start_4
    throw v0

    .line 271
    :catchall_1
    move-exception v0

    .line 272
    goto/16 :goto_19

    .line 273
    .line 274
    :cond_4
    move/from16 v19, v7

    .line 275
    .line 276
    move-object/from16 v20, v9

    .line 277
    .line 278
    :goto_2
    iget-object v7, v2, Laf0;->t:Lep;

    .line 279
    .line 280
    if-nez v7, :cond_5

    .line 281
    .line 282
    invoke-virtual {v2}, Laj1;->p()V

    .line 283
    .line 284
    .line 285
    :cond_5
    iput-object v4, v2, Laf0;->s:Ljava/util/concurrent/Executor;

    .line 286
    .line 287
    iput-object v11, v2, Laf0;->t:Lep;

    .line 288
    .line 289
    monitor-exit v15
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 290
    iput-object v2, v1, Lbr0;->o:Laf0;

    .line 291
    .line 292
    :try_start_5
    iget-object v4, v1, Lbr0;->h:Lpx0;

    .line 293
    .line 294
    if-eqz v4, :cond_6

    .line 295
    .line 296
    iget-object v7, v1, Lbr0;->a:Lm40;

    .line 297
    .line 298
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 299
    .line 300
    .line 301
    const/4 v9, 0x2

    .line 302
    new-array v11, v9, [Laj1;

    .line 303
    .line 304
    iget-object v9, v1, Lbr0;->j:Ljx0;

    .line 305
    .line 306
    aput-object v9, v11, v18

    .line 307
    .line 308
    aput-object v2, v11, v16

    .line 309
    .line 310
    invoke-virtual {v4, v7, v5, v11}, Lpx0;->a(Lm40;Leh;[Laj1;)Lml0;

    .line 311
    .line 312
    .line 313
    move-result-object v4

    .line 314
    goto :goto_3

    .line 315
    :cond_6
    const/4 v4, 0x0

    .line 316
    :goto_3
    iput-object v4, v1, Lbr0;->i:Lml0;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    .line 317
    .line 318
    if-eqz v4, :cond_12

    .line 319
    .line 320
    const/4 v5, 0x5

    .line 321
    if-eqz v19, :cond_c

    .line 322
    .line 323
    if-nez v8, :cond_c

    .line 324
    .line 325
    invoke-virtual {v4}, Lml0;->a()Ltf;

    .line 326
    .line 327
    .line 328
    move-result-object v7

    .line 329
    check-cast v7, Lw1;

    .line 330
    .line 331
    iget-object v7, v7, Lw1;->W:Ltf;

    .line 332
    .line 333
    invoke-interface {v7}, Ltf;->j()Z

    .line 334
    .line 335
    .line 336
    move-result v7

    .line 337
    if-eqz v7, :cond_c

    .line 338
    .line 339
    iget-object v7, v1, Lbr0;->a:Lm40;

    .line 340
    .line 341
    const-string v9, "sensor"

    .line 342
    .line 343
    invoke-virtual {v7, v9}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 344
    .line 345
    .line 346
    move-result-object v9

    .line 347
    instance-of v11, v9, Landroid/hardware/SensorManager;

    .line 348
    .line 349
    if-eqz v11, :cond_7

    .line 350
    .line 351
    check-cast v9, Landroid/hardware/SensorManager;

    .line 352
    .line 353
    goto :goto_4

    .line 354
    :cond_7
    const/4 v9, 0x0

    .line 355
    :goto_4
    new-instance v11, Lv6;

    .line 356
    .line 357
    new-instance v13, Luq0;

    .line 358
    .line 359
    move/from16 v15, v18

    .line 360
    .line 361
    invoke-direct {v13, v15, v1}, Luq0;-><init>(ILjava/lang/Object;)V

    .line 362
    .line 363
    .line 364
    invoke-direct {v11, v9, v13}, Lv6;-><init>(Landroid/hardware/SensorManager;Luq0;)V

    .line 365
    .line 366
    .line 367
    iget-boolean v13, v11, Lv6;->c:Z

    .line 368
    .line 369
    if-eqz v13, :cond_8

    .line 370
    .line 371
    move/from16 v9, v16

    .line 372
    .line 373
    goto :goto_6

    .line 374
    :cond_8
    if-eqz v9, :cond_a

    .line 375
    .line 376
    invoke-virtual {v9, v5}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    .line 377
    .line 378
    .line 379
    move-result-object v13

    .line 380
    if-nez v13, :cond_9

    .line 381
    .line 382
    goto :goto_5

    .line 383
    :cond_9
    const/4 v15, 0x3

    .line 384
    invoke-virtual {v9, v11, v13, v15}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 385
    .line 386
    .line 387
    move-result v9

    .line 388
    iput-boolean v9, v11, Lv6;->c:Z

    .line 389
    .line 390
    goto :goto_6

    .line 391
    :cond_a
    :goto_5
    const/4 v9, 0x0

    .line 392
    :goto_6
    if-nez v9, :cond_b

    .line 393
    .line 394
    goto :goto_7

    .line 395
    :cond_b
    iput-object v11, v1, Lbr0;->q:Lv6;

    .line 396
    .line 397
    invoke-virtual {v4}, Lml0;->a()Ltf;

    .line 398
    .line 399
    .line 400
    move-result-object v9

    .line 401
    check-cast v9, Lp70;

    .line 402
    .line 403
    iget-object v9, v9, Lp70;->V:Ltf;

    .line 404
    .line 405
    invoke-interface {v9}, Ltf;->G()Lyr0;

    .line 406
    .line 407
    .line 408
    move-result-object v9

    .line 409
    new-instance v11, Lsq0;

    .line 410
    .line 411
    move/from16 v13, v16

    .line 412
    .line 413
    invoke-direct {v11, v1, v13}, Lsq0;-><init>(Lbr0;I)V

    .line 414
    .line 415
    .line 416
    new-instance v13, Lar0;

    .line 417
    .line 418
    invoke-direct {v13, v11}, Lar0;-><init>(Ll90;)V

    .line 419
    .line 420
    .line 421
    invoke-virtual {v9, v7, v13}, Lyr0;->e(Lyl0;Lmt0;)V

    .line 422
    .line 423
    .line 424
    :cond_c
    :goto_7
    invoke-virtual {v4}, Lml0;->a()Ltf;

    .line 425
    .line 426
    .line 427
    move-result-object v7

    .line 428
    check-cast v7, Lw1;

    .line 429
    .line 430
    iget-object v7, v7, Lw1;->W:Ltf;

    .line 431
    .line 432
    invoke-interface {v7}, Ltf;->g()Lyr0;

    .line 433
    .line 434
    .line 435
    move-result-object v7

    .line 436
    iget-object v9, v1, Lbr0;->a:Lm40;

    .line 437
    .line 438
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 439
    .line 440
    .line 441
    new-instance v11, Lfp;

    .line 442
    .line 443
    invoke-direct {v11, v5, v10, v1}, Lfp;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 444
    .line 445
    .line 446
    new-instance v5, Lar0;

    .line 447
    .line 448
    invoke-direct {v5, v11}, Lar0;-><init>(Ll90;)V

    .line 449
    .line 450
    .line 451
    invoke-virtual {v7, v9, v5}, Lyr0;->e(Lyl0;Lmt0;)V

    .line 452
    .line 453
    .line 454
    invoke-virtual {v4}, Lml0;->a()Ltf;

    .line 455
    .line 456
    .line 457
    move-result-object v5

    .line 458
    check-cast v5, Lw1;

    .line 459
    .line 460
    iget-object v5, v5, Lw1;->W:Ltf;

    .line 461
    .line 462
    invoke-interface {v5}, Ltf;->B()Lyr0;

    .line 463
    .line 464
    .line 465
    move-result-object v5

    .line 466
    iget-object v7, v1, Lbr0;->a:Lm40;

    .line 467
    .line 468
    new-instance v9, Ltq0;

    .line 469
    .line 470
    const/4 v15, 0x0

    .line 471
    invoke-direct {v9, v15, v0}, Ltq0;-><init>(ILl90;)V

    .line 472
    .line 473
    .line 474
    new-instance v0, Lar0;

    .line 475
    .line 476
    invoke-direct {v0, v9}, Lar0;-><init>(Ll90;)V

    .line 477
    .line 478
    .line 479
    invoke-virtual {v5, v7, v0}, Lyr0;->e(Lyl0;Lmt0;)V

    .line 480
    .line 481
    .line 482
    invoke-virtual {v4}, Lml0;->a()Ltf;

    .line 483
    .line 484
    .line 485
    move-result-object v0

    .line 486
    check-cast v0, Lw1;

    .line 487
    .line 488
    iget-object v0, v0, Lw1;->W:Ltf;

    .line 489
    .line 490
    invoke-interface {v0}, Ltf;->j()Z

    .line 491
    .line 492
    .line 493
    move-result v0

    .line 494
    if-eqz v0, :cond_d

    .line 495
    .line 496
    invoke-virtual {v4}, Lml0;->p()Lje;

    .line 497
    .line 498
    .line 499
    move-result-object v0

    .line 500
    check-cast v0, Lv1;

    .line 501
    .line 502
    invoke-virtual {v0, v8}, Lv1;->k(Z)Lkn0;

    .line 503
    .line 504
    .line 505
    :cond_d
    if-eqz v20, :cond_12

    .line 506
    .line 507
    :try_start_6
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Double;->doubleValue()D

    .line 508
    .line 509
    .line 510
    move-result-wide v7

    .line 511
    const-wide/16 v9, 0x0

    .line 512
    .line 513
    cmpg-double v0, v9, v7

    .line 514
    .line 515
    if-gtz v0, :cond_e

    .line 516
    .line 517
    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    .line 518
    .line 519
    cmpg-double v0, v7, v9

    .line 520
    .line 521
    if-gtz v0, :cond_e

    .line 522
    .line 523
    invoke-virtual {v4}, Lml0;->p()Lje;

    .line 524
    .line 525
    .line 526
    move-result-object v0

    .line 527
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Double;->doubleValue()D

    .line 528
    .line 529
    .line 530
    move-result-wide v4

    .line 531
    double-to-float v4, v4

    .line 532
    check-cast v0, Lv1;

    .line 533
    .line 534
    invoke-virtual {v0, v4}, Lv1;->d(F)Lkn0;

    .line 535
    .line 536
    .line 537
    goto :goto_9

    .line 538
    :cond_e
    invoke-virtual {v4}, Lml0;->p()Lje;

    .line 539
    .line 540
    .line 541
    move-result-object v0

    .line 542
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Double;->doubleValue()D

    .line 543
    .line 544
    .line 545
    move-result-wide v4

    .line 546
    double-to-float v4, v4

    .line 547
    check-cast v0, Lv1;

    .line 548
    .line 549
    invoke-virtual {v0, v4}, Lv1;->g(F)Lkn0;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    .line 550
    .line 551
    .line 552
    goto :goto_9

    .line 553
    :catch_1
    iget-object v0, v1, Lbr0;->q:Lv6;

    .line 554
    .line 555
    if-eqz v0, :cond_11

    .line 556
    .line 557
    iget-boolean v2, v0, Lv6;->c:Z

    .line 558
    .line 559
    if-nez v2, :cond_f

    .line 560
    .line 561
    goto :goto_8

    .line 562
    :cond_f
    iget-object v2, v0, Lv6;->a:Landroid/hardware/SensorManager;

    .line 563
    .line 564
    if-eqz v2, :cond_10

    .line 565
    .line 566
    invoke-virtual {v2, v0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 567
    .line 568
    .line 569
    :cond_10
    const/4 v15, 0x0

    .line 570
    iput-boolean v15, v0, Lv6;->c:Z

    .line 571
    .line 572
    :cond_11
    :goto_8
    const/4 v0, 0x0

    .line 573
    iput-object v0, v1, Lbr0;->q:Lv6;

    .line 574
    .line 575
    new-instance v0, Lno1;

    .line 576
    .line 577
    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    .line 578
    .line 579
    .line 580
    invoke-virtual {v3, v0}, Lfr0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 581
    .line 582
    .line 583
    goto/16 :goto_1a

    .line 584
    .line 585
    :cond_12
    :goto_9
    const/4 v0, 0x0

    .line 586
    invoke-virtual {v2}, Laj1;->d()Lvf;

    .line 587
    .line 588
    .line 589
    move-result-object v3

    .line 590
    invoke-virtual {v2}, Laj1;->c()Landroid/util/Size;

    .line 591
    .line 592
    .line 593
    move-result-object v4

    .line 594
    if-eqz v3, :cond_13

    .line 595
    .line 596
    if-nez v4, :cond_14

    .line 597
    .line 598
    :cond_13
    const/4 v15, 0x0

    .line 599
    goto :goto_b

    .line 600
    :cond_14
    iget-object v5, v2, Laj1;->k:Landroid/graphics/Rect;

    .line 601
    .line 602
    if-nez v5, :cond_15

    .line 603
    .line 604
    new-instance v5, Landroid/graphics/Rect;

    .line 605
    .line 606
    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    .line 607
    .line 608
    .line 609
    move-result v7

    .line 610
    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    .line 611
    .line 612
    .line 613
    move-result v8

    .line 614
    const/4 v15, 0x0

    .line 615
    invoke-direct {v5, v15, v15, v7, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 616
    .line 617
    .line 618
    goto :goto_a

    .line 619
    :cond_15
    const/4 v15, 0x0

    .line 620
    :goto_a
    invoke-virtual {v2, v3, v15}, Laj1;->i(Lvf;Z)I

    .line 621
    .line 622
    .line 623
    move-result v2

    .line 624
    new-instance v3, Lv21;

    .line 625
    .line 626
    invoke-direct {v3, v4, v5, v2}, Lv21;-><init>(Landroid/util/Size;Landroid/graphics/Rect;I)V

    .line 627
    .line 628
    .line 629
    goto :goto_c

    .line 630
    :goto_b
    move-object v3, v0

    .line 631
    :goto_c
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 632
    .line 633
    .line 634
    iget-object v2, v3, Lv21;->W:Ljava/lang/Object;

    .line 635
    .line 636
    check-cast v2, Lb8;

    .line 637
    .line 638
    iget-object v2, v2, Lb8;->a:Landroid/util/Size;

    .line 639
    .line 640
    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    .line 641
    .line 642
    .line 643
    move-result v3

    .line 644
    int-to-double v3, v3

    .line 645
    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    .line 646
    .line 647
    .line 648
    move-result v2

    .line 649
    int-to-double v7, v2

    .line 650
    iget-object v2, v1, Lbr0;->i:Lml0;

    .line 651
    .line 652
    if-eqz v2, :cond_16

    .line 653
    .line 654
    invoke-virtual {v2}, Lml0;->a()Ltf;

    .line 655
    .line 656
    .line 657
    move-result-object v2

    .line 658
    if-eqz v2, :cond_16

    .line 659
    .line 660
    check-cast v2, Lp70;

    .line 661
    .line 662
    iget-object v2, v2, Lp70;->V:Ltf;

    .line 663
    .line 664
    invoke-interface {v2}, Ltf;->a()I

    .line 665
    .line 666
    .line 667
    move-result v2

    .line 668
    goto :goto_d

    .line 669
    :cond_16
    move v2, v15

    .line 670
    :goto_d
    rem-int/lit16 v5, v2, 0xb4

    .line 671
    .line 672
    if-nez v5, :cond_17

    .line 673
    .line 674
    const/4 v13, 0x1

    .line 675
    goto :goto_e

    .line 676
    :cond_17
    move v13, v15

    .line 677
    :goto_e
    iget-object v5, v1, Lbr0;->i:Lml0;

    .line 678
    .line 679
    if-eqz v5, :cond_18

    .line 680
    .line 681
    invoke-virtual {v5}, Lml0;->a()Ltf;

    .line 682
    .line 683
    .line 684
    move-result-object v5

    .line 685
    if-eqz v5, :cond_18

    .line 686
    .line 687
    check-cast v5, Lp70;

    .line 688
    .line 689
    iget-object v5, v5, Lp70;->V:Ltf;

    .line 690
    .line 691
    invoke-interface {v5}, Ltf;->b()I

    .line 692
    .line 693
    .line 694
    move-result v5

    .line 695
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 696
    .line 697
    .line 698
    move-result-object v5

    .line 699
    goto :goto_f

    .line 700
    :cond_18
    move-object v5, v0

    .line 701
    :goto_f
    if-nez v5, :cond_19

    .line 702
    .line 703
    goto :goto_11

    .line 704
    :cond_19
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 705
    .line 706
    .line 707
    move-result v9

    .line 708
    const/4 v10, 0x1

    .line 709
    if-ne v9, v10, :cond_1a

    .line 710
    .line 711
    move-object/from16 v28, v12

    .line 712
    .line 713
    :goto_10
    const/4 v9, 0x2

    .line 714
    goto :goto_14

    .line 715
    :cond_1a
    :goto_11
    if-nez v5, :cond_1b

    .line 716
    .line 717
    goto :goto_12

    .line 718
    :cond_1b
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 719
    .line 720
    .line 721
    move-result v9

    .line 722
    if-nez v9, :cond_1c

    .line 723
    .line 724
    move-object/from16 v28, v14

    .line 725
    .line 726
    goto :goto_10

    .line 727
    :cond_1c
    :goto_12
    if-nez v5, :cond_1d

    .line 728
    .line 729
    const/4 v9, 0x2

    .line 730
    goto :goto_13

    .line 731
    :cond_1d
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 732
    .line 733
    .line 734
    move-result v5

    .line 735
    const/4 v9, 0x2

    .line 736
    if-ne v5, v9, :cond_1e

    .line 737
    .line 738
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 739
    .line 740
    .line 741
    move-result-object v12

    .line 742
    move-object/from16 v28, v12

    .line 743
    .line 744
    goto :goto_14

    .line 745
    :cond_1e
    :goto_13
    move-object/from16 v28, v0

    .line 746
    .line 747
    :goto_14
    iget-object v0, v1, Lbr0;->i:Lml0;

    .line 748
    .line 749
    const/4 v5, -0x1

    .line 750
    if-eqz v0, :cond_22

    .line 751
    .line 752
    invoke-virtual {v0}, Lml0;->a()Ltf;

    .line 753
    .line 754
    .line 755
    move-result-object v0

    .line 756
    if-eqz v0, :cond_22

    .line 757
    .line 758
    check-cast v0, Lw1;

    .line 759
    .line 760
    iget-object v10, v0, Lw1;->W:Ltf;

    .line 761
    .line 762
    invoke-interface {v10}, Ltf;->j()Z

    .line 763
    .line 764
    .line 765
    move-result v10

    .line 766
    if-nez v10, :cond_20

    .line 767
    .line 768
    :cond_1f
    move v11, v5

    .line 769
    goto :goto_15

    .line 770
    :cond_20
    iget-object v10, v1, Lbr0;->q:Lv6;

    .line 771
    .line 772
    if-eqz v10, :cond_21

    .line 773
    .line 774
    move v11, v9

    .line 775
    goto :goto_15

    .line 776
    :cond_21
    iget-object v0, v0, Lw1;->W:Ltf;

    .line 777
    .line 778
    invoke-interface {v0}, Ltf;->g()Lyr0;

    .line 779
    .line 780
    .line 781
    move-result-object v0

    .line 782
    invoke-virtual {v0}, Lyr0;->d()Ljava/lang/Object;

    .line 783
    .line 784
    .line 785
    move-result-object v0

    .line 786
    check-cast v0, Ljava/lang/Integer;

    .line 787
    .line 788
    if-eqz v0, :cond_1f

    .line 789
    .line 790
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 791
    .line 792
    .line 793
    move-result v11

    .line 794
    :goto_15
    move/from16 v24, v11

    .line 795
    .line 796
    goto :goto_16

    .line 797
    :cond_22
    move/from16 v24, v5

    .line 798
    .line 799
    :goto_16
    iget-object v0, v1, Lbr0;->e:Liw;

    .line 800
    .line 801
    invoke-virtual {v0}, Liw;->d()Lpv0;

    .line 802
    .line 803
    .line 804
    move-result-object v9

    .line 805
    iput-object v9, v0, Liw;->c:Lpv0;

    .line 806
    .line 807
    iput v5, v0, Liw;->g:I

    .line 808
    .line 809
    iget-object v5, v0, Liw;->a:Lm40;

    .line 810
    .line 811
    const-string v9, "display"

    .line 812
    .line 813
    invoke-virtual {v5, v9}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 814
    .line 815
    .line 816
    move-result-object v9

    .line 817
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 818
    .line 819
    .line 820
    check-cast v9, Landroid/hardware/display/DisplayManager;

    .line 821
    .line 822
    iget-object v10, v0, Liw;->h:Lhw;

    .line 823
    .line 824
    iget-object v11, v0, Liw;->e:Landroid/os/Handler;

    .line 825
    .line 826
    invoke-virtual {v9, v10, v11}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    .line 827
    .line 828
    .line 829
    iget-object v9, v0, Liw;->i:Lgw;

    .line 830
    .line 831
    if-nez v9, :cond_23

    .line 832
    .line 833
    new-instance v9, Lgw;

    .line 834
    .line 835
    invoke-direct {v9, v0, v5}, Lgw;-><init>(Liw;Lm40;)V

    .line 836
    .line 837
    .line 838
    iput-object v9, v0, Liw;->i:Lgw;

    .line 839
    .line 840
    :cond_23
    invoke-virtual {v9}, Landroid/view/OrientationEventListener;->canDetectOrientation()Z

    .line 841
    .line 842
    .line 843
    move-result v5

    .line 844
    if-eqz v5, :cond_24

    .line 845
    .line 846
    invoke-virtual {v9}, Landroid/view/OrientationEventListener;->enable()V

    .line 847
    .line 848
    .line 849
    :cond_24
    iget-object v5, v0, Liw;->c:Lpv0;

    .line 850
    .line 851
    if-eqz v5, :cond_25

    .line 852
    .line 853
    new-instance v9, Lfw;

    .line 854
    .line 855
    const/4 v10, 0x1

    .line 856
    invoke-direct {v9, v0, v5, v10}, Lfw;-><init>(Liw;Lpv0;I)V

    .line 857
    .line 858
    .line 859
    invoke-virtual {v11, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 860
    .line 861
    .line 862
    :cond_25
    new-instance v16, Ljr0;

    .line 863
    .line 864
    if-eqz v13, :cond_26

    .line 865
    .line 866
    move-wide/from16 v17, v3

    .line 867
    .line 868
    goto :goto_17

    .line 869
    :cond_26
    move-wide/from16 v17, v7

    .line 870
    .line 871
    :goto_17
    if-eqz v13, :cond_27

    .line 872
    .line 873
    move-wide/from16 v19, v7

    .line 874
    .line 875
    goto :goto_18

    .line 876
    :cond_27
    move-wide/from16 v19, v3

    .line 877
    .line 878
    :goto_18
    iget-object v0, v1, Lbr0;->e:Liw;

    .line 879
    .line 880
    iget-object v3, v0, Liw;->c:Lpv0;

    .line 881
    .line 882
    if-nez v3, :cond_28

    .line 883
    .line 884
    invoke-virtual {v0}, Liw;->d()Lpv0;

    .line 885
    .line 886
    .line 887
    move-result-object v3

    .line 888
    :cond_28
    invoke-static {v3}, Lsa2;->a(Lpv0;)Ljava/lang/String;

    .line 889
    .line 890
    .line 891
    move-result-object v21

    .line 892
    iget-object v0, v1, Lbr0;->k:Lio/flutter/view/TextureRegistry$SurfaceProducer;

    .line 893
    .line 894
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 895
    .line 896
    .line 897
    invoke-interface {v0}, Lio/flutter/view/TextureRegistry$SurfaceProducer;->handlesCropAndRotation()Z

    .line 898
    .line 899
    .line 900
    move-result v23

    .line 901
    iget-object v0, v1, Lbr0;->k:Lio/flutter/view/TextureRegistry$SurfaceProducer;

    .line 902
    .line 903
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 904
    .line 905
    .line 906
    invoke-interface {v0}, Lio/flutter/view/TextureRegistry$SurfaceProducer;->id()J

    .line 907
    .line 908
    .line 909
    move-result-wide v25

    .line 910
    move/from16 v22, v2

    .line 911
    .line 912
    invoke-direct/range {v16 .. v28}, Ljr0;-><init>(DDLjava/lang/String;IZIJLjava/lang/Integer;Ljava/lang/Integer;)V

    .line 913
    .line 914
    .line 915
    move-object/from16 v0, v16

    .line 916
    .line 917
    invoke-virtual {v6, v0}, Lfr0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 918
    .line 919
    .line 920
    goto :goto_1a

    .line 921
    :catch_2
    new-instance v0, Lus0;

    .line 922
    .line 923
    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    .line 924
    .line 925
    .line 926
    invoke-virtual {v3, v0}, Lfr0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 927
    .line 928
    .line 929
    goto :goto_1a

    .line 930
    :goto_19
    :try_start_7
    monitor-exit v15
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 931
    throw v0

    .line 932
    :catch_3
    new-instance v0, Lus0;

    .line 933
    .line 934
    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    .line 935
    .line 936
    .line 937
    invoke-virtual {v3, v0}, Lfr0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 938
    .line 939
    .line 940
    :goto_1a
    return-void
.end method
