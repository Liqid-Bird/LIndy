.class public final Laf0;
.super Laj1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final z:Lye0;


# instance fields
.field public final q:Ljava/lang/Object;

.field public r:Lcf0;

.field public s:Ljava/util/concurrent/Executor;

.field public t:Lep;

.field public u:Landroid/graphics/Rect;

.field public v:Landroid/graphics/Matrix;

.field public w:Lv51;

.field public x:Lxg0;

.field public y:Lw51;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lye0;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Laf0;->z:Lye0;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>(Lef0;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Laj1;-><init>(Lbk1;)V

    .line 2
    .line 3
    .line 4
    new-instance p1, Ljava/lang/Object;

    .line 5
    .line 6
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object p1, p0, Laf0;->q:Ljava/lang/Object;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final A(Landroid/graphics/Matrix;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Laj1;->A(Landroid/graphics/Matrix;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Laf0;->q:Ljava/lang/Object;

    .line 5
    .line 6
    monitor-enter v0

    .line 7
    :try_start_0
    iget-object v1, p0, Laf0;->r:Lcf0;

    .line 8
    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    invoke-virtual {v1, p1}, Lcf0;->i(Landroid/graphics/Matrix;)V

    .line 12
    .line 13
    .line 14
    goto :goto_0

    .line 15
    :catchall_0
    move-exception p0

    .line 16
    goto :goto_1

    .line 17
    :cond_0
    :goto_0
    iput-object p1, p0, Laf0;->v:Landroid/graphics/Matrix;

    .line 18
    .line 19
    monitor-exit v0

    .line 20
    return-void

    .line 21
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    throw p0
.end method

.method public final B(Landroid/graphics/Rect;)V
    .locals 2

    .line 1
    iput-object p1, p0, Laj1;->k:Landroid/graphics/Rect;

    .line 2
    .line 3
    iget-object v0, p0, Laf0;->q:Ljava/lang/Object;

    .line 4
    .line 5
    monitor-enter v0

    .line 6
    :try_start_0
    iget-object v1, p0, Laf0;->r:Lcf0;

    .line 7
    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    invoke-virtual {v1, p1}, Lcf0;->j(Landroid/graphics/Rect;)V

    .line 11
    .line 12
    .line 13
    goto :goto_0

    .line 14
    :catchall_0
    move-exception p0

    .line 15
    goto :goto_1

    .line 16
    :cond_0
    :goto_0
    iput-object p1, p0, Laf0;->u:Landroid/graphics/Rect;

    .line 17
    .line 18
    monitor-exit v0

    .line 19
    return-void

    .line 20
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 21
    throw p0
.end method

.method public final F(Lef0;Lh8;)Lv51;
    .locals 16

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
    invoke-static {}, Lnh2;->a()V

    .line 8
    .line 9
    .line 10
    iget-object v3, v2, Lh8;->a:Landroid/util/Size;

    .line 11
    .line 12
    invoke-static {}, Lp00;->a()Ljava/util/concurrent/Executor;

    .line 13
    .line 14
    .line 15
    move-result-object v4

    .line 16
    sget-object v5, Ljg1;->C:Lf7;

    .line 17
    .line 18
    invoke-interface {v1, v5, v4}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v4

    .line 22
    check-cast v4, Ljava/util/concurrent/Executor;

    .line 23
    .line 24
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    iget-object v5, v0, Laj1;->h:Lbk1;

    .line 28
    .line 29
    check-cast v5, Lef0;

    .line 30
    .line 31
    sget-object v6, Lef0;->W:Lf7;

    .line 32
    .line 33
    const/4 v7, 0x0

    .line 34
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 35
    .line 36
    .line 37
    move-result-object v8

    .line 38
    invoke-interface {v5, v6, v8}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v5

    .line 42
    check-cast v5, Ljava/lang/Integer;

    .line 43
    .line 44
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 45
    .line 46
    .line 47
    move-result v5

    .line 48
    const/4 v6, 0x1

    .line 49
    if-ne v5, v6, :cond_0

    .line 50
    .line 51
    iget-object v5, v0, Laj1;->h:Lbk1;

    .line 52
    .line 53
    check-cast v5, Lef0;

    .line 54
    .line 55
    sget-object v8, Lef0;->X:Lf7;

    .line 56
    .line 57
    const/4 v9, 0x6

    .line 58
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 59
    .line 60
    .line 61
    move-result-object v9

    .line 62
    invoke-interface {v5, v8, v9}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v5

    .line 66
    check-cast v5, Ljava/lang/Integer;

    .line 67
    .line 68
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 69
    .line 70
    .line 71
    move-result v5

    .line 72
    goto :goto_0

    .line 73
    :cond_0
    const/4 v5, 0x4

    .line 74
    :goto_0
    sget-object v8, Lef0;->Y:Lf7;

    .line 75
    .line 76
    const/4 v9, 0x0

    .line 77
    invoke-interface {v1, v8, v9}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v8

    .line 81
    if-nez v8, :cond_10

    .line 82
    .line 83
    new-instance v8, Li31;

    .line 84
    .line 85
    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    .line 86
    .line 87
    .line 88
    move-result v10

    .line 89
    invoke-virtual {v3}, Landroid/util/Size;->getHeight()I

    .line 90
    .line 91
    .line 92
    move-result v11

    .line 93
    iget-object v12, v0, Laj1;->h:Lbk1;

    .line 94
    .line 95
    invoke-interface {v12}, Lsf0;->s()I

    .line 96
    .line 97
    .line 98
    move-result v12

    .line 99
    invoke-static {v10, v11, v12, v5}, Lee2;->a(IIII)Ld3;

    .line 100
    .line 101
    .line 102
    move-result-object v5

    .line 103
    invoke-direct {v8, v5}, Li31;-><init>(Lqg0;)V

    .line 104
    .line 105
    .line 106
    iget-object v5, v0, Laf0;->q:Ljava/lang/Object;

    .line 107
    .line 108
    monitor-enter v5

    .line 109
    :try_start_0
    invoke-virtual {v0}, Laf0;->H()V

    .line 110
    .line 111
    .line 112
    iget-object v10, v0, Laf0;->r:Lcf0;

    .line 113
    .line 114
    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 115
    invoke-virtual {v0}, Laj1;->d()Lvf;

    .line 116
    .line 117
    .line 118
    move-result-object v5

    .line 119
    if-eqz v5, :cond_1

    .line 120
    .line 121
    invoke-virtual {v0}, Laj1;->d()Lvf;

    .line 122
    .line 123
    .line 124
    move-result-object v5

    .line 125
    iget-object v11, v0, Laj1;->h:Lbk1;

    .line 126
    .line 127
    check-cast v11, Lef0;

    .line 128
    .line 129
    sget-object v12, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 130
    .line 131
    sget-object v13, Lef0;->b0:Lf7;

    .line 132
    .line 133
    invoke-interface {v11, v13, v12}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    move-result-object v11

    .line 137
    check-cast v11, Ljava/lang/Boolean;

    .line 138
    .line 139
    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    .line 140
    .line 141
    .line 142
    move-result v11

    .line 143
    if-eqz v11, :cond_1

    .line 144
    .line 145
    invoke-virtual {v0, v5, v7}, Laj1;->i(Lvf;Z)I

    .line 146
    .line 147
    .line 148
    move-result v5

    .line 149
    rem-int/lit16 v5, v5, 0xb4

    .line 150
    .line 151
    if-eqz v5, :cond_1

    .line 152
    .line 153
    move v5, v6

    .line 154
    goto :goto_1

    .line 155
    :cond_1
    move v5, v7

    .line 156
    :goto_1
    if-eqz v5, :cond_2

    .line 157
    .line 158
    invoke-virtual {v3}, Landroid/util/Size;->getHeight()I

    .line 159
    .line 160
    .line 161
    move-result v11

    .line 162
    goto :goto_2

    .line 163
    :cond_2
    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    .line 164
    .line 165
    .line 166
    move-result v11

    .line 167
    :goto_2
    if-eqz v5, :cond_3

    .line 168
    .line 169
    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    .line 170
    .line 171
    .line 172
    move-result v5

    .line 173
    goto :goto_3

    .line 174
    :cond_3
    invoke-virtual {v3}, Landroid/util/Size;->getHeight()I

    .line 175
    .line 176
    .line 177
    move-result v5

    .line 178
    :goto_3
    invoke-virtual {v0}, Laf0;->G()I

    .line 179
    .line 180
    .line 181
    move-result v12

    .line 182
    const/4 v13, 0x2

    .line 183
    const/16 v14, 0x23

    .line 184
    .line 185
    if-ne v12, v13, :cond_4

    .line 186
    .line 187
    move v12, v6

    .line 188
    goto :goto_4

    .line 189
    :cond_4
    move v12, v14

    .line 190
    :goto_4
    iget-object v15, v0, Laj1;->h:Lbk1;

    .line 191
    .line 192
    invoke-interface {v15}, Lsf0;->s()I

    .line 193
    .line 194
    .line 195
    move-result v15

    .line 196
    if-ne v15, v14, :cond_5

    .line 197
    .line 198
    invoke-virtual {v0}, Laf0;->G()I

    .line 199
    .line 200
    .line 201
    move-result v15

    .line 202
    if-ne v15, v13, :cond_5

    .line 203
    .line 204
    move v13, v6

    .line 205
    goto :goto_5

    .line 206
    :cond_5
    move v13, v7

    .line 207
    :goto_5
    iget-object v15, v0, Laj1;->h:Lbk1;

    .line 208
    .line 209
    invoke-interface {v15}, Lsf0;->s()I

    .line 210
    .line 211
    .line 212
    move-result v15

    .line 213
    const/4 v6, 0x3

    .line 214
    if-ne v15, v14, :cond_6

    .line 215
    .line 216
    invoke-virtual {v0}, Laf0;->G()I

    .line 217
    .line 218
    .line 219
    move-result v15

    .line 220
    if-ne v15, v6, :cond_6

    .line 221
    .line 222
    const/4 v15, 0x1

    .line 223
    goto :goto_6

    .line 224
    :cond_6
    move v15, v7

    .line 225
    :goto_6
    iget-object v6, v0, Laj1;->h:Lbk1;

    .line 226
    .line 227
    invoke-interface {v6}, Lsf0;->s()I

    .line 228
    .line 229
    .line 230
    move-result v6

    .line 231
    if-ne v6, v14, :cond_9

    .line 232
    .line 233
    invoke-virtual {v0}, Laj1;->d()Lvf;

    .line 234
    .line 235
    .line 236
    move-result-object v6

    .line 237
    if-eqz v6, :cond_7

    .line 238
    .line 239
    invoke-virtual {v0}, Laj1;->d()Lvf;

    .line 240
    .line 241
    .line 242
    move-result-object v6

    .line 243
    invoke-virtual {v0, v6, v7}, Laj1;->i(Lvf;Z)I

    .line 244
    .line 245
    .line 246
    move-result v6

    .line 247
    if-nez v6, :cond_8

    .line 248
    .line 249
    :cond_7
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 250
    .line 251
    iget-object v14, v0, Laj1;->h:Lbk1;

    .line 252
    .line 253
    check-cast v14, Lef0;

    .line 254
    .line 255
    sget-object v7, Lef0;->a0:Lf7;

    .line 256
    .line 257
    invoke-interface {v14, v7, v9}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    .line 259
    .line 260
    move-result-object v7

    .line 261
    check-cast v7, Ljava/lang/Boolean;

    .line 262
    .line 263
    invoke-virtual {v6, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    .line 264
    .line 265
    .line 266
    move-result v6

    .line 267
    if-eqz v6, :cond_9

    .line 268
    .line 269
    :cond_8
    const/4 v6, 0x1

    .line 270
    goto :goto_7

    .line 271
    :cond_9
    const/4 v6, 0x0

    .line 272
    :goto_7
    if-nez v13, :cond_a

    .line 273
    .line 274
    if-eqz v6, :cond_b

    .line 275
    .line 276
    if-nez v15, :cond_b

    .line 277
    .line 278
    :cond_a
    new-instance v9, Li31;

    .line 279
    .line 280
    invoke-virtual {v8}, Li31;->k()I

    .line 281
    .line 282
    .line 283
    move-result v6

    .line 284
    invoke-static {v11, v5, v12, v6}, Lee2;->a(IIII)Ld3;

    .line 285
    .line 286
    .line 287
    move-result-object v5

    .line 288
    invoke-direct {v9, v5}, Li31;-><init>(Lqg0;)V

    .line 289
    .line 290
    .line 291
    :cond_b
    if-eqz v9, :cond_c

    .line 292
    .line 293
    iget-object v5, v10, Lcf0;->o0:Ljava/lang/Object;

    .line 294
    .line 295
    monitor-enter v5

    .line 296
    :try_start_1
    iput-object v9, v10, Lcf0;->c0:Li31;

    .line 297
    .line 298
    monitor-exit v5

    .line 299
    goto :goto_8

    .line 300
    :catchall_0
    move-exception v0

    .line 301
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 302
    throw v0

    .line 303
    :cond_c
    :goto_8
    invoke-virtual {v0}, Laf0;->I()V

    .line 304
    .line 305
    .line 306
    invoke-virtual {v8, v10, v4}, Li31;->j(Lpg0;Ljava/util/concurrent/Executor;)V

    .line 307
    .line 308
    .line 309
    iget-object v4, v2, Lh8;->a:Landroid/util/Size;

    .line 310
    .line 311
    invoke-static {v1, v4}, Lv51;->d(Lbk1;Landroid/util/Size;)Lv51;

    .line 312
    .line 313
    .line 314
    move-result-object v1

    .line 315
    iget-object v4, v2, Lh8;->f:Lio;

    .line 316
    .line 317
    if-eqz v4, :cond_d

    .line 318
    .line 319
    iget-object v5, v1, Lu51;->b:Ljj;

    .line 320
    .line 321
    invoke-virtual {v5, v4}, Ljj;->e(Lio;)V

    .line 322
    .line 323
    .line 324
    :cond_d
    iget-object v4, v0, Laf0;->x:Lxg0;

    .line 325
    .line 326
    if-eqz v4, :cond_e

    .line 327
    .line 328
    invoke-virtual {v4}, Lnv;->a()V

    .line 329
    .line 330
    .line 331
    :cond_e
    new-instance v4, Lxg0;

    .line 332
    .line 333
    invoke-virtual {v8}, Li31;->getSurface()Landroid/view/Surface;

    .line 334
    .line 335
    .line 336
    move-result-object v5

    .line 337
    iget-object v6, v0, Laj1;->h:Lbk1;

    .line 338
    .line 339
    invoke-interface {v6}, Lsf0;->s()I

    .line 340
    .line 341
    .line 342
    move-result v6

    .line 343
    invoke-direct {v4, v5, v3, v6}, Lxg0;-><init>(Landroid/view/Surface;Landroid/util/Size;I)V

    .line 344
    .line 345
    .line 346
    iput-object v4, v0, Laf0;->x:Lxg0;

    .line 347
    .line 348
    iget-object v3, v4, Lnv;->e:Lib;

    .line 349
    .line 350
    invoke-static {v3}, Lct1;->d(Lkn0;)Lkn0;

    .line 351
    .line 352
    .line 353
    move-result-object v3

    .line 354
    new-instance v4, Lux;

    .line 355
    .line 356
    const/4 v5, 0x3

    .line 357
    invoke-direct {v4, v5, v8, v9}, Lux;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 358
    .line 359
    .line 360
    invoke-static {}, Loo0;->c()Ljava/util/concurrent/ScheduledExecutorService;

    .line 361
    .line 362
    .line 363
    move-result-object v5

    .line 364
    invoke-interface {v3, v4, v5}, Lkn0;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 365
    .line 366
    .line 367
    iget v3, v2, Lh8;->d:I

    .line 368
    .line 369
    iput v3, v1, Lu51;->h:I

    .line 370
    .line 371
    invoke-virtual {v0, v1, v2}, Laj1;->a(Lv51;Lh8;)V

    .line 372
    .line 373
    .line 374
    iget-object v3, v0, Laf0;->x:Lxg0;

    .line 375
    .line 376
    iget-object v2, v2, Lh8;->c:Lay;

    .line 377
    .line 378
    const/4 v4, -0x1

    .line 379
    invoke-virtual {v1, v3, v2, v4}, Lv51;->b(Lnv;Lay;I)V

    .line 380
    .line 381
    .line 382
    iget-object v2, v0, Laf0;->y:Lw51;

    .line 383
    .line 384
    if-eqz v2, :cond_f

    .line 385
    .line 386
    invoke-virtual {v2}, Lw51;->b()V

    .line 387
    .line 388
    .line 389
    :cond_f
    new-instance v2, Lw51;

    .line 390
    .line 391
    new-instance v3, Lve0;

    .line 392
    .line 393
    const/4 v4, 0x0

    .line 394
    invoke-direct {v3, v0, v10, v4}, Lve0;-><init>(Laj1;Ljava/lang/Object;I)V

    .line 395
    .line 396
    .line 397
    invoke-direct {v2, v3}, Lw51;-><init>(Lx51;)V

    .line 398
    .line 399
    .line 400
    iput-object v2, v0, Laf0;->y:Lw51;

    .line 401
    .line 402
    iput-object v2, v1, Lu51;->f:Lw51;

    .line 403
    .line 404
    return-object v1

    .line 405
    :catchall_1
    move-exception v0

    .line 406
    :try_start_2
    monitor-exit v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 407
    throw v0

    .line 408
    :cond_10
    invoke-static {}, Lox0;->a()V

    .line 409
    .line 410
    .line 411
    return-object v9
.end method

.method public final G()I
    .locals 2

    .line 1
    iget-object p0, p0, Laj1;->h:Lbk1;

    .line 2
    .line 3
    check-cast p0, Lef0;

    .line 4
    .line 5
    sget-object v0, Lef0;->Z:Lf7;

    .line 6
    .line 7
    const/4 v1, 0x1

    .line 8
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-interface {p0, v0, v1}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    check-cast p0, Ljava/lang/Integer;

    .line 17
    .line 18
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    return p0
.end method

.method public final H()V
    .locals 6

    .line 1
    iget-object v0, p0, Laf0;->q:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object v1, p0, Laj1;->h:Lbk1;

    .line 5
    .line 6
    check-cast v1, Lef0;

    .line 7
    .line 8
    sget-object v2, Lef0;->W:Lf7;

    .line 9
    .line 10
    const/4 v3, 0x0

    .line 11
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 12
    .line 13
    .line 14
    move-result-object v4

    .line 15
    invoke-interface {v1, v2, v4}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    check-cast v2, Ljava/lang/Integer;

    .line 20
    .line 21
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    const/4 v4, 0x1

    .line 26
    if-ne v2, v4, :cond_0

    .line 27
    .line 28
    new-instance v1, Ldf0;

    .line 29
    .line 30
    invoke-direct {v1}, Lcf0;-><init>()V

    .line 31
    .line 32
    .line 33
    iput-object v1, p0, Laf0;->r:Lcf0;

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :catchall_0
    move-exception p0

    .line 37
    goto/16 :goto_4

    .line 38
    .line 39
    :cond_0
    new-instance v2, Lhf0;

    .line 40
    .line 41
    invoke-static {}, Lp00;->a()Ljava/util/concurrent/Executor;

    .line 42
    .line 43
    .line 44
    move-result-object v4

    .line 45
    sget-object v5, Ljg1;->C:Lf7;

    .line 46
    .line 47
    invoke-interface {v1, v5, v4}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    check-cast v1, Ljava/util/concurrent/Executor;

    .line 52
    .line 53
    invoke-direct {v2, v1}, Lhf0;-><init>(Ljava/util/concurrent/Executor;)V

    .line 54
    .line 55
    .line 56
    iput-object v2, p0, Laf0;->r:Lcf0;

    .line 57
    .line 58
    move-object v1, v2

    .line 59
    :goto_0
    invoke-virtual {p0}, Laf0;->G()I

    .line 60
    .line 61
    .line 62
    move-result v2

    .line 63
    iput v2, v1, Lcf0;->Y:I

    .line 64
    .line 65
    iget-object v1, p0, Laf0;->r:Lcf0;

    .line 66
    .line 67
    iget-object v2, p0, Laj1;->h:Lbk1;

    .line 68
    .line 69
    check-cast v2, Lef0;

    .line 70
    .line 71
    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 72
    .line 73
    sget-object v5, Lef0;->b0:Lf7;

    .line 74
    .line 75
    invoke-interface {v2, v5, v4}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    check-cast v2, Ljava/lang/Boolean;

    .line 80
    .line 81
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 82
    .line 83
    .line 84
    move-result v2

    .line 85
    iput-boolean v2, v1, Lcf0;->Z:Z

    .line 86
    .line 87
    invoke-virtual {p0}, Laj1;->d()Lvf;

    .line 88
    .line 89
    .line 90
    move-result-object v1

    .line 91
    iget-object v2, p0, Laj1;->h:Lbk1;

    .line 92
    .line 93
    check-cast v2, Lef0;

    .line 94
    .line 95
    sget-object v4, Lef0;->a0:Lf7;

    .line 96
    .line 97
    const/4 v5, 0x0

    .line 98
    invoke-interface {v2, v4, v5}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object v2

    .line 102
    check-cast v2, Ljava/lang/Boolean;

    .line 103
    .line 104
    if-eqz v1, :cond_1

    .line 105
    .line 106
    invoke-interface {v1}, Lvf;->k()Ltf;

    .line 107
    .line 108
    .line 109
    move-result-object v4

    .line 110
    invoke-interface {v4}, Ltf;->v()Lrz0;

    .line 111
    .line 112
    .line 113
    move-result-object v4

    .line 114
    const-class v5, Landroidx/camera/core/internal/compat/quirk/OnePixelShiftQuirk;

    .line 115
    .line 116
    invoke-virtual {v4, v5}, Lrz0;->a(Ljava/lang/Class;)Z

    .line 117
    .line 118
    .line 119
    move-result v4

    .line 120
    goto :goto_1

    .line 121
    :cond_1
    move v4, v3

    .line 122
    :goto_1
    iget-object v5, p0, Laf0;->r:Lcf0;

    .line 123
    .line 124
    if-nez v2, :cond_2

    .line 125
    .line 126
    goto :goto_2

    .line 127
    :cond_2
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 128
    .line 129
    .line 130
    move-result v4

    .line 131
    :goto_2
    iput-boolean v4, v5, Lcf0;->a0:Z

    .line 132
    .line 133
    if-eqz v1, :cond_3

    .line 134
    .line 135
    iget-object v2, p0, Laf0;->r:Lcf0;

    .line 136
    .line 137
    invoke-virtual {p0, v1, v3}, Laj1;->i(Lvf;Z)I

    .line 138
    .line 139
    .line 140
    move-result v1

    .line 141
    iput v1, v2, Lcf0;->W:I

    .line 142
    .line 143
    :cond_3
    iget-object v1, p0, Laf0;->u:Landroid/graphics/Rect;

    .line 144
    .line 145
    if-eqz v1, :cond_4

    .line 146
    .line 147
    iget-object v2, p0, Laf0;->r:Lcf0;

    .line 148
    .line 149
    invoke-virtual {v2, v1}, Lcf0;->j(Landroid/graphics/Rect;)V

    .line 150
    .line 151
    .line 152
    :cond_4
    iget-object v1, p0, Laf0;->v:Landroid/graphics/Matrix;

    .line 153
    .line 154
    if-eqz v1, :cond_5

    .line 155
    .line 156
    iget-object v2, p0, Laf0;->r:Lcf0;

    .line 157
    .line 158
    invoke-virtual {v2, v1}, Lcf0;->i(Landroid/graphics/Matrix;)V

    .line 159
    .line 160
    .line 161
    :cond_5
    iget-object v1, p0, Laf0;->s:Ljava/util/concurrent/Executor;

    .line 162
    .line 163
    if-eqz v1, :cond_6

    .line 164
    .line 165
    iget-object v2, p0, Laf0;->t:Lep;

    .line 166
    .line 167
    if-eqz v2, :cond_6

    .line 168
    .line 169
    iget-object p0, p0, Laf0;->r:Lcf0;

    .line 170
    .line 171
    iget-object v3, p0, Lcf0;->o0:Ljava/lang/Object;

    .line 172
    .line 173
    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 174
    :try_start_1
    iput-object v2, p0, Lcf0;->V:Lep;

    .line 175
    .line 176
    iput-object v1, p0, Lcf0;->b0:Ljava/util/concurrent/Executor;

    .line 177
    .line 178
    monitor-exit v3

    .line 179
    goto :goto_3

    .line 180
    :catchall_1
    move-exception p0

    .line 181
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 182
    :try_start_2
    throw p0

    .line 183
    :cond_6
    :goto_3
    monitor-exit v0

    .line 184
    return-void

    .line 185
    :goto_4
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 186
    throw p0
.end method

.method public final I()V
    .locals 4

    .line 1
    iget-object v0, p0, Laf0;->q:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-virtual {p0}, Laj1;->d()Lvf;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    iget-object v2, p0, Laf0;->r:Lcf0;

    .line 11
    .line 12
    const/4 v3, 0x0

    .line 13
    invoke-virtual {p0, v1, v3}, Laj1;->i(Lvf;Z)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    iput p0, v2, Lcf0;->W:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :catchall_0
    move-exception p0

    .line 21
    goto :goto_1

    .line 22
    :cond_0
    :goto_0
    monitor-exit v0

    .line 23
    return-void

    .line 24
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    throw p0
.end method

.method public final g(ZLek1;)Lbk1;
    .locals 3

    .line 1
    sget-object v0, Laf0;->z:Lye0;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    sget-object v0, Lye0;->a:Lef0;

    .line 7
    .line 8
    invoke-interface {v0}, Lbk1;->k()Ldk1;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    const/4 v2, 0x1

    .line 13
    invoke-interface {p2, v1, v2}, Lek1;->a(Ldk1;I)Lio;

    .line 14
    .line 15
    .line 16
    move-result-object p2

    .line 17
    if-eqz p1, :cond_0

    .line 18
    .line 19
    invoke-static {p2, v0}, Lio;->C(Lio;Lio;)Lhu0;

    .line 20
    .line 21
    .line 22
    move-result-object p2

    .line 23
    :cond_0
    if-nez p2, :cond_1

    .line 24
    .line 25
    const/4 p0, 0x0

    .line 26
    return-object p0

    .line 27
    :cond_1
    invoke-virtual {p0, p2}, Laf0;->l(Lio;)Lak1;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    check-cast p0, Lxe0;

    .line 32
    .line 33
    new-instance p1, Lef0;

    .line 34
    .line 35
    iget-object p0, p0, Lxe0;->W:Lzr0;

    .line 36
    .line 37
    invoke-static {p0}, Lhu0;->a(Lio;)Lhu0;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    invoke-direct {p1, p0}, Lef0;-><init>(Lhu0;)V

    .line 42
    .line 43
    .line 44
    return-object p1
.end method

.method public final l(Lio;)Lak1;
    .locals 1

    .line 1
    new-instance p0, Lxe0;

    .line 2
    .line 3
    invoke-static {p1}, Lzr0;->q(Lio;)Lzr0;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    const/4 v0, 0x0

    .line 8
    invoke-direct {p0, p1, v0}, Lxe0;-><init>(Lzr0;I)V

    .line 9
    .line 10
    .line 11
    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-virtual {p0}, Laj1;->h()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const-string v0, "ImageAnalysis:"

    .line 6
    .line 7
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public final u(Ltf;Lak1;)Lbk1;
    .locals 0

    .line 1
    iget-object p0, p0, Laf0;->q:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5
    invoke-interface {p2}, Lak1;->B()Lbk1;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :catchall_0
    move-exception p1

    .line 11
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 12
    throw p1
.end method

.method public final x(Lio;)Lh8;
    .locals 3

    .line 1
    iget-object v0, p0, Laf0;->w:Lv51;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lv51;->a(Lio;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Laf0;->w:Lv51;

    .line 7
    .line 8
    invoke-virtual {v0}, Lv51;->c()Lb61;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    new-instance v1, Ljava/util/ArrayList;

    .line 17
    .line 18
    const/4 v2, 0x1

    .line 19
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 20
    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    aget-object v0, v0, v2

    .line 24
    .line 25
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-virtual {p0, v0}, Laj1;->D(Ljava/util/List;)V

    .line 36
    .line 37
    .line 38
    iget-object p0, p0, Laj1;->i:Lh8;

    .line 39
    .line 40
    invoke-virtual {p0}, Lh8;->b()Ldh1;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    iput-object p1, p0, Ldh1;->g:Ljava/lang/Object;

    .line 45
    .line 46
    invoke-virtual {p0}, Ldh1;->a()Lh8;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    return-object p0
.end method

.method public final y(Lh8;Lh8;)Lh8;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "onSuggestedStreamSpecUpdated: primaryStreamSpec = "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string v1, ", secondaryStreamSpec "

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p2

    .line 23
    const-string v0, "ImageAnalysis"

    .line 24
    .line 25
    invoke-static {v0, p2}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    iget-object p2, p0, Laj1;->h:Lbk1;

    .line 29
    .line 30
    check-cast p2, Lef0;

    .line 31
    .line 32
    invoke-virtual {p0}, Laj1;->f()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0, p2, p1}, Laf0;->F(Lef0;Lh8;)Lv51;

    .line 36
    .line 37
    .line 38
    move-result-object p2

    .line 39
    iput-object p2, p0, Laf0;->w:Lv51;

    .line 40
    .line 41
    invoke-virtual {p2}, Lv51;->c()Lb61;

    .line 42
    .line 43
    .line 44
    move-result-object p2

    .line 45
    filled-new-array {p2}, [Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object p2

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    .line 50
    .line 51
    const/4 v1, 0x1

    .line 52
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 53
    .line 54
    .line 55
    const/4 v1, 0x0

    .line 56
    aget-object p2, p2, v1

    .line 57
    .line 58
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    invoke-virtual {p0, p2}, Laj1;->D(Ljava/util/List;)V

    .line 69
    .line 70
    .line 71
    return-object p1
.end method

.method public final z()V
    .locals 4

    .line 1
    invoke-static {}, Lnh2;->a()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Laf0;->y:Lw51;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {v0}, Lw51;->b()V

    .line 10
    .line 11
    .line 12
    iput-object v1, p0, Laf0;->y:Lw51;

    .line 13
    .line 14
    :cond_0
    iget-object v0, p0, Laf0;->x:Lxg0;

    .line 15
    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    invoke-virtual {v0}, Lnv;->a()V

    .line 19
    .line 20
    .line 21
    iput-object v1, p0, Laf0;->x:Lxg0;

    .line 22
    .line 23
    :cond_1
    iget-object v0, p0, Laf0;->q:Ljava/lang/Object;

    .line 24
    .line 25
    monitor-enter v0

    .line 26
    :try_start_0
    iget-object v2, p0, Laf0;->r:Lcf0;

    .line 27
    .line 28
    const/4 v3, 0x0

    .line 29
    iput-boolean v3, v2, Lcf0;->p0:Z

    .line 30
    .line 31
    invoke-virtual {v2}, Lcf0;->d()V

    .line 32
    .line 33
    .line 34
    iput-object v1, p0, Laf0;->r:Lcf0;

    .line 35
    .line 36
    monitor-exit v0

    .line 37
    return-void

    .line 38
    :catchall_0
    move-exception p0

    .line 39
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    throw p0
.end method
