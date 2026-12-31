.class public final Lio/flutter/view/a;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ll50;


# instance fields
.field public final synthetic a:Lio/flutter/view/e;


# direct methods
.method public constructor <init>(Lio/flutter/view/e;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lio/flutter/view/a;->a:Lio/flutter/view/e;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a(Ljava/nio/ByteBuffer;[Ljava/lang/String;[Ljava/nio/ByteBuffer;)V
    .locals 17

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p3

    .line 4
    .line 5
    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 6
    .line 7
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 8
    .line 9
    .line 10
    array-length v2, v1

    .line 11
    const/4 v4, 0x0

    .line 12
    :goto_0
    if-ge v4, v2, :cond_0

    .line 13
    .line 14
    aget-object v5, v1, v4

    .line 15
    .line 16
    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 17
    .line 18
    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 19
    .line 20
    .line 21
    add-int/lit8 v4, v4, 0x1

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    move-object/from16 v4, p0

    .line 25
    .line 26
    iget-object v2, v4, Lio/flutter/view/a;->a:Lio/flutter/view/e;

    .line 27
    .line 28
    iget-object v4, v2, Lio/flutter/view/e;->g:Ljava/util/HashMap;

    .line 29
    .line 30
    iget-object v5, v2, Lio/flutter/view/e;->e:Liw0;

    .line 31
    .line 32
    iget-object v6, v2, Lio/flutter/view/e;->p:Ljava/util/ArrayList;

    .line 33
    .line 34
    new-instance v7, Ljava/util/ArrayList;

    .line 35
    .line 36
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 37
    .line 38
    .line 39
    :goto_1
    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 40
    .line 41
    .line 42
    move-result v8

    .line 43
    const/16 v9, 0x10

    .line 44
    .line 45
    const/4 v10, 0x1

    .line 46
    const/4 v11, -0x1

    .line 47
    const/4 v12, 0x0

    .line 48
    if-eqz v8, :cond_10

    .line 49
    .line 50
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 51
    .line 52
    .line 53
    move-result v8

    .line 54
    invoke-virtual {v2, v8}, Lio/flutter/view/e;->b(I)Lio/flutter/view/d;

    .line 55
    .line 56
    .line 57
    move-result-object v8

    .line 58
    iget-object v13, v8, Lio/flutter/view/d;->X:Ljava/util/ArrayList;

    .line 59
    .line 60
    iget-object v14, v8, Lio/flutter/view/d;->a:Lio/flutter/view/e;

    .line 61
    .line 62
    iput-boolean v10, v8, Lio/flutter/view/d;->H:Z

    .line 63
    .line 64
    iget-object v15, v8, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 65
    .line 66
    iput-object v15, v8, Lio/flutter/view/d;->N:Ljava/lang/String;

    .line 67
    .line 68
    iget-object v15, v8, Lio/flutter/view/d;->p:Ljava/lang/String;

    .line 69
    .line 70
    iput-object v15, v8, Lio/flutter/view/d;->O:Ljava/lang/String;

    .line 71
    .line 72
    move-object/from16 p0, v4

    .line 73
    .line 74
    const/4 v15, 0x0

    .line 75
    iget-wide v3, v8, Lio/flutter/view/d;->c:J

    .line 76
    .line 77
    iput-wide v3, v8, Lio/flutter/view/d;->I:J

    .line 78
    .line 79
    iget v3, v8, Lio/flutter/view/d;->d:I

    .line 80
    .line 81
    iput v3, v8, Lio/flutter/view/d;->J:I

    .line 82
    .line 83
    iget v3, v8, Lio/flutter/view/d;->g:I

    .line 84
    .line 85
    iput v3, v8, Lio/flutter/view/d;->K:I

    .line 86
    .line 87
    iget v3, v8, Lio/flutter/view/d;->h:I

    .line 88
    .line 89
    iput v3, v8, Lio/flutter/view/d;->L:I

    .line 90
    .line 91
    iget v3, v8, Lio/flutter/view/d;->l:F

    .line 92
    .line 93
    iput v3, v8, Lio/flutter/view/d;->M:F

    .line 94
    .line 95
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    .line 96
    .line 97
    .line 98
    move-result-wide v3

    .line 99
    iput-wide v3, v8, Lio/flutter/view/d;->c:J

    .line 100
    .line 101
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 102
    .line 103
    .line 104
    move-result v3

    .line 105
    iput v3, v8, Lio/flutter/view/d;->d:I

    .line 106
    .line 107
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 108
    .line 109
    .line 110
    move-result v3

    .line 111
    iput v3, v8, Lio/flutter/view/d;->e:I

    .line 112
    .line 113
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 114
    .line 115
    .line 116
    move-result v3

    .line 117
    iput v3, v8, Lio/flutter/view/d;->f:I

    .line 118
    .line 119
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 120
    .line 121
    .line 122
    move-result v3

    .line 123
    iput v3, v8, Lio/flutter/view/d;->g:I

    .line 124
    .line 125
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 126
    .line 127
    .line 128
    move-result v3

    .line 129
    iput v3, v8, Lio/flutter/view/d;->h:I

    .line 130
    .line 131
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 132
    .line 133
    .line 134
    move-result v3

    .line 135
    iput v3, v8, Lio/flutter/view/d;->i:I

    .line 136
    .line 137
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 138
    .line 139
    .line 140
    move-result v3

    .line 141
    iput v3, v8, Lio/flutter/view/d;->j:I

    .line 142
    .line 143
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 144
    .line 145
    .line 146
    move-result v3

    .line 147
    iput v3, v8, Lio/flutter/view/d;->k:I

    .line 148
    .line 149
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 150
    .line 151
    .line 152
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    .line 153
    .line 154
    .line 155
    move-result v3

    .line 156
    iput v3, v8, Lio/flutter/view/d;->l:F

    .line 157
    .line 158
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    .line 159
    .line 160
    .line 161
    move-result v3

    .line 162
    iput v3, v8, Lio/flutter/view/d;->m:F

    .line 163
    .line 164
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    .line 165
    .line 166
    .line 167
    move-result v3

    .line 168
    iput v3, v8, Lio/flutter/view/d;->n:F

    .line 169
    .line 170
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 171
    .line 172
    .line 173
    move-result v3

    .line 174
    iput v3, v8, Lio/flutter/view/d;->E:I

    .line 175
    .line 176
    invoke-static/range {p1 .. p2}, Lio/flutter/view/e;->c(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    .line 177
    .line 178
    .line 179
    move-result-object v3

    .line 180
    iput-object v3, v8, Lio/flutter/view/d;->o:Ljava/lang/String;

    .line 181
    .line 182
    invoke-static/range {p1 .. p2}, Lio/flutter/view/e;->c(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v3

    .line 186
    iput-object v3, v8, Lio/flutter/view/d;->p:Ljava/lang/String;

    .line 187
    .line 188
    invoke-static {v0, v1}, Lio/flutter/view/d;->d(Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljava/util/ArrayList;

    .line 189
    .line 190
    .line 191
    move-result-object v3

    .line 192
    iput-object v3, v8, Lio/flutter/view/d;->q:Ljava/util/ArrayList;

    .line 193
    .line 194
    invoke-static/range {p1 .. p2}, Lio/flutter/view/e;->c(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object v3

    .line 198
    iput-object v3, v8, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 199
    .line 200
    invoke-static {v0, v1}, Lio/flutter/view/d;->d(Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljava/util/ArrayList;

    .line 201
    .line 202
    .line 203
    move-result-object v3

    .line 204
    iput-object v3, v8, Lio/flutter/view/d;->s:Ljava/util/ArrayList;

    .line 205
    .line 206
    invoke-static/range {p1 .. p2}, Lio/flutter/view/e;->c(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    .line 207
    .line 208
    .line 209
    move-result-object v3

    .line 210
    iput-object v3, v8, Lio/flutter/view/d;->t:Ljava/lang/String;

    .line 211
    .line 212
    invoke-static {v0, v1}, Lio/flutter/view/d;->d(Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljava/util/ArrayList;

    .line 213
    .line 214
    .line 215
    move-result-object v3

    .line 216
    iput-object v3, v8, Lio/flutter/view/d;->u:Ljava/util/ArrayList;

    .line 217
    .line 218
    invoke-static/range {p1 .. p2}, Lio/flutter/view/e;->c(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    .line 219
    .line 220
    .line 221
    move-result-object v3

    .line 222
    iput-object v3, v8, Lio/flutter/view/d;->v:Ljava/lang/String;

    .line 223
    .line 224
    invoke-static {v0, v1}, Lio/flutter/view/d;->d(Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljava/util/ArrayList;

    .line 225
    .line 226
    .line 227
    move-result-object v3

    .line 228
    iput-object v3, v8, Lio/flutter/view/d;->w:Ljava/util/ArrayList;

    .line 229
    .line 230
    invoke-static/range {p1 .. p2}, Lio/flutter/view/e;->c(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    move-result-object v3

    .line 234
    iput-object v3, v8, Lio/flutter/view/d;->x:Ljava/lang/String;

    .line 235
    .line 236
    invoke-static {v0, v1}, Lio/flutter/view/d;->d(Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljava/util/ArrayList;

    .line 237
    .line 238
    .line 239
    move-result-object v3

    .line 240
    iput-object v3, v8, Lio/flutter/view/d;->y:Ljava/util/ArrayList;

    .line 241
    .line 242
    invoke-static/range {p1 .. p2}, Lio/flutter/view/e;->c(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    .line 243
    .line 244
    .line 245
    move-result-object v3

    .line 246
    iput-object v3, v8, Lio/flutter/view/d;->z:Ljava/lang/String;

    .line 247
    .line 248
    invoke-static/range {p1 .. p2}, Lio/flutter/view/e;->c(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    .line 249
    .line 250
    .line 251
    move-result-object v3

    .line 252
    iput-object v3, v8, Lio/flutter/view/d;->A:Ljava/lang/String;

    .line 253
    .line 254
    invoke-static/range {p1 .. p2}, Lio/flutter/view/e;->c(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    .line 255
    .line 256
    .line 257
    move-result-object v3

    .line 258
    iput-object v3, v8, Lio/flutter/view/d;->B:Ljava/lang/String;

    .line 259
    .line 260
    invoke-static/range {p1 .. p2}, Lio/flutter/view/e;->c(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    .line 261
    .line 262
    .line 263
    move-result-object v3

    .line 264
    iput-object v3, v8, Lio/flutter/view/d;->C:Ljava/lang/String;

    .line 265
    .line 266
    invoke-static/range {p1 .. p2}, Lio/flutter/view/e;->c(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;

    .line 267
    .line 268
    .line 269
    move-result-object v3

    .line 270
    iput-object v3, v8, Lio/flutter/view/d;->D:Ljava/lang/String;

    .line 271
    .line 272
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 273
    .line 274
    .line 275
    move-result v3

    .line 276
    iput v3, v8, Lio/flutter/view/d;->F:I

    .line 277
    .line 278
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 279
    .line 280
    .line 281
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    .line 282
    .line 283
    .line 284
    move-result v3

    .line 285
    iput v3, v8, Lio/flutter/view/d;->P:F

    .line 286
    .line 287
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    .line 288
    .line 289
    .line 290
    move-result v3

    .line 291
    iput v3, v8, Lio/flutter/view/d;->Q:F

    .line 292
    .line 293
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    .line 294
    .line 295
    .line 296
    move-result v3

    .line 297
    iput v3, v8, Lio/flutter/view/d;->R:F

    .line 298
    .line 299
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    .line 300
    .line 301
    .line 302
    move-result v3

    .line 303
    iput v3, v8, Lio/flutter/view/d;->S:F

    .line 304
    .line 305
    iget-object v3, v8, Lio/flutter/view/d;->T:[F

    .line 306
    .line 307
    if-nez v3, :cond_1

    .line 308
    .line 309
    new-array v3, v9, [F

    .line 310
    .line 311
    :cond_1
    move v4, v15

    .line 312
    :goto_2
    if-ge v4, v9, :cond_2

    .line 313
    .line 314
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    .line 315
    .line 316
    .line 317
    move-result v16

    .line 318
    aput v16, v3, v4

    .line 319
    .line 320
    add-int/lit8 v4, v4, 0x1

    .line 321
    .line 322
    goto :goto_2

    .line 323
    :cond_2
    iput-object v3, v8, Lio/flutter/view/d;->T:[F

    .line 324
    .line 325
    iget-object v3, v8, Lio/flutter/view/d;->U:[F

    .line 326
    .line 327
    if-nez v3, :cond_3

    .line 328
    .line 329
    new-array v3, v9, [F

    .line 330
    .line 331
    :cond_3
    move v4, v15

    .line 332
    :goto_3
    if-ge v4, v9, :cond_4

    .line 333
    .line 334
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    .line 335
    .line 336
    .line 337
    move-result v16

    .line 338
    aput v16, v3, v4

    .line 339
    .line 340
    add-int/lit8 v4, v4, 0x1

    .line 341
    .line 342
    goto :goto_3

    .line 343
    :cond_4
    iput-object v3, v8, Lio/flutter/view/d;->U:[F

    .line 344
    .line 345
    iput-boolean v10, v8, Lio/flutter/view/d;->b0:Z

    .line 346
    .line 347
    iput-boolean v10, v8, Lio/flutter/view/d;->d0:Z

    .line 348
    .line 349
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 350
    .line 351
    .line 352
    move-result v3

    .line 353
    iget-object v4, v8, Lio/flutter/view/d;->W:Ljava/util/ArrayList;

    .line 354
    .line 355
    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    .line 356
    .line 357
    .line 358
    move v9, v15

    .line 359
    :goto_4
    if-ge v9, v3, :cond_5

    .line 360
    .line 361
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 362
    .line 363
    .line 364
    move-result v10

    .line 365
    invoke-virtual {v14, v10}, Lio/flutter/view/e;->b(I)Lio/flutter/view/d;

    .line 366
    .line 367
    .line 368
    move-result-object v10

    .line 369
    iput-object v8, v10, Lio/flutter/view/d;->V:Lio/flutter/view/d;

    .line 370
    .line 371
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 372
    .line 373
    .line 374
    add-int/lit8 v9, v9, 0x1

    .line 375
    .line 376
    goto :goto_4

    .line 377
    :cond_5
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 378
    .line 379
    .line 380
    move-result v3

    .line 381
    invoke-virtual {v13}, Ljava/util/ArrayList;->clear()V

    .line 382
    .line 383
    .line 384
    move v4, v15

    .line 385
    :goto_5
    if-ge v4, v3, :cond_6

    .line 386
    .line 387
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 388
    .line 389
    .line 390
    move-result v9

    .line 391
    invoke-virtual {v14, v9}, Lio/flutter/view/e;->b(I)Lio/flutter/view/d;

    .line 392
    .line 393
    .line 394
    move-result-object v9

    .line 395
    iput-object v8, v9, Lio/flutter/view/d;->V:Lio/flutter/view/d;

    .line 396
    .line 397
    invoke-virtual {v13, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 398
    .line 399
    .line 400
    add-int/lit8 v4, v4, 0x1

    .line 401
    .line 402
    goto :goto_5

    .line 403
    :cond_6
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 404
    .line 405
    .line 406
    move-result v3

    .line 407
    if-nez v3, :cond_7

    .line 408
    .line 409
    iput-object v12, v8, Lio/flutter/view/d;->Y:Ljava/util/ArrayList;

    .line 410
    .line 411
    goto :goto_9

    .line 412
    :cond_7
    iget-object v4, v8, Lio/flutter/view/d;->Y:Ljava/util/ArrayList;

    .line 413
    .line 414
    if-nez v4, :cond_8

    .line 415
    .line 416
    new-instance v4, Ljava/util/ArrayList;

    .line 417
    .line 418
    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 419
    .line 420
    .line 421
    iput-object v4, v8, Lio/flutter/view/d;->Y:Ljava/util/ArrayList;

    .line 422
    .line 423
    goto :goto_6

    .line 424
    :cond_8
    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    .line 425
    .line 426
    .line 427
    :goto_6
    move v4, v15

    .line 428
    :goto_7
    if-ge v4, v3, :cond_b

    .line 429
    .line 430
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 431
    .line 432
    .line 433
    move-result v9

    .line 434
    invoke-virtual {v14, v9}, Lio/flutter/view/e;->a(I)Lp0;

    .line 435
    .line 436
    .line 437
    move-result-object v9

    .line 438
    iget v10, v9, Lp0;->c:I

    .line 439
    .line 440
    sget-object v12, Lj0;->TAP:Lj0;

    .line 441
    .line 442
    iget v12, v12, Lj0;->value:I

    .line 443
    .line 444
    if-ne v10, v12, :cond_9

    .line 445
    .line 446
    iput-object v9, v8, Lio/flutter/view/d;->Z:Lp0;

    .line 447
    .line 448
    goto :goto_8

    .line 449
    :cond_9
    sget-object v12, Lj0;->LONG_PRESS:Lj0;

    .line 450
    .line 451
    iget v12, v12, Lj0;->value:I

    .line 452
    .line 453
    if-ne v10, v12, :cond_a

    .line 454
    .line 455
    iput-object v9, v8, Lio/flutter/view/d;->a0:Lp0;

    .line 456
    .line 457
    goto :goto_8

    .line 458
    :cond_a
    iget-object v10, v8, Lio/flutter/view/d;->Y:Ljava/util/ArrayList;

    .line 459
    .line 460
    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 461
    .line 462
    .line 463
    :goto_8
    iget-object v10, v8, Lio/flutter/view/d;->Y:Ljava/util/ArrayList;

    .line 464
    .line 465
    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 466
    .line 467
    .line 468
    add-int/lit8 v4, v4, 0x1

    .line 469
    .line 470
    goto :goto_7

    .line 471
    :cond_b
    :goto_9
    sget-object v3, Lio/flutter/view/c;->IS_HIDDEN:Lio/flutter/view/c;

    .line 472
    .line 473
    invoke-virtual {v8, v3}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 474
    .line 475
    .line 476
    move-result v3

    .line 477
    if-eqz v3, :cond_d

    .line 478
    .line 479
    :cond_c
    :goto_a
    move-object/from16 v4, p0

    .line 480
    .line 481
    goto/16 :goto_1

    .line 482
    .line 483
    :cond_d
    sget-object v3, Lio/flutter/view/c;->IS_FOCUSED:Lio/flutter/view/c;

    .line 484
    .line 485
    invoke-virtual {v8, v3}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 486
    .line 487
    .line 488
    move-result v3

    .line 489
    if-eqz v3, :cond_e

    .line 490
    .line 491
    iput-object v8, v2, Lio/flutter/view/e;->m:Lio/flutter/view/d;

    .line 492
    .line 493
    :cond_e
    iget-boolean v3, v8, Lio/flutter/view/d;->H:Z

    .line 494
    .line 495
    if-eqz v3, :cond_f

    .line 496
    .line 497
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 498
    .line 499
    .line 500
    :cond_f
    iget v3, v8, Lio/flutter/view/d;->i:I

    .line 501
    .line 502
    if-eq v3, v11, :cond_c

    .line 503
    .line 504
    invoke-interface {v5, v3}, Liw0;->c(I)Z

    .line 505
    .line 506
    .line 507
    move-result v3

    .line 508
    if-nez v3, :cond_c

    .line 509
    .line 510
    iget v3, v8, Lio/flutter/view/d;->i:I

    .line 511
    .line 512
    invoke-interface {v5, v3}, Liw0;->d(I)V

    .line 513
    .line 514
    .line 515
    goto :goto_a

    .line 516
    :cond_10
    move-object/from16 p0, v4

    .line 517
    .line 518
    const/4 v15, 0x0

    .line 519
    new-instance v0, Ljava/util/HashSet;

    .line 520
    .line 521
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 522
    .line 523
    .line 524
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 525
    .line 526
    .line 527
    move-result-object v1

    .line 528
    move-object/from16 v3, p0

    .line 529
    .line 530
    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 531
    .line 532
    .line 533
    move-result-object v1

    .line 534
    check-cast v1, Lio/flutter/view/d;

    .line 535
    .line 536
    new-instance v4, Ljava/util/ArrayList;

    .line 537
    .line 538
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 539
    .line 540
    .line 541
    if-eqz v1, :cond_11

    .line 542
    .line 543
    new-array v8, v9, [F

    .line 544
    .line 545
    invoke-static {v8, v15}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 546
    .line 547
    .line 548
    invoke-virtual {v1, v8, v0, v15, v15}, Lio/flutter/view/d;->l([FLjava/util/HashSet;ZZ)V

    .line 549
    .line 550
    .line 551
    invoke-virtual {v1, v4}, Lio/flutter/view/d;->a(Ljava/util/ArrayList;)V

    .line 552
    .line 553
    .line 554
    :cond_11
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 555
    .line 556
    .line 557
    move-result v1

    .line 558
    move-object v13, v12

    .line 559
    const/4 v8, 0x0

    .line 560
    :cond_12
    :goto_b
    if-ge v8, v1, :cond_13

    .line 561
    .line 562
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 563
    .line 564
    .line 565
    move-result-object v14

    .line 566
    add-int/lit8 v8, v8, 0x1

    .line 567
    .line 568
    check-cast v14, Lio/flutter/view/d;

    .line 569
    .line 570
    iget v15, v14, Lio/flutter/view/d;->b:I

    .line 571
    .line 572
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 573
    .line 574
    .line 575
    move-result-object v15

    .line 576
    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 577
    .line 578
    .line 579
    move-result v15

    .line 580
    if-nez v15, :cond_12

    .line 581
    .line 582
    move-object v13, v14

    .line 583
    goto :goto_b

    .line 584
    :cond_13
    if-nez v13, :cond_14

    .line 585
    .line 586
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 587
    .line 588
    .line 589
    move-result v1

    .line 590
    if-nez v1, :cond_14

    .line 591
    .line 592
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 593
    .line 594
    .line 595
    move-result v1

    .line 596
    sub-int/2addr v1, v10

    .line 597
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 598
    .line 599
    .line 600
    move-result-object v1

    .line 601
    move-object v13, v1

    .line 602
    check-cast v13, Lio/flutter/view/d;

    .line 603
    .line 604
    :cond_14
    if-eqz v13, :cond_18

    .line 605
    .line 606
    iget v1, v13, Lio/flutter/view/d;->b:I

    .line 607
    .line 608
    iget v8, v2, Lio/flutter/view/e;->q:I

    .line 609
    .line 610
    if-ne v1, v8, :cond_15

    .line 611
    .line 612
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 613
    .line 614
    .line 615
    move-result v1

    .line 616
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 617
    .line 618
    .line 619
    move-result v8

    .line 620
    if-eq v1, v8, :cond_18

    .line 621
    .line 622
    :cond_15
    iget v1, v13, Lio/flutter/view/d;->b:I

    .line 623
    .line 624
    iput v1, v2, Lio/flutter/view/e;->q:I

    .line 625
    .line 626
    invoke-virtual {v13}, Lio/flutter/view/d;->c()Ljava/lang/String;

    .line 627
    .line 628
    .line 629
    move-result-object v1

    .line 630
    if-nez v1, :cond_16

    .line 631
    .line 632
    const-string v1, " "

    .line 633
    .line 634
    :cond_16
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 635
    .line 636
    const/16 v14, 0x1c

    .line 637
    .line 638
    if-lt v8, v14, :cond_17

    .line 639
    .line 640
    iget-object v8, v2, Lio/flutter/view/e;->a:Landroid/view/View;

    .line 641
    .line 642
    invoke-static {v8, v1}, Lf0;->t(Landroid/view/View;Ljava/lang/String;)V

    .line 643
    .line 644
    .line 645
    goto :goto_c

    .line 646
    :cond_17
    iget v8, v13, Lio/flutter/view/d;->b:I

    .line 647
    .line 648
    const/16 v13, 0x20

    .line 649
    .line 650
    invoke-virtual {v2, v8, v13}, Lio/flutter/view/e;->d(II)Landroid/view/accessibility/AccessibilityEvent;

    .line 651
    .line 652
    .line 653
    move-result-object v8

    .line 654
    invoke-virtual {v8}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    .line 655
    .line 656
    .line 657
    move-result-object v13

    .line 658
    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 659
    .line 660
    .line 661
    invoke-virtual {v2, v8}, Lio/flutter/view/e;->h(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 662
    .line 663
    .line 664
    :cond_18
    :goto_c
    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    .line 665
    .line 666
    .line 667
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 668
    .line 669
    .line 670
    move-result v1

    .line 671
    const/4 v15, 0x0

    .line 672
    :goto_d
    if-ge v15, v1, :cond_19

    .line 673
    .line 674
    invoke-virtual {v4, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 675
    .line 676
    .line 677
    move-result-object v8

    .line 678
    add-int/lit8 v15, v15, 0x1

    .line 679
    .line 680
    check-cast v8, Lio/flutter/view/d;

    .line 681
    .line 682
    iget v8, v8, Lio/flutter/view/d;->b:I

    .line 683
    .line 684
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 685
    .line 686
    .line 687
    move-result-object v8

    .line 688
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 689
    .line 690
    .line 691
    goto :goto_d

    .line 692
    :cond_19
    invoke-virtual {v3}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 693
    .line 694
    .line 695
    move-result-object v1

    .line 696
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 697
    .line 698
    .line 699
    move-result-object v1

    .line 700
    :cond_1a
    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 701
    .line 702
    .line 703
    move-result v3

    .line 704
    if-eqz v3, :cond_20

    .line 705
    .line 706
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 707
    .line 708
    .line 709
    move-result-object v3

    .line 710
    check-cast v3, Ljava/util/Map$Entry;

    .line 711
    .line 712
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 713
    .line 714
    .line 715
    move-result-object v3

    .line 716
    check-cast v3, Lio/flutter/view/d;

    .line 717
    .line 718
    invoke-virtual {v0, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 719
    .line 720
    .line 721
    move-result v4

    .line 722
    if-nez v4, :cond_1a

    .line 723
    .line 724
    iput-object v12, v3, Lio/flutter/view/d;->V:Lio/flutter/view/d;

    .line 725
    .line 726
    iget v4, v3, Lio/flutter/view/d;->i:I

    .line 727
    .line 728
    const/high16 v6, 0x10000

    .line 729
    .line 730
    if-eq v4, v11, :cond_1b

    .line 731
    .line 732
    iget-object v4, v2, Lio/flutter/view/e;->j:Ljava/lang/Integer;

    .line 733
    .line 734
    if-eqz v4, :cond_1b

    .line 735
    .line 736
    iget-object v8, v2, Lio/flutter/view/e;->d:Lio/flutter/view/AccessibilityViewEmbedder;

    .line 737
    .line 738
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 739
    .line 740
    .line 741
    move-result v4

    .line 742
    invoke-virtual {v8, v4}, Lio/flutter/view/AccessibilityViewEmbedder;->platformViewOfNode(I)Landroid/view/View;

    .line 743
    .line 744
    .line 745
    move-result-object v4

    .line 746
    iget v8, v3, Lio/flutter/view/d;->i:I

    .line 747
    .line 748
    invoke-interface {v5, v8}, Liw0;->d(I)V

    .line 749
    .line 750
    .line 751
    if-nez v4, :cond_1b

    .line 752
    .line 753
    iget-object v4, v2, Lio/flutter/view/e;->j:Ljava/lang/Integer;

    .line 754
    .line 755
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 756
    .line 757
    .line 758
    move-result v4

    .line 759
    invoke-virtual {v2, v4, v6}, Lio/flutter/view/e;->g(II)V

    .line 760
    .line 761
    .line 762
    iput-object v12, v2, Lio/flutter/view/e;->j:Ljava/lang/Integer;

    .line 763
    .line 764
    :cond_1b
    iget v4, v3, Lio/flutter/view/d;->i:I

    .line 765
    .line 766
    if-eq v4, v11, :cond_1c

    .line 767
    .line 768
    invoke-interface {v5, v4}, Liw0;->d(I)V

    .line 769
    .line 770
    .line 771
    :cond_1c
    iget-object v4, v2, Lio/flutter/view/e;->i:Lio/flutter/view/d;

    .line 772
    .line 773
    if-ne v4, v3, :cond_1d

    .line 774
    .line 775
    iget v4, v4, Lio/flutter/view/d;->b:I

    .line 776
    .line 777
    invoke-virtual {v2, v4, v6}, Lio/flutter/view/e;->g(II)V

    .line 778
    .line 779
    .line 780
    iput-object v12, v2, Lio/flutter/view/e;->i:Lio/flutter/view/d;

    .line 781
    .line 782
    :cond_1d
    iget-object v4, v2, Lio/flutter/view/e;->m:Lio/flutter/view/d;

    .line 783
    .line 784
    if-ne v4, v3, :cond_1e

    .line 785
    .line 786
    iput-object v12, v2, Lio/flutter/view/e;->m:Lio/flutter/view/d;

    .line 787
    .line 788
    :cond_1e
    iget-object v4, v2, Lio/flutter/view/e;->o:Lio/flutter/view/d;

    .line 789
    .line 790
    if-ne v4, v3, :cond_1f

    .line 791
    .line 792
    iput-object v12, v2, Lio/flutter/view/e;->o:Lio/flutter/view/d;

    .line 793
    .line 794
    :cond_1f
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 795
    .line 796
    .line 797
    goto :goto_e

    .line 798
    :cond_20
    const/4 v15, 0x0

    .line 799
    invoke-virtual {v2, v15, v10}, Lio/flutter/view/e;->i(II)V

    .line 800
    .line 801
    .line 802
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 803
    .line 804
    .line 805
    move-result v0

    .line 806
    move v1, v15

    .line 807
    :goto_f
    if-ge v1, v0, :cond_46

    .line 808
    .line 809
    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 810
    .line 811
    .line 812
    move-result-object v3

    .line 813
    add-int/lit8 v1, v1, 0x1

    .line 814
    .line 815
    check-cast v3, Lio/flutter/view/d;

    .line 816
    .line 817
    iget v4, v3, Lio/flutter/view/d;->l:F

    .line 818
    .line 819
    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    .line 820
    .line 821
    .line 822
    move-result v4

    .line 823
    if-nez v4, :cond_2c

    .line 824
    .line 825
    iget v4, v3, Lio/flutter/view/d;->M:F

    .line 826
    .line 827
    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    .line 828
    .line 829
    .line 830
    move-result v4

    .line 831
    if-nez v4, :cond_2c

    .line 832
    .line 833
    iget v4, v3, Lio/flutter/view/d;->M:F

    .line 834
    .line 835
    iget v5, v3, Lio/flutter/view/d;->l:F

    .line 836
    .line 837
    cmpl-float v4, v4, v5

    .line 838
    .line 839
    if-eqz v4, :cond_2c

    .line 840
    .line 841
    iget v4, v3, Lio/flutter/view/d;->b:I

    .line 842
    .line 843
    const/16 v5, 0x1000

    .line 844
    .line 845
    invoke-virtual {v2, v4, v5}, Lio/flutter/view/e;->d(II)Landroid/view/accessibility/AccessibilityEvent;

    .line 846
    .line 847
    .line 848
    move-result-object v4

    .line 849
    iget v5, v3, Lio/flutter/view/d;->l:F

    .line 850
    .line 851
    iget v6, v3, Lio/flutter/view/d;->m:F

    .line 852
    .line 853
    invoke-static {v6}, Ljava/lang/Float;->isInfinite(F)Z

    .line 854
    .line 855
    .line 856
    move-result v8

    .line 857
    const v11, 0x47c35000    # 100000.0f

    .line 858
    .line 859
    .line 860
    if-eqz v8, :cond_22

    .line 861
    .line 862
    const v6, 0x4788b800    # 70000.0f

    .line 863
    .line 864
    .line 865
    cmpl-float v8, v5, v6

    .line 866
    .line 867
    if-lez v8, :cond_21

    .line 868
    .line 869
    move v5, v6

    .line 870
    :cond_21
    move v6, v11

    .line 871
    :cond_22
    iget v8, v3, Lio/flutter/view/d;->n:F

    .line 872
    .line 873
    invoke-static {v8}, Ljava/lang/Float;->isInfinite(F)Z

    .line 874
    .line 875
    .line 876
    move-result v8

    .line 877
    if-eqz v8, :cond_24

    .line 878
    .line 879
    add-float/2addr v6, v11

    .line 880
    const v8, -0x38774800    # -70000.0f

    .line 881
    .line 882
    .line 883
    cmpg-float v13, v5, v8

    .line 884
    .line 885
    if-gez v13, :cond_23

    .line 886
    .line 887
    move v5, v8

    .line 888
    :cond_23
    add-float/2addr v5, v11

    .line 889
    goto :goto_10

    .line 890
    :cond_24
    iget v8, v3, Lio/flutter/view/d;->n:F

    .line 891
    .line 892
    sub-float/2addr v6, v8

    .line 893
    sub-float/2addr v5, v8

    .line 894
    :goto_10
    sget-object v8, Lj0;->SCROLL_UP:Lj0;

    .line 895
    .line 896
    iget v11, v3, Lio/flutter/view/d;->J:I

    .line 897
    .line 898
    iget v8, v8, Lj0;->value:I

    .line 899
    .line 900
    and-int/2addr v8, v11

    .line 901
    if-eqz v8, :cond_25

    .line 902
    .line 903
    goto :goto_11

    .line 904
    :cond_25
    sget-object v8, Lj0;->SCROLL_DOWN:Lj0;

    .line 905
    .line 906
    iget v8, v8, Lj0;->value:I

    .line 907
    .line 908
    and-int/2addr v8, v11

    .line 909
    if-eqz v8, :cond_26

    .line 910
    .line 911
    :goto_11
    float-to-int v5, v5

    .line 912
    invoke-virtual {v4, v5}, Landroid/view/accessibility/AccessibilityRecord;->setScrollY(I)V

    .line 913
    .line 914
    .line 915
    float-to-int v5, v6

    .line 916
    invoke-virtual {v4, v5}, Landroid/view/accessibility/AccessibilityRecord;->setMaxScrollY(I)V

    .line 917
    .line 918
    .line 919
    goto :goto_13

    .line 920
    :cond_26
    sget-object v8, Lj0;->SCROLL_LEFT:Lj0;

    .line 921
    .line 922
    iget v8, v8, Lj0;->value:I

    .line 923
    .line 924
    and-int/2addr v8, v11

    .line 925
    if-eqz v8, :cond_27

    .line 926
    .line 927
    goto :goto_12

    .line 928
    :cond_27
    sget-object v8, Lj0;->SCROLL_RIGHT:Lj0;

    .line 929
    .line 930
    iget v8, v8, Lj0;->value:I

    .line 931
    .line 932
    and-int/2addr v8, v11

    .line 933
    if-eqz v8, :cond_28

    .line 934
    .line 935
    :goto_12
    float-to-int v5, v5

    .line 936
    invoke-virtual {v4, v5}, Landroid/view/accessibility/AccessibilityRecord;->setScrollX(I)V

    .line 937
    .line 938
    .line 939
    float-to-int v5, v6

    .line 940
    invoke-virtual {v4, v5}, Landroid/view/accessibility/AccessibilityRecord;->setMaxScrollX(I)V

    .line 941
    .line 942
    .line 943
    :cond_28
    :goto_13
    iget v5, v3, Lio/flutter/view/d;->j:I

    .line 944
    .line 945
    if-lez v5, :cond_2b

    .line 946
    .line 947
    invoke-virtual {v4, v5}, Landroid/view/accessibility/AccessibilityRecord;->setItemCount(I)V

    .line 948
    .line 949
    .line 950
    iget v5, v3, Lio/flutter/view/d;->k:I

    .line 951
    .line 952
    invoke-virtual {v4, v5}, Landroid/view/accessibility/AccessibilityRecord;->setFromIndex(I)V

    .line 953
    .line 954
    .line 955
    iget-object v5, v3, Lio/flutter/view/d;->X:Ljava/util/ArrayList;

    .line 956
    .line 957
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 958
    .line 959
    .line 960
    move-result v6

    .line 961
    move v8, v15

    .line 962
    move v11, v8

    .line 963
    :cond_29
    :goto_14
    if-ge v11, v6, :cond_2a

    .line 964
    .line 965
    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 966
    .line 967
    .line 968
    move-result-object v13

    .line 969
    add-int/lit8 v11, v11, 0x1

    .line 970
    .line 971
    check-cast v13, Lio/flutter/view/d;

    .line 972
    .line 973
    sget-object v14, Lio/flutter/view/c;->IS_HIDDEN:Lio/flutter/view/c;

    .line 974
    .line 975
    invoke-virtual {v13, v14}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 976
    .line 977
    .line 978
    move-result v13

    .line 979
    if-nez v13, :cond_29

    .line 980
    .line 981
    add-int/lit8 v8, v8, 0x1

    .line 982
    .line 983
    goto :goto_14

    .line 984
    :cond_2a
    iget v5, v3, Lio/flutter/view/d;->k:I

    .line 985
    .line 986
    add-int/2addr v5, v8

    .line 987
    sub-int/2addr v5, v10

    .line 988
    invoke-virtual {v4, v5}, Landroid/view/accessibility/AccessibilityRecord;->setToIndex(I)V

    .line 989
    .line 990
    .line 991
    :cond_2b
    invoke-virtual {v2, v4}, Lio/flutter/view/e;->h(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 992
    .line 993
    .line 994
    :cond_2c
    sget-object v4, Lio/flutter/view/c;->IS_LIVE_REGION:Lio/flutter/view/c;

    .line 995
    .line 996
    invoke-virtual {v3, v4}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 997
    .line 998
    .line 999
    move-result v4

    .line 1000
    if-eqz v4, :cond_2f

    .line 1001
    .line 1002
    iget-object v4, v3, Lio/flutter/view/d;->p:Ljava/lang/String;

    .line 1003
    .line 1004
    if-nez v4, :cond_2d

    .line 1005
    .line 1006
    iget-object v5, v3, Lio/flutter/view/d;->O:Ljava/lang/String;

    .line 1007
    .line 1008
    if-nez v5, :cond_2d

    .line 1009
    .line 1010
    goto :goto_15

    .line 1011
    :cond_2d
    if-eqz v4, :cond_2e

    .line 1012
    .line 1013
    iget-object v5, v3, Lio/flutter/view/d;->O:Ljava/lang/String;

    .line 1014
    .line 1015
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1016
    .line 1017
    .line 1018
    move-result v4

    .line 1019
    if-nez v4, :cond_2f

    .line 1020
    .line 1021
    :cond_2e
    iget v4, v3, Lio/flutter/view/d;->b:I

    .line 1022
    .line 1023
    invoke-virtual {v2, v4, v10}, Lio/flutter/view/e;->i(II)V

    .line 1024
    .line 1025
    .line 1026
    :cond_2f
    :goto_15
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1027
    .line 1028
    const/16 v5, 0x24

    .line 1029
    .line 1030
    const/16 v6, 0x2000

    .line 1031
    .line 1032
    if-lt v4, v5, :cond_35

    .line 1033
    .line 1034
    iget-boolean v4, v3, Lio/flutter/view/d;->H:Z

    .line 1035
    .line 1036
    if-nez v4, :cond_30

    .line 1037
    .line 1038
    goto :goto_16

    .line 1039
    :cond_30
    sget-object v4, Lio/flutter/view/c;->IS_CHECKED:Lio/flutter/view/c;

    .line 1040
    .line 1041
    invoke-virtual {v3, v4}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1042
    .line 1043
    .line 1044
    move-result v5

    .line 1045
    invoke-virtual {v3, v4}, Lio/flutter/view/d;->f(Lio/flutter/view/c;)Z

    .line 1046
    .line 1047
    .line 1048
    move-result v4

    .line 1049
    if-ne v5, v4, :cond_31

    .line 1050
    .line 1051
    sget-object v4, Lio/flutter/view/c;->IS_CHECK_STATE_MIXED:Lio/flutter/view/c;

    .line 1052
    .line 1053
    invoke-virtual {v3, v4}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1054
    .line 1055
    .line 1056
    move-result v5

    .line 1057
    invoke-virtual {v3, v4}, Lio/flutter/view/d;->f(Lio/flutter/view/c;)Z

    .line 1058
    .line 1059
    .line 1060
    move-result v4

    .line 1061
    if-ne v5, v4, :cond_31

    .line 1062
    .line 1063
    sget-object v4, Lio/flutter/view/c;->IS_TOGGLED:Lio/flutter/view/c;

    .line 1064
    .line 1065
    invoke-virtual {v3, v4}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1066
    .line 1067
    .line 1068
    move-result v5

    .line 1069
    invoke-virtual {v3, v4}, Lio/flutter/view/d;->f(Lio/flutter/view/c;)Z

    .line 1070
    .line 1071
    .line 1072
    move-result v4

    .line 1073
    if-eq v5, v4, :cond_32

    .line 1074
    .line 1075
    :cond_31
    iget v4, v3, Lio/flutter/view/d;->b:I

    .line 1076
    .line 1077
    invoke-virtual {v2, v4, v6}, Lio/flutter/view/e;->i(II)V

    .line 1078
    .line 1079
    .line 1080
    :cond_32
    :goto_16
    iget-boolean v4, v3, Lio/flutter/view/d;->H:Z

    .line 1081
    .line 1082
    if-nez v4, :cond_33

    .line 1083
    .line 1084
    goto :goto_17

    .line 1085
    :cond_33
    sget-object v4, Lio/flutter/view/c;->IS_EXPANDED:Lio/flutter/view/c;

    .line 1086
    .line 1087
    invoke-virtual {v3, v4}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1088
    .line 1089
    .line 1090
    move-result v5

    .line 1091
    invoke-virtual {v3, v4}, Lio/flutter/view/d;->f(Lio/flutter/view/c;)Z

    .line 1092
    .line 1093
    .line 1094
    move-result v4

    .line 1095
    if-ne v5, v4, :cond_34

    .line 1096
    .line 1097
    sget-object v4, Lio/flutter/view/c;->HAS_EXPANDED_STATE:Lio/flutter/view/c;

    .line 1098
    .line 1099
    invoke-virtual {v3, v4}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1100
    .line 1101
    .line 1102
    move-result v5

    .line 1103
    invoke-virtual {v3, v4}, Lio/flutter/view/d;->f(Lio/flutter/view/c;)Z

    .line 1104
    .line 1105
    .line 1106
    move-result v4

    .line 1107
    if-eq v5, v4, :cond_35

    .line 1108
    .line 1109
    :cond_34
    iget v4, v3, Lio/flutter/view/d;->b:I

    .line 1110
    .line 1111
    const/16 v5, 0x4000

    .line 1112
    .line 1113
    invoke-virtual {v2, v4, v5}, Lio/flutter/view/e;->i(II)V

    .line 1114
    .line 1115
    .line 1116
    :cond_35
    :goto_17
    iget-object v4, v2, Lio/flutter/view/e;->i:Lio/flutter/view/d;

    .line 1117
    .line 1118
    if-eqz v4, :cond_36

    .line 1119
    .line 1120
    iget v4, v4, Lio/flutter/view/d;->b:I

    .line 1121
    .line 1122
    iget v5, v3, Lio/flutter/view/d;->b:I

    .line 1123
    .line 1124
    if-ne v4, v5, :cond_36

    .line 1125
    .line 1126
    sget-object v4, Lio/flutter/view/c;->IS_SELECTED:Lio/flutter/view/c;

    .line 1127
    .line 1128
    invoke-virtual {v3, v4}, Lio/flutter/view/d;->f(Lio/flutter/view/c;)Z

    .line 1129
    .line 1130
    .line 1131
    move-result v5

    .line 1132
    if-nez v5, :cond_36

    .line 1133
    .line 1134
    invoke-virtual {v3, v4}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1135
    .line 1136
    .line 1137
    move-result v4

    .line 1138
    if-eqz v4, :cond_36

    .line 1139
    .line 1140
    iget v4, v3, Lio/flutter/view/d;->b:I

    .line 1141
    .line 1142
    const/4 v5, 0x4

    .line 1143
    invoke-virtual {v2, v4, v5}, Lio/flutter/view/e;->d(II)Landroid/view/accessibility/AccessibilityEvent;

    .line 1144
    .line 1145
    .line 1146
    move-result-object v4

    .line 1147
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    .line 1148
    .line 1149
    .line 1150
    move-result-object v5

    .line 1151
    iget-object v8, v3, Lio/flutter/view/d;->p:Ljava/lang/String;

    .line 1152
    .line 1153
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1154
    .line 1155
    .line 1156
    invoke-virtual {v2, v4}, Lio/flutter/view/e;->h(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 1157
    .line 1158
    .line 1159
    :cond_36
    iget-object v4, v2, Lio/flutter/view/e;->m:Lio/flutter/view/d;

    .line 1160
    .line 1161
    if-eqz v4, :cond_38

    .line 1162
    .line 1163
    iget v5, v4, Lio/flutter/view/d;->b:I

    .line 1164
    .line 1165
    iget v8, v3, Lio/flutter/view/d;->b:I

    .line 1166
    .line 1167
    if-ne v5, v8, :cond_38

    .line 1168
    .line 1169
    iget-object v11, v2, Lio/flutter/view/e;->n:Lio/flutter/view/d;

    .line 1170
    .line 1171
    if-eqz v11, :cond_37

    .line 1172
    .line 1173
    iget v11, v11, Lio/flutter/view/d;->b:I

    .line 1174
    .line 1175
    if-eq v11, v5, :cond_38

    .line 1176
    .line 1177
    :cond_37
    iput-object v4, v2, Lio/flutter/view/e;->n:Lio/flutter/view/d;

    .line 1178
    .line 1179
    const/16 v4, 0x8

    .line 1180
    .line 1181
    invoke-virtual {v2, v8, v4}, Lio/flutter/view/e;->d(II)Landroid/view/accessibility/AccessibilityEvent;

    .line 1182
    .line 1183
    .line 1184
    move-result-object v4

    .line 1185
    invoke-virtual {v2, v4}, Lio/flutter/view/e;->h(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 1186
    .line 1187
    .line 1188
    goto :goto_18

    .line 1189
    :cond_38
    if-nez v4, :cond_39

    .line 1190
    .line 1191
    iput-object v12, v2, Lio/flutter/view/e;->n:Lio/flutter/view/d;

    .line 1192
    .line 1193
    :cond_39
    :goto_18
    iget-object v4, v2, Lio/flutter/view/e;->m:Lio/flutter/view/d;

    .line 1194
    .line 1195
    if-eqz v4, :cond_3a

    .line 1196
    .line 1197
    iget v4, v4, Lio/flutter/view/d;->b:I

    .line 1198
    .line 1199
    iget v5, v3, Lio/flutter/view/d;->b:I

    .line 1200
    .line 1201
    if-ne v4, v5, :cond_3a

    .line 1202
    .line 1203
    sget-object v4, Lio/flutter/view/c;->IS_TEXT_FIELD:Lio/flutter/view/c;

    .line 1204
    .line 1205
    invoke-virtual {v3, v4}, Lio/flutter/view/d;->f(Lio/flutter/view/c;)Z

    .line 1206
    .line 1207
    .line 1208
    move-result v5

    .line 1209
    if-eqz v5, :cond_3a

    .line 1210
    .line 1211
    invoke-virtual {v3, v4}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1212
    .line 1213
    .line 1214
    move-result v4

    .line 1215
    if-eqz v4, :cond_3a

    .line 1216
    .line 1217
    iget-object v4, v2, Lio/flutter/view/e;->i:Lio/flutter/view/d;

    .line 1218
    .line 1219
    if-eqz v4, :cond_3b

    .line 1220
    .line 1221
    iget v4, v4, Lio/flutter/view/d;->b:I

    .line 1222
    .line 1223
    iget-object v5, v2, Lio/flutter/view/e;->m:Lio/flutter/view/d;

    .line 1224
    .line 1225
    iget v5, v5, Lio/flutter/view/d;->b:I

    .line 1226
    .line 1227
    if-ne v4, v5, :cond_3a

    .line 1228
    .line 1229
    goto :goto_19

    .line 1230
    :cond_3a
    move/from16 v16, v10

    .line 1231
    .line 1232
    goto/16 :goto_20

    .line 1233
    .line 1234
    :cond_3b
    :goto_19
    iget-object v4, v3, Lio/flutter/view/d;->N:Ljava/lang/String;

    .line 1235
    .line 1236
    const-string v5, ""

    .line 1237
    .line 1238
    if-eqz v4, :cond_3c

    .line 1239
    .line 1240
    goto :goto_1a

    .line 1241
    :cond_3c
    move-object v4, v5

    .line 1242
    :goto_1a
    iget-object v8, v3, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 1243
    .line 1244
    if-eqz v8, :cond_3d

    .line 1245
    .line 1246
    move-object v5, v8

    .line 1247
    :cond_3d
    iget v8, v3, Lio/flutter/view/d;->b:I

    .line 1248
    .line 1249
    invoke-virtual {v2, v8, v9}, Lio/flutter/view/e;->d(II)Landroid/view/accessibility/AccessibilityEvent;

    .line 1250
    .line 1251
    .line 1252
    move-result-object v8

    .line 1253
    invoke-virtual {v8, v4}, Landroid/view/accessibility/AccessibilityRecord;->setBeforeText(Ljava/lang/CharSequence;)V

    .line 1254
    .line 1255
    .line 1256
    invoke-virtual {v8}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    .line 1257
    .line 1258
    .line 1259
    move-result-object v11

    .line 1260
    invoke-interface {v11, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1261
    .line 1262
    .line 1263
    move v11, v15

    .line 1264
    :goto_1b
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 1265
    .line 1266
    .line 1267
    move-result v13

    .line 1268
    if-ge v11, v13, :cond_3f

    .line 1269
    .line 1270
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 1271
    .line 1272
    .line 1273
    move-result v13

    .line 1274
    if-ge v11, v13, :cond_3f

    .line 1275
    .line 1276
    invoke-virtual {v4, v11}, Ljava/lang/String;->charAt(I)C

    .line 1277
    .line 1278
    .line 1279
    move-result v13

    .line 1280
    invoke-virtual {v5, v11}, Ljava/lang/String;->charAt(I)C

    .line 1281
    .line 1282
    .line 1283
    move-result v14

    .line 1284
    if-eq v13, v14, :cond_3e

    .line 1285
    .line 1286
    goto :goto_1c

    .line 1287
    :cond_3e
    add-int/lit8 v11, v11, 0x1

    .line 1288
    .line 1289
    goto :goto_1b

    .line 1290
    :cond_3f
    :goto_1c
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 1291
    .line 1292
    .line 1293
    move-result v13

    .line 1294
    if-lt v11, v13, :cond_40

    .line 1295
    .line 1296
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 1297
    .line 1298
    .line 1299
    move-result v13

    .line 1300
    if-lt v11, v13, :cond_40

    .line 1301
    .line 1302
    move/from16 v16, v10

    .line 1303
    .line 1304
    move-object v8, v12

    .line 1305
    goto :goto_1f

    .line 1306
    :cond_40
    invoke-virtual {v8, v11}, Landroid/view/accessibility/AccessibilityRecord;->setFromIndex(I)V

    .line 1307
    .line 1308
    .line 1309
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 1310
    .line 1311
    .line 1312
    move-result v13

    .line 1313
    sub-int/2addr v13, v10

    .line 1314
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 1315
    .line 1316
    .line 1317
    move-result v14

    .line 1318
    sub-int/2addr v14, v10

    .line 1319
    :goto_1d
    if-lt v13, v11, :cond_42

    .line 1320
    .line 1321
    if-lt v14, v11, :cond_42

    .line 1322
    .line 1323
    invoke-virtual {v4, v13}, Ljava/lang/String;->charAt(I)C

    .line 1324
    .line 1325
    .line 1326
    move-result v9

    .line 1327
    move/from16 v16, v10

    .line 1328
    .line 1329
    invoke-virtual {v5, v14}, Ljava/lang/String;->charAt(I)C

    .line 1330
    .line 1331
    .line 1332
    move-result v10

    .line 1333
    if-eq v9, v10, :cond_41

    .line 1334
    .line 1335
    goto :goto_1e

    .line 1336
    :cond_41
    add-int/lit8 v13, v13, -0x1

    .line 1337
    .line 1338
    add-int/lit8 v14, v14, -0x1

    .line 1339
    .line 1340
    move/from16 v10, v16

    .line 1341
    .line 1342
    const/16 v9, 0x10

    .line 1343
    .line 1344
    goto :goto_1d

    .line 1345
    :cond_42
    move/from16 v16, v10

    .line 1346
    .line 1347
    :goto_1e
    sub-int/2addr v13, v11

    .line 1348
    add-int/lit8 v13, v13, 0x1

    .line 1349
    .line 1350
    invoke-virtual {v8, v13}, Landroid/view/accessibility/AccessibilityRecord;->setRemovedCount(I)V

    .line 1351
    .line 1352
    .line 1353
    sub-int/2addr v14, v11

    .line 1354
    add-int/lit8 v14, v14, 0x1

    .line 1355
    .line 1356
    invoke-virtual {v8, v14}, Landroid/view/accessibility/AccessibilityRecord;->setAddedCount(I)V

    .line 1357
    .line 1358
    .line 1359
    :goto_1f
    if-eqz v8, :cond_43

    .line 1360
    .line 1361
    invoke-virtual {v2, v8}, Lio/flutter/view/e;->h(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 1362
    .line 1363
    .line 1364
    :cond_43
    iget v4, v3, Lio/flutter/view/d;->K:I

    .line 1365
    .line 1366
    iget v8, v3, Lio/flutter/view/d;->g:I

    .line 1367
    .line 1368
    if-ne v4, v8, :cond_44

    .line 1369
    .line 1370
    iget v4, v3, Lio/flutter/view/d;->L:I

    .line 1371
    .line 1372
    iget v8, v3, Lio/flutter/view/d;->h:I

    .line 1373
    .line 1374
    if-eq v4, v8, :cond_45

    .line 1375
    .line 1376
    :cond_44
    iget v4, v3, Lio/flutter/view/d;->b:I

    .line 1377
    .line 1378
    invoke-virtual {v2, v4, v6}, Lio/flutter/view/e;->d(II)Landroid/view/accessibility/AccessibilityEvent;

    .line 1379
    .line 1380
    .line 1381
    move-result-object v4

    .line 1382
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    .line 1383
    .line 1384
    .line 1385
    move-result-object v6

    .line 1386
    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1387
    .line 1388
    .line 1389
    iget v6, v3, Lio/flutter/view/d;->g:I

    .line 1390
    .line 1391
    invoke-virtual {v4, v6}, Landroid/view/accessibility/AccessibilityRecord;->setFromIndex(I)V

    .line 1392
    .line 1393
    .line 1394
    iget v3, v3, Lio/flutter/view/d;->h:I

    .line 1395
    .line 1396
    invoke-virtual {v4, v3}, Landroid/view/accessibility/AccessibilityRecord;->setToIndex(I)V

    .line 1397
    .line 1398
    .line 1399
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 1400
    .line 1401
    .line 1402
    move-result v3

    .line 1403
    invoke-virtual {v4, v3}, Landroid/view/accessibility/AccessibilityRecord;->setItemCount(I)V

    .line 1404
    .line 1405
    .line 1406
    invoke-virtual {v2, v4}, Lio/flutter/view/e;->h(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 1407
    .line 1408
    .line 1409
    :cond_45
    :goto_20
    move/from16 v10, v16

    .line 1410
    .line 1411
    const/16 v9, 0x10

    .line 1412
    .line 1413
    goto/16 :goto_f

    .line 1414
    .line 1415
    :cond_46
    return-void
.end method
