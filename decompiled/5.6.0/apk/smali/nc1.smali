.class public final Lnc1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field public static final d0:Lk5;

.field public static final e0:Lk5;

.field public static final f0:Lk5;

.field public static final g0:Lk5;

.field public static final h0:Lk5;

.field public static final i0:Ljava/util/List;

.field public static final j0:Lwo1;

.field public static final k0:Ljava/util/List;

.field public static final l0:Lwo1;


# instance fields
.field public final V:Lbf;

.field public final W:Ljava/util/LinkedHashMap;

.field public final X:Ljava/util/List;

.field public final Y:Ljava/util/LinkedHashMap;

.field public final Z:Luo0;

.field public final a0:Ljava/util/List;

.field public final b0:Ljava/util/ArrayList;

.field public final c0:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-static {v0}, Lmv1;->b(I)Lk5;

    .line 3
    .line 4
    .line 5
    move-result-object v1

    .line 6
    sput-object v1, Lnc1;->d0:Lk5;

    .line 7
    .line 8
    invoke-static {v0}, Lmv1;->b(I)Lk5;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    sput-object v1, Lnc1;->e0:Lk5;

    .line 13
    .line 14
    invoke-static {v0}, Lmv1;->b(I)Lk5;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    sput-object v1, Lnc1;->f0:Lk5;

    .line 19
    .line 20
    invoke-static {v0}, Lmv1;->b(I)Lk5;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    sput-object v1, Lnc1;->g0:Lk5;

    .line 25
    .line 26
    invoke-static {v0}, Lmv1;->b(I)Lk5;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    sput-object v1, Lnc1;->h0:Lk5;

    .line 31
    .line 32
    sget-object v1, Lmo2;->i0:Lmo2;

    .line 33
    .line 34
    sget-object v2, Lmo2;->j0:Lmo2;

    .line 35
    .line 36
    filled-new-array {v1, v2}, [Lmo2;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    invoke-static {v1}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    sput-object v1, Lnc1;->i0:Ljava/util/List;

    .line 45
    .line 46
    new-instance v1, Lwo1;

    .line 47
    .line 48
    const/4 v2, 0x4

    .line 49
    invoke-direct {v1, v2}, Lwo1;-><init>(I)V

    .line 50
    .line 51
    .line 52
    sput-object v1, Lnc1;->j0:Lwo1;

    .line 53
    .line 54
    new-instance v1, Ljc1;

    .line 55
    .line 56
    invoke-direct {v1, v0}, Ljc1;-><init>(I)V

    .line 57
    .line 58
    .line 59
    new-instance v0, Ljc1;

    .line 60
    .line 61
    const/16 v2, 0x22

    .line 62
    .line 63
    invoke-direct {v0, v2}, Ljc1;-><init>(I)V

    .line 64
    .line 65
    .line 66
    filled-new-array {v1, v0}, [Ljc1;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    invoke-static {v0}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    sput-object v0, Lnc1;->k0:Ljava/util/List;

    .line 75
    .line 76
    new-instance v0, Lwo1;

    .line 77
    .line 78
    const/4 v1, 0x5

    .line 79
    invoke-direct {v0, v1}, Lwo1;-><init>(I)V

    .line 80
    .line 81
    .line 82
    sput-object v0, Lnc1;->l0:Lwo1;

    .line 83
    .line 84
    return-void
.end method

.method public constructor <init>(Lcg;Lbf;Ls00;Ld50;)V
    .locals 27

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
    invoke-virtual/range {p4 .. p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object v1, v0, Lnc1;->V:Lbf;

    .line 15
    .line 16
    new-instance v2, Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 19
    .line 20
    .line 21
    new-instance v3, Ljava/util/LinkedHashMap;

    .line 22
    .line 23
    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 24
    .line 25
    .line 26
    new-instance v4, Ljava/util/ArrayList;

    .line 27
    .line 28
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 29
    .line 30
    .line 31
    new-instance v5, Ljava/util/LinkedHashMap;

    .line 32
    .line 33
    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 34
    .line 35
    .line 36
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 37
    .line 38
    const/16 v7, 0x1a

    .line 39
    .line 40
    if-lt v6, v7, :cond_4

    .line 41
    .line 42
    iget v7, v1, Lbf;->h:I

    .line 43
    .line 44
    if-nez v7, :cond_4

    .line 45
    .line 46
    sget-object v7, Lcg;->g:Lbg;

    .line 47
    .line 48
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 49
    .line 50
    .line 51
    invoke-static/range {p1 .. p1}, Lbg;->c(Lcg;)Z

    .line 52
    .line 53
    .line 54
    move-result v7

    .line 55
    if-nez v7, :cond_4

    .line 56
    .line 57
    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->INFO_SUPPORTED_HARDWARE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 58
    .line 59
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    .line 61
    .line 62
    move-object/from16 v10, p1

    .line 63
    .line 64
    check-cast v10, Lfc;

    .line 65
    .line 66
    invoke-virtual {v10, v7}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v11

    .line 70
    check-cast v11, Ljava/lang/Integer;

    .line 71
    .line 72
    if-nez v11, :cond_0

    .line 73
    .line 74
    goto :goto_0

    .line 75
    :cond_0
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    .line 76
    .line 77
    .line 78
    move-result v11

    .line 79
    if-nez v11, :cond_1

    .line 80
    .line 81
    goto :goto_2

    .line 82
    :cond_1
    :goto_0
    const/16 v11, 0x1c

    .line 83
    .line 84
    if-lt v6, v11, :cond_3

    .line 85
    .line 86
    invoke-virtual {v10, v7}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v6

    .line 90
    check-cast v6, Ljava/lang/Integer;

    .line 91
    .line 92
    if-nez v6, :cond_2

    .line 93
    .line 94
    goto :goto_1

    .line 95
    :cond_2
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 96
    .line 97
    .line 98
    move-result v6

    .line 99
    const/4 v7, 0x4

    .line 100
    if-ne v6, v7, :cond_3

    .line 101
    .line 102
    goto :goto_2

    .line 103
    :cond_3
    :goto_1
    const/4 v6, 0x1

    .line 104
    goto :goto_3

    .line 105
    :cond_4
    :goto_2
    const/4 v6, 0x0

    .line 106
    :goto_3
    new-instance v7, Ljava/util/LinkedHashMap;

    .line 107
    .line 108
    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 109
    .line 110
    .line 111
    iget-object v1, v1, Lbf;->c:Ljava/util/List;

    .line 112
    .line 113
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 114
    .line 115
    .line 116
    move-result-object v1

    .line 117
    :cond_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 118
    .line 119
    .line 120
    move-result v10

    .line 121
    const/4 v11, 0x0

    .line 122
    if-eqz v10, :cond_c

    .line 123
    .line 124
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object v10

    .line 128
    check-cast v10, Ljava/util/List;

    .line 129
    .line 130
    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    .line 131
    .line 132
    .line 133
    move-result v12

    .line 134
    const-string v13, "Check failed."

    .line 135
    .line 136
    if-nez v12, :cond_b

    .line 137
    .line 138
    iget-object v12, v0, Lnc1;->V:Lbf;

    .line 139
    .line 140
    iget-object v12, v12, Lbf;->b:Ljava/util/List;

    .line 141
    .line 142
    new-instance v14, Ljava/util/ArrayList;

    .line 143
    .line 144
    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 145
    .line 146
    .line 147
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 148
    .line 149
    .line 150
    move-result-object v12

    .line 151
    :goto_4
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    .line 152
    .line 153
    .line 154
    move-result v15

    .line 155
    if-eqz v15, :cond_6

    .line 156
    .line 157
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 158
    .line 159
    .line 160
    move-result-object v15

    .line 161
    check-cast v15, Lbi;

    .line 162
    .line 163
    iget-object v15, v15, Lbi;->a:Ljava/util/List;

    .line 164
    .line 165
    invoke-static {v15, v14}, Llm;->h(Ljava/lang/Iterable;Ljava/util/AbstractCollection;)V

    .line 166
    .line 167
    .line 168
    goto :goto_4

    .line 169
    :cond_6
    new-instance v12, Ljava/util/ArrayList;

    .line 170
    .line 171
    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 172
    .line 173
    .line 174
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    .line 175
    .line 176
    .line 177
    move-result v15

    .line 178
    const/4 v9, 0x0

    .line 179
    :goto_5
    if-ge v9, v15, :cond_7

    .line 180
    .line 181
    invoke-virtual {v14, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 182
    .line 183
    .line 184
    add-int/lit8 v9, v9, 0x1

    .line 185
    .line 186
    goto :goto_5

    .line 187
    :cond_7
    new-instance v9, Ljava/util/ArrayList;

    .line 188
    .line 189
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 190
    .line 191
    .line 192
    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 193
    .line 194
    .line 195
    move-result-object v12

    .line 196
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    .line 197
    .line 198
    .line 199
    move-result v14

    .line 200
    if-nez v14, :cond_a

    .line 201
    .line 202
    sget-object v12, Lnc1;->h0:Lk5;

    .line 203
    .line 204
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 205
    .line 206
    .line 207
    sget-object v14, Lk5;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 208
    .line 209
    invoke-virtual {v14, v12}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->incrementAndGet(Ljava/lang/Object;)I

    .line 210
    .line 211
    .line 212
    move-result v14

    .line 213
    :goto_6
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 214
    .line 215
    .line 216
    move-result-object v15

    .line 217
    invoke-virtual {v9, v15}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 218
    .line 219
    .line 220
    move-result v15

    .line 221
    if-eqz v15, :cond_8

    .line 222
    .line 223
    sget-object v14, Lk5;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 224
    .line 225
    invoke-virtual {v14, v12}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->incrementAndGet(Ljava/lang/Object;)I

    .line 226
    .line 227
    .line 228
    move-result v14

    .line 229
    goto :goto_6

    .line 230
    :cond_8
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 231
    .line 232
    .line 233
    move-result-object v9

    .line 234
    :goto_7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 235
    .line 236
    .line 237
    move-result v10

    .line 238
    if-eqz v10, :cond_5

    .line 239
    .line 240
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 241
    .line 242
    .line 243
    move-result-object v10

    .line 244
    check-cast v10, Lbi;

    .line 245
    .line 246
    invoke-interface {v7, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 247
    .line 248
    .line 249
    move-result v12

    .line 250
    if-nez v12, :cond_9

    .line 251
    .line 252
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 253
    .line 254
    .line 255
    move-result-object v12

    .line 256
    invoke-interface {v7, v10, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 257
    .line 258
    .line 259
    goto :goto_7

    .line 260
    :cond_9
    invoke-static {v13}, Lb5;->g(Ljava/lang/String;)V

    .line 261
    .line 262
    .line 263
    throw v11

    .line 264
    :cond_a
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 265
    .line 266
    .line 267
    move-result-object v0

    .line 268
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 269
    .line 270
    .line 271
    invoke-static {}, Lox0;->a()V

    .line 272
    .line 273
    .line 274
    throw v11

    .line 275
    :cond_b
    invoke-static {v13}, Lb5;->g(Ljava/lang/String;)V

    .line 276
    .line 277
    .line 278
    throw v11

    .line 279
    :cond_c
    iget-object v1, v0, Lnc1;->V:Lbf;

    .line 280
    .line 281
    iget-object v1, v1, Lbf;->b:Ljava/util/List;

    .line 282
    .line 283
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 284
    .line 285
    .line 286
    move-result-object v1

    .line 287
    :cond_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 288
    .line 289
    .line 290
    move-result v9

    .line 291
    if-eqz v9, :cond_12

    .line 292
    .line 293
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 294
    .line 295
    .line 296
    move-result-object v9

    .line 297
    check-cast v9, Lbi;

    .line 298
    .line 299
    iget-object v10, v9, Lbi;->a:Ljava/util/List;

    .line 300
    .line 301
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 302
    .line 303
    .line 304
    move-result-object v10

    .line 305
    :goto_8
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    .line 306
    .line 307
    .line 308
    move-result v12

    .line 309
    if-eqz v12, :cond_d

    .line 310
    .line 311
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 312
    .line 313
    .line 314
    move-result-object v12

    .line 315
    check-cast v12, Lvu0;

    .line 316
    .line 317
    invoke-interface {v3, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 318
    .line 319
    .line 320
    move-result v13

    .line 321
    if-eqz v13, :cond_e

    .line 322
    .line 323
    goto :goto_8

    .line 324
    :cond_e
    sget-object v13, Lnc1;->g0:Lk5;

    .line 325
    .line 326
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 327
    .line 328
    .line 329
    sget-object v14, Lk5;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 330
    .line 331
    invoke-virtual {v14, v13}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->incrementAndGet(Ljava/lang/Object;)I

    .line 332
    .line 333
    .line 334
    move-result v16

    .line 335
    iget-object v13, v12, Lvu0;->a:Landroid/util/Size;

    .line 336
    .line 337
    iget v14, v12, Lvu0;->b:I

    .line 338
    .line 339
    iget-object v15, v12, Lvu0;->c:Ljava/lang/String;

    .line 340
    .line 341
    if-nez v15, :cond_f

    .line 342
    .line 343
    iget-object v15, v0, Lnc1;->V:Lbf;

    .line 344
    .line 345
    iget-object v15, v15, Lbf;->a:Ljava/lang/String;

    .line 346
    .line 347
    :cond_f
    move-object/from16 v19, v15

    .line 348
    .line 349
    invoke-virtual {v7, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 350
    .line 351
    .line 352
    move-result-object v15

    .line 353
    move-object/from16 v20, v15

    .line 354
    .line 355
    check-cast v20, Ljava/lang/Integer;

    .line 356
    .line 357
    if-eqz v6, :cond_11

    .line 358
    .line 359
    instance-of v15, v12, Ltu0;

    .line 360
    .line 361
    if-eqz v15, :cond_10

    .line 362
    .line 363
    move-object v15, v12

    .line 364
    check-cast v15, Ltu0;

    .line 365
    .line 366
    goto :goto_9

    .line 367
    :cond_10
    move-object v15, v11

    .line 368
    :goto_9
    if-eqz v15, :cond_11

    .line 369
    .line 370
    iget-object v15, v15, Ltu0;->i:Lmo2;

    .line 371
    .line 372
    move-object/from16 v21, v15

    .line 373
    .line 374
    goto :goto_a

    .line 375
    :cond_11
    move-object/from16 v21, v11

    .line 376
    .line 377
    :goto_a
    iget-object v15, v12, Lvu0;->d:Lxu0;

    .line 378
    .line 379
    iget-object v11, v12, Lvu0;->e:Lwu0;

    .line 380
    .line 381
    iget-object v8, v12, Lvu0;->f:Lyu0;

    .line 382
    .line 383
    move-object/from16 p2, v1

    .line 384
    .line 385
    iget-object v1, v12, Lvu0;->g:Lzu0;

    .line 386
    .line 387
    move-object/from16 v25, v1

    .line 388
    .line 389
    iget-object v1, v12, Lvu0;->h:Ljava/util/List;

    .line 390
    .line 391
    move-object/from16 v22, v15

    .line 392
    .line 393
    new-instance v15, Llc1;

    .line 394
    .line 395
    move-object/from16 v26, v1

    .line 396
    .line 397
    move-object/from16 v24, v8

    .line 398
    .line 399
    move-object/from16 v23, v11

    .line 400
    .line 401
    move-object/from16 v17, v13

    .line 402
    .line 403
    move/from16 v18, v14

    .line 404
    .line 405
    invoke-direct/range {v15 .. v26}, Llc1;-><init>(ILandroid/util/Size;ILjava/lang/String;Ljava/lang/Integer;Lmo2;Lxu0;Lwu0;Lyu0;Lzu0;Ljava/util/List;)V

    .line 406
    .line 407
    .line 408
    invoke-interface {v3, v12, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 409
    .line 410
    .line 411
    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 412
    .line 413
    .line 414
    move-object/from16 v1, p2

    .line 415
    .line 416
    const/4 v11, 0x0

    .line 417
    goto :goto_8

    .line 418
    :cond_12
    new-instance v1, Ljava/util/LinkedHashMap;

    .line 419
    .line 420
    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 421
    .line 422
    .line 423
    iget-object v6, v0, Lnc1;->V:Lbf;

    .line 424
    .line 425
    iget-object v6, v6, Lbf;->b:Ljava/util/List;

    .line 426
    .line 427
    invoke-interface {v6}, Ljava/util/Collection;->size()I

    .line 428
    .line 429
    .line 430
    move-result v6

    .line 431
    const/4 v7, 0x0

    .line 432
    :goto_b
    iget-object v8, v0, Lnc1;->V:Lbf;

    .line 433
    .line 434
    if-ge v7, v6, :cond_16

    .line 435
    .line 436
    iget-object v8, v8, Lbf;->b:Ljava/util/List;

    .line 437
    .line 438
    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 439
    .line 440
    .line 441
    move-result-object v8

    .line 442
    check-cast v8, Lbi;

    .line 443
    .line 444
    iget-object v9, v8, Lbi;->a:Ljava/util/List;

    .line 445
    .line 446
    new-instance v10, Ljava/util/ArrayList;

    .line 447
    .line 448
    invoke-static {v9}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 449
    .line 450
    .line 451
    move-result v11

    .line 452
    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    .line 453
    .line 454
    .line 455
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 456
    .line 457
    .line 458
    move-result-object v9

    .line 459
    :goto_c
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 460
    .line 461
    .line 462
    move-result v11

    .line 463
    if-eqz v11, :cond_13

    .line 464
    .line 465
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 466
    .line 467
    .line 468
    move-result-object v11

    .line 469
    check-cast v11, Lvu0;

    .line 470
    .line 471
    invoke-virtual {v3, v11}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 472
    .line 473
    .line 474
    move-result-object v11

    .line 475
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 476
    .line 477
    .line 478
    check-cast v11, Llc1;

    .line 479
    .line 480
    new-instance v12, Lmc1;

    .line 481
    .line 482
    sget-object v13, Lnc1;->e0:Lk5;

    .line 483
    .line 484
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 485
    .line 486
    .line 487
    sget-object v14, Lk5;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 488
    .line 489
    invoke-virtual {v14, v13}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->incrementAndGet(Ljava/lang/Object;)I

    .line 490
    .line 491
    .line 492
    move-result v13

    .line 493
    iget-object v14, v11, Llc1;->b:Landroid/util/Size;

    .line 494
    .line 495
    move-object/from16 v19, v14

    .line 496
    .line 497
    iget v14, v11, Llc1;->c:I

    .line 498
    .line 499
    iget-object v15, v11, Llc1;->d:Ljava/lang/String;

    .line 500
    .line 501
    move/from16 p1, v6

    .line 502
    .line 503
    iget-object v6, v11, Llc1;->g:Lxu0;

    .line 504
    .line 505
    move-object/from16 v20, v15

    .line 506
    .line 507
    iget-object v15, v11, Llc1;->h:Lwu0;

    .line 508
    .line 509
    move-object/from16 v16, v6

    .line 510
    .line 511
    iget-object v6, v11, Llc1;->i:Lyu0;

    .line 512
    .line 513
    move-object/from16 v17, v6

    .line 514
    .line 515
    iget-object v6, v11, Llc1;->f:Lmo2;

    .line 516
    .line 517
    move-object/from16 v21, v6

    .line 518
    .line 519
    iget-object v6, v11, Llc1;->j:Lzu0;

    .line 520
    .line 521
    move-object/from16 v18, v6

    .line 522
    .line 523
    invoke-direct/range {v12 .. v21}, Lmc1;-><init>(IILwu0;Lxu0;Lyu0;Lzu0;Landroid/util/Size;Ljava/lang/String;Lmo2;)V

    .line 524
    .line 525
    .line 526
    invoke-interface {v1, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    .line 528
    .line 529
    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 530
    .line 531
    .line 532
    move/from16 v6, p1

    .line 533
    .line 534
    goto :goto_c

    .line 535
    :cond_13
    move/from16 p1, v6

    .line 536
    .line 537
    new-instance v6, Lci;

    .line 538
    .line 539
    sget-object v9, Lnc1;->d0:Lk5;

    .line 540
    .line 541
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 542
    .line 543
    .line 544
    sget-object v11, Lk5;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 545
    .line 546
    invoke-virtual {v11, v9}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->incrementAndGet(Ljava/lang/Object;)I

    .line 547
    .line 548
    .line 549
    move-result v9

    .line 550
    invoke-direct {v6, v9, v10}, Lci;-><init>(ILjava/util/ArrayList;)V

    .line 551
    .line 552
    .line 553
    invoke-interface {v5, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 554
    .line 555
    .line 556
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 557
    .line 558
    .line 559
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 560
    .line 561
    .line 562
    move-result v9

    .line 563
    const/4 v11, 0x0

    .line 564
    :goto_d
    if-ge v11, v9, :cond_14

    .line 565
    .line 566
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 567
    .line 568
    .line 569
    move-result-object v12

    .line 570
    add-int/lit8 v11, v11, 0x1

    .line 571
    .line 572
    check-cast v12, Lmc1;

    .line 573
    .line 574
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 575
    .line 576
    .line 577
    iput-object v6, v12, Lmc1;->j:Lci;

    .line 578
    .line 579
    goto :goto_d

    .line 580
    :cond_14
    iget-object v8, v8, Lbi;->a:Ljava/util/List;

    .line 581
    .line 582
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 583
    .line 584
    .line 585
    move-result-object v8

    .line 586
    :goto_e
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    .line 587
    .line 588
    .line 589
    move-result v9

    .line 590
    if-eqz v9, :cond_15

    .line 591
    .line 592
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 593
    .line 594
    .line 595
    move-result-object v9

    .line 596
    check-cast v9, Lvu0;

    .line 597
    .line 598
    invoke-virtual {v3, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 599
    .line 600
    .line 601
    move-result-object v9

    .line 602
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 603
    .line 604
    .line 605
    check-cast v9, Llc1;

    .line 606
    .line 607
    iget-object v9, v9, Llc1;->l:Ljava/util/ArrayList;

    .line 608
    .line 609
    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 610
    .line 611
    .line 612
    goto :goto_e

    .line 613
    :cond_15
    add-int/lit8 v7, v7, 0x1

    .line 614
    .line 615
    move/from16 v6, p1

    .line 616
    .line 617
    goto/16 :goto_b

    .line 618
    .line 619
    :cond_16
    iget-object v3, v8, Lbf;->d:Ljava/util/ArrayList;

    .line 620
    .line 621
    if-eqz v3, :cond_17

    .line 622
    .line 623
    new-instance v6, Ljava/util/ArrayList;

    .line 624
    .line 625
    invoke-static {v3}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 626
    .line 627
    .line 628
    move-result v7

    .line 629
    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 630
    .line 631
    .line 632
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 633
    .line 634
    .line 635
    move-result v7

    .line 636
    const/4 v8, 0x0

    .line 637
    :goto_f
    if-ge v8, v7, :cond_18

    .line 638
    .line 639
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 640
    .line 641
    .line 642
    move-result-object v9

    .line 643
    add-int/lit8 v8, v8, 0x1

    .line 644
    .line 645
    check-cast v9, Ljh0;

    .line 646
    .line 647
    new-instance v10, Lkc1;

    .line 648
    .line 649
    sget-object v11, Lnc1;->f0:Lk5;

    .line 650
    .line 651
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 652
    .line 653
    .line 654
    sget-object v12, Lk5;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 655
    .line 656
    invoke-virtual {v12, v11}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->incrementAndGet(Ljava/lang/Object;)I

    .line 657
    .line 658
    .line 659
    move-result v11

    .line 660
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 661
    .line 662
    .line 663
    iget v9, v9, Ljh0;->b:I

    .line 664
    .line 665
    invoke-direct {v10, v11, v9}, Lkc1;-><init>(II)V

    .line 666
    .line 667
    .line 668
    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 669
    .line 670
    .line 671
    goto :goto_f

    .line 672
    :cond_17
    sget-object v6, Ljz;->V:Ljz;

    .line 673
    .line 674
    :cond_18
    iput-object v6, v0, Lnc1;->a0:Ljava/util/List;

    .line 675
    .line 676
    new-instance v3, Ljava/util/ArrayList;

    .line 677
    .line 678
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 679
    .line 680
    .line 681
    new-instance v6, Ljava/util/ArrayList;

    .line 682
    .line 683
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 684
    .line 685
    .line 686
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 687
    .line 688
    .line 689
    move-result v7

    .line 690
    const/4 v8, 0x0

    .line 691
    :goto_10
    const-wide/16 v9, 0x1

    .line 692
    .line 693
    if-ge v8, v7, :cond_1d

    .line 694
    .line 695
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 696
    .line 697
    .line 698
    move-result-object v11

    .line 699
    add-int/lit8 v8, v8, 0x1

    .line 700
    .line 701
    move-object v12, v11

    .line 702
    check-cast v12, Lci;

    .line 703
    .line 704
    iget-object v12, v12, Lci;->b:Ljava/util/ArrayList;

    .line 705
    .line 706
    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    .line 707
    .line 708
    .line 709
    move-result v13

    .line 710
    if-eqz v13, :cond_1a

    .line 711
    .line 712
    :cond_19
    move/from16 p1, v7

    .line 713
    .line 714
    move/from16 p2, v8

    .line 715
    .line 716
    goto :goto_13

    .line 717
    :cond_1a
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    .line 718
    .line 719
    .line 720
    move-result v13

    .line 721
    const/4 v14, 0x0

    .line 722
    :goto_11
    if-ge v14, v13, :cond_19

    .line 723
    .line 724
    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 725
    .line 726
    .line 727
    move-result-object v15

    .line 728
    add-int/lit8 v14, v14, 0x1

    .line 729
    .line 730
    check-cast v15, Lmc1;

    .line 731
    .line 732
    iget-object v15, v15, Lmc1;->g:Lyu0;

    .line 733
    .line 734
    if-nez v15, :cond_1b

    .line 735
    .line 736
    move/from16 p1, v7

    .line 737
    .line 738
    move/from16 p2, v8

    .line 739
    .line 740
    const/4 v7, 0x0

    .line 741
    goto :goto_12

    .line 742
    :cond_1b
    move/from16 p1, v7

    .line 743
    .line 744
    move/from16 p2, v8

    .line 745
    .line 746
    iget-wide v7, v15, Lyu0;->a:J

    .line 747
    .line 748
    invoke-static {v7, v8, v9, v10}, Lyu0;->a(JJ)Z

    .line 749
    .line 750
    .line 751
    move-result v7

    .line 752
    :goto_12
    if-eqz v7, :cond_1c

    .line 753
    .line 754
    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 755
    .line 756
    .line 757
    goto :goto_14

    .line 758
    :cond_1c
    move/from16 v7, p1

    .line 759
    .line 760
    move/from16 v8, p2

    .line 761
    .line 762
    goto :goto_11

    .line 763
    :goto_13
    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 764
    .line 765
    .line 766
    :goto_14
    move/from16 v7, p1

    .line 767
    .line 768
    move/from16 v8, p2

    .line 769
    .line 770
    goto :goto_10

    .line 771
    :cond_1d
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    .line 772
    .line 773
    .line 774
    move-result v7

    .line 775
    if-nez v7, :cond_1e

    .line 776
    .line 777
    invoke-static {v6, v3}, Lfm;->s(Ljava/lang/Iterable;Ljava/util/List;)Ljava/util/ArrayList;

    .line 778
    .line 779
    .line 780
    move-result-object v4

    .line 781
    goto/16 :goto_1b

    .line 782
    .line 783
    :cond_1e
    new-instance v3, Ljava/util/ArrayList;

    .line 784
    .line 785
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 786
    .line 787
    .line 788
    new-instance v6, Ljava/util/ArrayList;

    .line 789
    .line 790
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 791
    .line 792
    .line 793
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 794
    .line 795
    .line 796
    move-result v7

    .line 797
    const/4 v8, 0x0

    .line 798
    :goto_15
    if-ge v8, v7, :cond_22

    .line 799
    .line 800
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 801
    .line 802
    .line 803
    move-result-object v11

    .line 804
    add-int/lit8 v8, v8, 0x1

    .line 805
    .line 806
    move-object v12, v11

    .line 807
    check-cast v12, Lci;

    .line 808
    .line 809
    iget-object v12, v12, Lci;->b:Ljava/util/ArrayList;

    .line 810
    .line 811
    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    .line 812
    .line 813
    .line 814
    move-result v13

    .line 815
    if-eqz v13, :cond_1f

    .line 816
    .line 817
    goto :goto_17

    .line 818
    :cond_1f
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    .line 819
    .line 820
    .line 821
    move-result v13

    .line 822
    const/4 v14, 0x0

    .line 823
    :goto_16
    if-ge v14, v13, :cond_21

    .line 824
    .line 825
    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 826
    .line 827
    .line 828
    move-result-object v15

    .line 829
    add-int/lit8 v14, v14, 0x1

    .line 830
    .line 831
    check-cast v15, Lmc1;

    .line 832
    .line 833
    sget-object v9, Lnc1;->i0:Ljava/util/List;

    .line 834
    .line 835
    iget-object v10, v15, Lmc1;->h:Lmo2;

    .line 836
    .line 837
    invoke-static {v9, v10}, Lfm;->i(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    .line 838
    .line 839
    .line 840
    move-result v9

    .line 841
    if-eqz v9, :cond_20

    .line 842
    .line 843
    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 844
    .line 845
    .line 846
    goto :goto_18

    .line 847
    :cond_20
    const-wide/16 v9, 0x1

    .line 848
    .line 849
    goto :goto_16

    .line 850
    :cond_21
    :goto_17
    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 851
    .line 852
    .line 853
    :goto_18
    const-wide/16 v9, 0x1

    .line 854
    .line 855
    goto :goto_15

    .line 856
    :cond_22
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    .line 857
    .line 858
    .line 859
    move-result v7

    .line 860
    if-nez v7, :cond_23

    .line 861
    .line 862
    sget-object v4, Lnc1;->j0:Lwo1;

    .line 863
    .line 864
    invoke-static {v3, v4}, Lfm;->y(Ljava/util/List;Ljava/util/Comparator;)Ljava/util/List;

    .line 865
    .line 866
    .line 867
    move-result-object v3

    .line 868
    invoke-static {v6, v3}, Lfm;->s(Ljava/lang/Iterable;Ljava/util/List;)Ljava/util/ArrayList;

    .line 869
    .line 870
    .line 871
    move-result-object v4

    .line 872
    goto :goto_1b

    .line 873
    :cond_23
    new-instance v3, Ljava/util/ArrayList;

    .line 874
    .line 875
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 876
    .line 877
    .line 878
    new-instance v6, Ljava/util/ArrayList;

    .line 879
    .line 880
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 881
    .line 882
    .line 883
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 884
    .line 885
    .line 886
    move-result v7

    .line 887
    const/4 v8, 0x0

    .line 888
    :goto_19
    if-ge v8, v7, :cond_27

    .line 889
    .line 890
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 891
    .line 892
    .line 893
    move-result-object v9

    .line 894
    add-int/lit8 v8, v8, 0x1

    .line 895
    .line 896
    move-object v10, v9

    .line 897
    check-cast v10, Lci;

    .line 898
    .line 899
    iget-object v10, v10, Lci;->b:Ljava/util/ArrayList;

    .line 900
    .line 901
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    .line 902
    .line 903
    .line 904
    move-result v11

    .line 905
    if-eqz v11, :cond_24

    .line 906
    .line 907
    goto :goto_1a

    .line 908
    :cond_24
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 909
    .line 910
    .line 911
    move-result v11

    .line 912
    const/4 v12, 0x0

    .line 913
    :cond_25
    if-ge v12, v11, :cond_26

    .line 914
    .line 915
    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 916
    .line 917
    .line 918
    move-result-object v13

    .line 919
    add-int/lit8 v12, v12, 0x1

    .line 920
    .line 921
    check-cast v13, Lmc1;

    .line 922
    .line 923
    iget v13, v13, Lmc1;->c:I

    .line 924
    .line 925
    new-instance v14, Ljc1;

    .line 926
    .line 927
    invoke-direct {v14, v13}, Ljc1;-><init>(I)V

    .line 928
    .line 929
    .line 930
    sget-object v13, Lnc1;->k0:Ljava/util/List;

    .line 931
    .line 932
    invoke-interface {v13, v14}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 933
    .line 934
    .line 935
    move-result v13

    .line 936
    if-eqz v13, :cond_25

    .line 937
    .line 938
    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 939
    .line 940
    .line 941
    goto :goto_19

    .line 942
    :cond_26
    :goto_1a
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 943
    .line 944
    .line 945
    goto :goto_19

    .line 946
    :cond_27
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    .line 947
    .line 948
    .line 949
    move-result v7

    .line 950
    if-nez v7, :cond_28

    .line 951
    .line 952
    sget-object v4, Lnc1;->l0:Lwo1;

    .line 953
    .line 954
    invoke-static {v3, v4}, Lfm;->y(Ljava/util/List;Ljava/util/Comparator;)Ljava/util/List;

    .line 955
    .line 956
    .line 957
    move-result-object v3

    .line 958
    invoke-static {v6, v3}, Lfm;->s(Ljava/lang/Iterable;Ljava/util/List;)Ljava/util/ArrayList;

    .line 959
    .line 960
    .line 961
    move-result-object v4

    .line 962
    :cond_28
    :goto_1b
    new-instance v3, Ljava/util/ArrayList;

    .line 963
    .line 964
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 965
    .line 966
    .line 967
    new-instance v6, Ljava/util/ArrayList;

    .line 968
    .line 969
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 970
    .line 971
    .line 972
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 973
    .line 974
    .line 975
    move-result v7

    .line 976
    const/4 v8, 0x0

    .line 977
    :goto_1c
    if-ge v8, v7, :cond_2d

    .line 978
    .line 979
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 980
    .line 981
    .line 982
    move-result-object v9

    .line 983
    add-int/lit8 v8, v8, 0x1

    .line 984
    .line 985
    move-object v10, v9

    .line 986
    check-cast v10, Lci;

    .line 987
    .line 988
    iget-object v10, v10, Lci;->b:Ljava/util/ArrayList;

    .line 989
    .line 990
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    .line 991
    .line 992
    .line 993
    move-result v11

    .line 994
    if-eqz v11, :cond_2a

    .line 995
    .line 996
    :cond_29
    move v15, v7

    .line 997
    move/from16 v16, v8

    .line 998
    .line 999
    goto :goto_1f

    .line 1000
    :cond_2a
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 1001
    .line 1002
    .line 1003
    move-result v11

    .line 1004
    const/4 v12, 0x0

    .line 1005
    :goto_1d
    if-ge v12, v11, :cond_29

    .line 1006
    .line 1007
    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1008
    .line 1009
    .line 1010
    move-result-object v13

    .line 1011
    add-int/lit8 v12, v12, 0x1

    .line 1012
    .line 1013
    check-cast v13, Lmc1;

    .line 1014
    .line 1015
    iget-object v13, v13, Lmc1;->g:Lyu0;

    .line 1016
    .line 1017
    if-nez v13, :cond_2b

    .line 1018
    .line 1019
    move v15, v7

    .line 1020
    move/from16 v16, v8

    .line 1021
    .line 1022
    const/4 v7, 0x0

    .line 1023
    goto :goto_1e

    .line 1024
    :cond_2b
    iget-wide v13, v13, Lyu0;->a:J

    .line 1025
    .line 1026
    move v15, v7

    .line 1027
    move/from16 v16, v8

    .line 1028
    .line 1029
    const-wide/16 v7, 0x3

    .line 1030
    .line 1031
    invoke-static {v13, v14, v7, v8}, Lyu0;->a(JJ)Z

    .line 1032
    .line 1033
    .line 1034
    move-result v7

    .line 1035
    :goto_1e
    if-eqz v7, :cond_2c

    .line 1036
    .line 1037
    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1038
    .line 1039
    .line 1040
    goto :goto_20

    .line 1041
    :cond_2c
    move v7, v15

    .line 1042
    move/from16 v8, v16

    .line 1043
    .line 1044
    goto :goto_1d

    .line 1045
    :goto_1f
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1046
    .line 1047
    .line 1048
    :goto_20
    move v7, v15

    .line 1049
    move/from16 v8, v16

    .line 1050
    .line 1051
    goto :goto_1c

    .line 1052
    :cond_2d
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1053
    .line 1054
    .line 1055
    move-result v7

    .line 1056
    if-nez v7, :cond_2e

    .line 1057
    .line 1058
    invoke-static {v3, v6}, Lfm;->s(Ljava/lang/Iterable;Ljava/util/List;)Ljava/util/ArrayList;

    .line 1059
    .line 1060
    .line 1061
    move-result-object v4

    .line 1062
    goto/16 :goto_26

    .line 1063
    .line 1064
    :cond_2e
    new-instance v3, Ljava/util/ArrayList;

    .line 1065
    .line 1066
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1067
    .line 1068
    .line 1069
    new-instance v6, Ljava/util/ArrayList;

    .line 1070
    .line 1071
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1072
    .line 1073
    .line 1074
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1075
    .line 1076
    .line 1077
    move-result v7

    .line 1078
    const/4 v8, 0x0

    .line 1079
    :goto_21
    if-ge v8, v7, :cond_33

    .line 1080
    .line 1081
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1082
    .line 1083
    .line 1084
    move-result-object v9

    .line 1085
    add-int/lit8 v8, v8, 0x1

    .line 1086
    .line 1087
    move-object v10, v9

    .line 1088
    check-cast v10, Lci;

    .line 1089
    .line 1090
    iget-object v10, v10, Lci;->b:Ljava/util/ArrayList;

    .line 1091
    .line 1092
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1093
    .line 1094
    .line 1095
    move-result v11

    .line 1096
    if-eqz v11, :cond_30

    .line 1097
    .line 1098
    :cond_2f
    move v15, v7

    .line 1099
    move/from16 v16, v8

    .line 1100
    .line 1101
    const-wide/16 v7, 0x1

    .line 1102
    .line 1103
    goto :goto_24

    .line 1104
    :cond_30
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 1105
    .line 1106
    .line 1107
    move-result v11

    .line 1108
    const/4 v12, 0x0

    .line 1109
    :goto_22
    if-ge v12, v11, :cond_2f

    .line 1110
    .line 1111
    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1112
    .line 1113
    .line 1114
    move-result-object v13

    .line 1115
    add-int/lit8 v12, v12, 0x1

    .line 1116
    .line 1117
    check-cast v13, Lmc1;

    .line 1118
    .line 1119
    iget-object v13, v13, Lmc1;->i:Lzu0;

    .line 1120
    .line 1121
    if-nez v13, :cond_31

    .line 1122
    .line 1123
    move v15, v7

    .line 1124
    move/from16 v16, v8

    .line 1125
    .line 1126
    const-wide/16 v7, 0x1

    .line 1127
    .line 1128
    const/4 v13, 0x0

    .line 1129
    goto :goto_23

    .line 1130
    :cond_31
    iget-wide v13, v13, Lzu0;->a:J

    .line 1131
    .line 1132
    move v15, v7

    .line 1133
    move/from16 v16, v8

    .line 1134
    .line 1135
    const-wide/16 v7, 0x1

    .line 1136
    .line 1137
    invoke-static {v13, v14, v7, v8}, Lzu0;->a(JJ)Z

    .line 1138
    .line 1139
    .line 1140
    move-result v13

    .line 1141
    :goto_23
    if-eqz v13, :cond_32

    .line 1142
    .line 1143
    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1144
    .line 1145
    .line 1146
    goto :goto_25

    .line 1147
    :cond_32
    move v7, v15

    .line 1148
    move/from16 v8, v16

    .line 1149
    .line 1150
    goto :goto_22

    .line 1151
    :goto_24
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1152
    .line 1153
    .line 1154
    :goto_25
    move v7, v15

    .line 1155
    move/from16 v8, v16

    .line 1156
    .line 1157
    goto :goto_21

    .line 1158
    :cond_33
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1159
    .line 1160
    .line 1161
    move-result v7

    .line 1162
    if-nez v7, :cond_34

    .line 1163
    .line 1164
    invoke-static {v3, v6}, Lfm;->s(Ljava/lang/Iterable;Ljava/util/List;)Ljava/util/ArrayList;

    .line 1165
    .line 1166
    .line 1167
    move-result-object v4

    .line 1168
    :cond_34
    :goto_26
    iput-object v4, v0, Lnc1;->b0:Ljava/util/ArrayList;

    .line 1169
    .line 1170
    new-instance v3, Ljava/util/ArrayList;

    .line 1171
    .line 1172
    invoke-static {v4}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 1173
    .line 1174
    .line 1175
    move-result v6

    .line 1176
    invoke-direct {v3, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 1177
    .line 1178
    .line 1179
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1180
    .line 1181
    .line 1182
    move-result v6

    .line 1183
    const/4 v7, 0x0

    .line 1184
    :goto_27
    if-ge v7, v6, :cond_35

    .line 1185
    .line 1186
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1187
    .line 1188
    .line 1189
    move-result-object v8

    .line 1190
    add-int/lit8 v7, v7, 0x1

    .line 1191
    .line 1192
    check-cast v8, Lci;

    .line 1193
    .line 1194
    iget v8, v8, Lci;->a:I

    .line 1195
    .line 1196
    new-instance v9, Loc1;

    .line 1197
    .line 1198
    invoke-direct {v9, v8}, Loc1;-><init>(I)V

    .line 1199
    .line 1200
    .line 1201
    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1202
    .line 1203
    .line 1204
    goto :goto_27

    .line 1205
    :cond_35
    invoke-static {v3}, Lfm;->E(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 1206
    .line 1207
    .line 1208
    iput-object v5, v0, Lnc1;->W:Ljava/util/LinkedHashMap;

    .line 1209
    .line 1210
    new-instance v3, Lt11;

    .line 1211
    .line 1212
    const/4 v4, 0x1

    .line 1213
    invoke-direct {v3, v4, v0}, Lt11;-><init>(ILjava/lang/Object;)V

    .line 1214
    .line 1215
    .line 1216
    invoke-static {v2, v3}, Lfm;->y(Ljava/util/List;Ljava/util/Comparator;)Ljava/util/List;

    .line 1217
    .line 1218
    .line 1219
    move-result-object v2

    .line 1220
    iput-object v2, v0, Lnc1;->X:Ljava/util/List;

    .line 1221
    .line 1222
    iput-object v1, v0, Lnc1;->Y:Ljava/util/LinkedHashMap;

    .line 1223
    .line 1224
    iget-object v1, v0, Lnc1;->b0:Ljava/util/ArrayList;

    .line 1225
    .line 1226
    new-instance v2, Ljava/util/ArrayList;

    .line 1227
    .line 1228
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1229
    .line 1230
    .line 1231
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 1232
    .line 1233
    .line 1234
    move-result v3

    .line 1235
    const/4 v9, 0x0

    .line 1236
    :goto_28
    if-ge v9, v3, :cond_36

    .line 1237
    .line 1238
    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1239
    .line 1240
    .line 1241
    move-result-object v4

    .line 1242
    add-int/lit8 v9, v9, 0x1

    .line 1243
    .line 1244
    check-cast v4, Lci;

    .line 1245
    .line 1246
    iget-object v4, v4, Lci;->b:Ljava/util/ArrayList;

    .line 1247
    .line 1248
    invoke-static {v4, v2}, Llm;->h(Ljava/lang/Iterable;Ljava/util/AbstractCollection;)V

    .line 1249
    .line 1250
    .line 1251
    goto :goto_28

    .line 1252
    :cond_36
    iput-object v2, v0, Lnc1;->c0:Ljava/util/ArrayList;

    .line 1253
    .line 1254
    new-instance v1, Luo0;

    .line 1255
    .line 1256
    invoke-direct {v1}, Luo0;-><init>()V

    .line 1257
    .line 1258
    .line 1259
    iget-object v2, v0, Lnc1;->V:Lbf;

    .line 1260
    .line 1261
    iget-object v2, v2, Lbf;->b:Ljava/util/List;

    .line 1262
    .line 1263
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 1264
    .line 1265
    .line 1266
    move-result-object v2

    .line 1267
    :goto_29
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 1268
    .line 1269
    .line 1270
    move-result v3

    .line 1271
    if-eqz v3, :cond_37

    .line 1272
    .line 1273
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1274
    .line 1275
    .line 1276
    move-result-object v3

    .line 1277
    check-cast v3, Lbi;

    .line 1278
    .line 1279
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1280
    .line 1281
    .line 1282
    goto :goto_29

    .line 1283
    :cond_37
    invoke-virtual {v1}, Luo0;->b()Luo0;

    .line 1284
    .line 1285
    .line 1286
    move-result-object v1

    .line 1287
    iput-object v1, v0, Lnc1;->Z:Luo0;

    .line 1288
    .line 1289
    return-void
.end method


# virtual methods
.method public final a(I)Lci;
    .locals 4

    .line 1
    iget-object p0, p0, Lnc1;->b0:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    :cond_0
    if-ge v1, v0, :cond_1

    .line 9
    .line 10
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    add-int/lit8 v1, v1, 0x1

    .line 15
    .line 16
    move-object v3, v2

    .line 17
    check-cast v3, Lci;

    .line 18
    .line 19
    iget v3, v3, Lci;->a:I

    .line 20
    .line 21
    if-ne v3, p1, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_1
    const/4 v2, 0x0

    .line 25
    :goto_0
    check-cast v2, Lci;

    .line 26
    .line 27
    return-object v2
.end method

.method public final b(I)Lbi;
    .locals 3

    .line 1
    iget-object p0, p0, Lnc1;->W:Ljava/util/LinkedHashMap;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    const/4 v1, 0x0

    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    move-object v2, v0

    .line 23
    check-cast v2, Ljava/util/Map$Entry;

    .line 24
    .line 25
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    check-cast v2, Lci;

    .line 30
    .line 31
    iget v2, v2, Lci;->a:I

    .line 32
    .line 33
    if-ne v2, p1, :cond_0

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_1
    move-object v0, v1

    .line 37
    :goto_0
    check-cast v0, Ljava/util/Map$Entry;

    .line 38
    .line 39
    if-eqz v0, :cond_2

    .line 40
    .line 41
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    check-cast p0, Lbi;

    .line 46
    .line 47
    return-object p0

    .line 48
    :cond_2
    return-object v1
.end method

.method public final close()V
    .locals 6

    .line 1
    iget-object p0, p0, Lnc1;->Z:Luo0;

    .line 2
    .line 3
    invoke-virtual {p0}, Luo0;->values()Ljava/util/Collection;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lwo0;

    .line 8
    .line 9
    invoke-virtual {p0}, Lwo0;->iterator()Ljava/util/Iterator;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_6

    .line 18
    .line 19
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    check-cast v0, Log0;

    .line 24
    .line 25
    instance-of v1, v0, Ljava/lang/AutoCloseable;

    .line 26
    .line 27
    if-eqz v1, :cond_1

    .line 28
    .line 29
    invoke-virtual {v0}, Log0;->close()V

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    instance-of v1, v0, Ljava/util/concurrent/ExecutorService;

    .line 34
    .line 35
    if-eqz v1, :cond_5

    .line 36
    .line 37
    check-cast v0, Ljava/util/concurrent/ExecutorService;

    .line 38
    .line 39
    invoke-static {}, Ljava/util/concurrent/ForkJoinPool;->commonPool()Ljava/util/concurrent/ForkJoinPool;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    if-ne v0, v1, :cond_2

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_2
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isTerminated()Z

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    if-nez v1, :cond_0

    .line 51
    .line 52
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 53
    .line 54
    .line 55
    const/4 v2, 0x0

    .line 56
    :cond_3
    :goto_1
    if-nez v1, :cond_4

    .line 57
    .line 58
    :try_start_0
    sget-object v3, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    .line 59
    .line 60
    const-wide/16 v4, 0x1

    .line 61
    .line 62
    invoke-interface {v0, v4, v5, v3}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    .line 63
    .line 64
    .line 65
    move-result v1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 66
    goto :goto_1

    .line 67
    :catch_0
    if-nez v2, :cond_3

    .line 68
    .line 69
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 70
    .line 71
    .line 72
    const/4 v2, 0x1

    .line 73
    goto :goto_1

    .line 74
    :cond_4
    if-eqz v2, :cond_0

    .line 75
    .line 76
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 81
    .line 82
    .line 83
    goto :goto_0

    .line 84
    :cond_5
    invoke-static {}, Lb5;->d()V

    .line 85
    .line 86
    .line 87
    :cond_6
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "StreamGraph("

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lnc1;->W:Ljava/util/LinkedHashMap;

    .line 9
    .line 10
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const/16 p0, 0x29

    .line 14
    .line 15
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0
.end method
