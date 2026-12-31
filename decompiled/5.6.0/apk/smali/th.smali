.class public final Lth;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public Z:Lm01;

.field public a0:Lm01;

.field public b0:Lm01;

.field public c0:Lm01;

.field public d0:I

.field public synthetic e0:Ljava/lang/Object;

.field public final synthetic f0:Luh;

.field public final synthetic g0:Ljava/lang/String;

.field public final synthetic h0:Lo2;


# direct methods
.method public constructor <init>(Luh;Ljava/lang/String;Lo2;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lth;->f0:Luh;

    .line 2
    .line 3
    iput-object p2, p0, Lth;->g0:Ljava/lang/String;

    .line 4
    .line 5
    iput-object p3, p0, Lth;->h0:Lo2;

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    invoke-direct {p0, p1, p4}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    .line 1
    new-instance v0, Lth;

    .line 2
    .line 3
    iget-object v1, p0, Lth;->g0:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v2, p0, Lth;->h0:Lo2;

    .line 6
    .line 7
    iget-object p0, p0, Lth;->f0:Luh;

    .line 8
    .line 9
    invoke-direct {v0, p0, v1, v2, p2}, Lth;-><init>(Luh;Ljava/lang/String;Lo2;Lkotlin/coroutines/Continuation;)V

    .line 10
    .line 11
    .line 12
    iput-object p1, v0, Lth;->e0:Ljava/lang/Object;

    .line 13
    .line 14
    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lup;

    .line 2
    .line 3
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Lth;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lth;

    .line 10
    .line 11
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Lth;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    iget v2, v0, Lth;->d0:I

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    const-string v4, "CXCP"

    .line 11
    .line 12
    iget-object v7, v0, Lth;->g0:Ljava/lang/String;

    .line 13
    .line 14
    iget-object v8, v0, Lth;->h0:Lo2;

    .line 15
    .line 16
    const/4 v11, 0x1

    .line 17
    const/4 v9, 0x0

    .line 18
    if-eqz v2, :cond_1

    .line 19
    .line 20
    if-ne v2, v11, :cond_0

    .line 21
    .line 22
    iget-object v2, v0, Lth;->c0:Lm01;

    .line 23
    .line 24
    iget-object v5, v0, Lth;->b0:Lm01;

    .line 25
    .line 26
    iget-object v6, v0, Lth;->a0:Lm01;

    .line 27
    .line 28
    iget-object v10, v0, Lth;->Z:Lm01;

    .line 29
    .line 30
    iget-object v12, v0, Lth;->e0:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v12, Lup;

    .line 33
    .line 34
    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 35
    .line 36
    .line 37
    move-object/from16 v11, p1

    .line 38
    .line 39
    goto/16 :goto_2

    .line 40
    .line 41
    :catchall_0
    move-exception v0

    .line 42
    goto/16 :goto_3

    .line 43
    .line 44
    :cond_0
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 45
    .line 46
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    const/4 v0, 0x0

    .line 50
    return-object v0

    .line 51
    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    iget-object v2, v0, Lth;->e0:Ljava/lang/Object;

    .line 55
    .line 56
    check-cast v2, Lup;

    .line 57
    .line 58
    new-instance v12, Lm01;

    .line 59
    .line 60
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 61
    .line 62
    .line 63
    new-instance v5, Llb;

    .line 64
    .line 65
    const/4 v10, 0x2

    .line 66
    iget-object v6, v0, Lth;->f0:Luh;

    .line 67
    .line 68
    invoke-direct/range {v5 .. v10}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 69
    .line 70
    .line 71
    const/4 v10, 0x3

    .line 72
    invoke-static {v2, v9, v9, v5, v10}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 73
    .line 74
    .line 75
    move-result-object v5

    .line 76
    iput-object v5, v12, Lm01;->V:Ljava/lang/Object;

    .line 77
    .line 78
    new-instance v5, Lm01;

    .line 79
    .line 80
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 81
    .line 82
    .line 83
    new-instance v13, Lf1;

    .line 84
    .line 85
    const/4 v14, 0x4

    .line 86
    invoke-direct {v13, v8, v9, v14}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 87
    .line 88
    .line 89
    invoke-static {v2, v9, v9, v13, v10}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 90
    .line 91
    .line 92
    move-result-object v13

    .line 93
    iput-object v13, v5, Lm01;->V:Ljava/lang/Object;

    .line 94
    .line 95
    new-instance v13, Lm01;

    .line 96
    .line 97
    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    .line 98
    .line 99
    .line 100
    new-instance v14, Lsh;

    .line 101
    .line 102
    const/4 v15, 0x2

    .line 103
    invoke-direct {v14, v15, v9, v3}, Lsh;-><init>(ILkotlin/coroutines/Continuation;I)V

    .line 104
    .line 105
    .line 106
    invoke-static {v2, v9, v9, v14, v10}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 107
    .line 108
    .line 109
    move-result-object v14

    .line 110
    iput-object v14, v13, Lm01;->V:Ljava/lang/Object;

    .line 111
    .line 112
    new-instance v14, Lm01;

    .line 113
    .line 114
    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    .line 115
    .line 116
    .line 117
    new-instance v15, Lf1;

    .line 118
    .line 119
    invoke-direct {v15, v6, v9, v10}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 120
    .line 121
    .line 122
    invoke-static {v2, v9, v9, v15, v10}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 123
    .line 124
    .line 125
    move-result-object v6

    .line 126
    iput-object v6, v14, Lm01;->V:Ljava/lang/Object;

    .line 127
    .line 128
    move-object v6, v5

    .line 129
    move-object v10, v12

    .line 130
    move-object v5, v13

    .line 131
    move-object v12, v2

    .line 132
    move-object v2, v14

    .line 133
    :goto_0
    invoke-static {v12}, Lu92;->d(Lup;)Z

    .line 134
    .line 135
    .line 136
    move-result v13

    .line 137
    if-eqz v13, :cond_d

    .line 138
    .line 139
    :try_start_1
    new-instance v15, Lf51;

    .line 140
    .line 141
    iget-object v13, v0, Lap;->W:Lkp;

    .line 142
    .line 143
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 144
    .line 145
    .line 146
    invoke-direct {v15, v13}, Lf51;-><init>(Lkp;)V

    .line 147
    .line 148
    .line 149
    iget-object v13, v10, Lm01;->V:Ljava/lang/Object;

    .line 150
    .line 151
    check-cast v13, Lov;

    .line 152
    .line 153
    if-eqz v13, :cond_2

    .line 154
    .line 155
    invoke-interface {v13}, Lov;->h()Lx0;

    .line 156
    .line 157
    .line 158
    move-result-object v13

    .line 159
    new-instance v14, Lph;

    .line 160
    .line 161
    invoke-direct {v14, v10, v7, v9, v3}, Lph;-><init>(Ljava/lang/Object;Ljava/lang/String;Lkotlin/coroutines/Continuation;I)V

    .line 162
    .line 163
    .line 164
    invoke-virtual {v15, v13, v14}, Lf51;->f(Lx0;Lz90;)V

    .line 165
    .line 166
    .line 167
    :cond_2
    iget-object v13, v6, Lm01;->V:Ljava/lang/Object;

    .line 168
    .line 169
    check-cast v13, Lov;

    .line 170
    .line 171
    if-eqz v13, :cond_3

    .line 172
    .line 173
    invoke-interface {v13}, Lov;->h()Lx0;

    .line 174
    .line 175
    .line 176
    move-result-object v13

    .line 177
    new-instance v14, Lph;

    .line 178
    .line 179
    invoke-direct {v14, v6, v7, v9, v11}, Lph;-><init>(Ljava/lang/Object;Ljava/lang/String;Lkotlin/coroutines/Continuation;I)V

    .line 180
    .line 181
    .line 182
    invoke-virtual {v15, v13, v14}, Lf51;->f(Lx0;Lz90;)V

    .line 183
    .line 184
    .line 185
    :cond_3
    iget-object v13, v5, Lm01;->V:Ljava/lang/Object;

    .line 186
    .line 187
    check-cast v13, Lsi0;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 188
    .line 189
    sget-object v19, Ldu1;->e:Lmr1;

    .line 190
    .line 191
    sget-object v18, Lg51;->V:Lg51;

    .line 192
    .line 193
    if-eqz v13, :cond_4

    .line 194
    .line 195
    :try_start_2
    invoke-interface {v13}, Lsi0;->n()Ld50;

    .line 196
    .line 197
    .line 198
    move-result-object v13

    .line 199
    new-instance v14, Lqh;

    .line 200
    .line 201
    invoke-direct {v14, v5, v10, v8, v9}, Lqh;-><init>(Lm01;Lm01;Lo2;Lkotlin/coroutines/Continuation;)V

    .line 202
    .line 203
    .line 204
    move-object/from16 v20, v14

    .line 205
    .line 206
    new-instance v14, Ld51;

    .line 207
    .line 208
    iget-object v13, v13, Ld50;->W:Ljava/lang/Object;

    .line 209
    .line 210
    move-object/from16 v16, v13

    .line 211
    .line 212
    check-cast v16, Lej0;

    .line 213
    .line 214
    sget-object v17, Ldj0;->V:Ldj0;

    .line 215
    .line 216
    const/16 v21, 0x0

    .line 217
    .line 218
    invoke-direct/range {v14 .. v21}, Ld51;-><init>(Lf51;Ljava/lang/Object;Laa0;Laa0;Ljava/lang/Object;Lze1;Laa0;)V

    .line 219
    .line 220
    .line 221
    invoke-virtual {v15, v14, v3}, Lf51;->g(Ld51;Z)V

    .line 222
    .line 223
    .line 224
    :cond_4
    iget-object v13, v2, Lm01;->V:Ljava/lang/Object;

    .line 225
    .line 226
    check-cast v13, Lsi0;

    .line 227
    .line 228
    if-eqz v13, :cond_5

    .line 229
    .line 230
    invoke-interface {v13}, Lsi0;->n()Ld50;

    .line 231
    .line 232
    .line 233
    move-result-object v13

    .line 234
    new-instance v14, Lrh;

    .line 235
    .line 236
    invoke-direct {v14, v2, v9, v3}, Lrh;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 237
    .line 238
    .line 239
    move-object/from16 v20, v14

    .line 240
    .line 241
    new-instance v14, Ld51;

    .line 242
    .line 243
    iget-object v13, v13, Ld50;->W:Ljava/lang/Object;

    .line 244
    .line 245
    move-object/from16 v16, v13

    .line 246
    .line 247
    check-cast v16, Lej0;

    .line 248
    .line 249
    sget-object v17, Ldj0;->V:Ldj0;

    .line 250
    .line 251
    const/16 v21, 0x0

    .line 252
    .line 253
    invoke-direct/range {v14 .. v21}, Ld51;-><init>(Lf51;Ljava/lang/Object;Laa0;Laa0;Ljava/lang/Object;Lze1;Laa0;)V

    .line 254
    .line 255
    .line 256
    invoke-virtual {v15, v14, v3}, Lf51;->g(Ld51;Z)V

    .line 257
    .line 258
    .line 259
    :cond_5
    iput-object v12, v0, Lth;->e0:Ljava/lang/Object;

    .line 260
    .line 261
    iput-object v10, v0, Lth;->Z:Lm01;

    .line 262
    .line 263
    iput-object v6, v0, Lth;->a0:Lm01;

    .line 264
    .line 265
    iput-object v5, v0, Lth;->b0:Lm01;

    .line 266
    .line 267
    iput-object v2, v0, Lth;->c0:Lm01;

    .line 268
    .line 269
    iput v11, v0, Lth;->d0:I

    .line 270
    .line 271
    sget-object v13, Ld5;->a:Lsun/misc/Unsafe;

    .line 272
    .line 273
    move-object/from16 p1, v12

    .line 274
    .line 275
    sget-wide v11, Lf51;->a0:J

    .line 276
    .line 277
    invoke-virtual {v13, v15, v11, v12}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 278
    .line 279
    .line 280
    move-result-object v11

    .line 281
    instance-of v11, v11, Ld51;

    .line 282
    .line 283
    if-eqz v11, :cond_6

    .line 284
    .line 285
    invoke-virtual {v15, v0}, Lf51;->c(Lap;)Ljava/lang/Object;

    .line 286
    .line 287
    .line 288
    move-result-object v11

    .line 289
    goto :goto_1

    .line 290
    :cond_6
    invoke-virtual {v15, v0}, Lf51;->d(Lap;)Ljava/lang/Object;

    .line 291
    .line 292
    .line 293
    move-result-object v11

    .line 294
    :goto_1
    if-ne v11, v1, :cond_7

    .line 295
    .line 296
    return-object v1

    .line 297
    :cond_7
    move-object/from16 v12, p1

    .line 298
    .line 299
    :goto_2
    check-cast v11, Lcu0;

    .line 300
    .line 301
    if-eqz v11, :cond_c

    .line 302
    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    .line 304
    .line 305
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 306
    .line 307
    .line 308
    const-string v1, "Camera open completed: "

    .line 309
    .line 310
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 311
    .line 312
    .line 313
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 314
    .line 315
    .line 316
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 317
    .line 318
    .line 319
    move-result-object v0

    .line 320
    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    .line 322
    .line 323
    iget-object v0, v10, Lm01;->V:Ljava/lang/Object;

    .line 324
    .line 325
    check-cast v0, Lov;

    .line 326
    .line 327
    if-eqz v0, :cond_8

    .line 328
    .line 329
    check-cast v0, Lej0;

    .line 330
    .line 331
    invoke-virtual {v0, v9}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 332
    .line 333
    .line 334
    :cond_8
    iget-object v0, v6, Lm01;->V:Ljava/lang/Object;

    .line 335
    .line 336
    check-cast v0, Lov;

    .line 337
    .line 338
    if-eqz v0, :cond_9

    .line 339
    .line 340
    check-cast v0, Lej0;

    .line 341
    .line 342
    invoke-virtual {v0, v9}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 343
    .line 344
    .line 345
    :cond_9
    iget-object v0, v5, Lm01;->V:Ljava/lang/Object;

    .line 346
    .line 347
    check-cast v0, Lsi0;

    .line 348
    .line 349
    if-eqz v0, :cond_a

    .line 350
    .line 351
    invoke-interface {v0, v9}, Lsi0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 352
    .line 353
    .line 354
    :cond_a
    iget-object v0, v2, Lm01;->V:Ljava/lang/Object;

    .line 355
    .line 356
    check-cast v0, Lsi0;

    .line 357
    .line 358
    if-eqz v0, :cond_b

    .line 359
    .line 360
    invoke-interface {v0, v9}, Lsi0;->b(Ljava/util/concurrent/CancellationException;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 361
    .line 362
    .line 363
    :cond_b
    return-object v11

    .line 364
    :cond_c
    const/4 v11, 0x1

    .line 365
    goto/16 :goto_0

    .line 366
    .line 367
    :goto_3
    const-string v1, "Unexpected throwable during camera opening!"

    .line 368
    .line 369
    invoke-static {v4, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 370
    .line 371
    .line 372
    throw v0

    .line 373
    :cond_d
    new-instance v0, Lcu0;

    .line 374
    .line 375
    new-instance v1, Lte;

    .line 376
    .line 377
    const/16 v2, 0xc

    .line 378
    .line 379
    invoke-direct {v1, v2}, Lte;-><init>(I)V

    .line 380
    .line 381
    .line 382
    const/4 v14, 0x1

    .line 383
    invoke-direct {v0, v9, v1, v14}, Lcu0;-><init>(Lo2;Lte;I)V

    .line 384
    .line 385
    .line 386
    return-object v0
.end method
