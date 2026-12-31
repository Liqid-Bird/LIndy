.class public final Lob;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lr30;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljava/lang/Object;

.field public final synthetic X:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lob;->V:I

    .line 2
    .line 3
    iput-object p2, p0, Lob;->W:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p3, p0, Lob;->X:Ljava/lang/Object;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    .line 1
    iget v0, p0, Lob;->V:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/high16 v2, -0x80000000

    .line 5
    .line 6
    const/4 v3, 0x2

    .line 7
    const/4 v4, 0x1

    .line 8
    const/4 v5, 0x0

    .line 9
    packed-switch v0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    instance-of v0, p2, Lj40;

    .line 13
    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    move-object v0, p2

    .line 17
    check-cast v0, Lj40;

    .line 18
    .line 19
    iget v6, v0, Lj40;->Z:I

    .line 20
    .line 21
    and-int v7, v6, v2

    .line 22
    .line 23
    if-eqz v7, :cond_0

    .line 24
    .line 25
    sub-int/2addr v6, v2

    .line 26
    iput v6, v0, Lj40;->Z:I

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    new-instance v0, Lj40;

    .line 30
    .line 31
    invoke-direct {v0, p0, p2}, Lj40;-><init>(Lob;Lkotlin/coroutines/Continuation;)V

    .line 32
    .line 33
    .line 34
    :goto_0
    iget-object p2, v0, Lj40;->Y:Ljava/lang/Object;

    .line 35
    .line 36
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    iget v6, v0, Lj40;->Z:I

    .line 41
    .line 42
    if-eqz v6, :cond_3

    .line 43
    .line 44
    if-eq v6, v4, :cond_2

    .line 45
    .line 46
    if-ne v6, v3, :cond_1

    .line 47
    .line 48
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    goto :goto_3

    .line 52
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 53
    .line 54
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    goto :goto_4

    .line 58
    :cond_2
    iget v1, v0, Lj40;->d0:I

    .line 59
    .line 60
    iget-object p0, v0, Lj40;->c0:Lr30;

    .line 61
    .line 62
    iget-object p1, v0, Lj40;->b0:Ljava/lang/Object;

    .line 63
    .line 64
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_3
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    iget-object p2, p0, Lob;->W:Ljava/lang/Object;

    .line 72
    .line 73
    check-cast p2, Lr30;

    .line 74
    .line 75
    iget-object p0, p0, Lob;->X:Ljava/lang/Object;

    .line 76
    .line 77
    check-cast p0, Llb;

    .line 78
    .line 79
    iput-object p1, v0, Lj40;->b0:Ljava/lang/Object;

    .line 80
    .line 81
    iput-object p2, v0, Lj40;->c0:Lr30;

    .line 82
    .line 83
    iput v1, v0, Lj40;->d0:I

    .line 84
    .line 85
    iput v4, v0, Lj40;->Z:I

    .line 86
    .line 87
    invoke-virtual {p0, p1, v0}, Llb;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    if-ne p0, v2, :cond_4

    .line 92
    .line 93
    goto :goto_2

    .line 94
    :cond_4
    move-object p0, p2

    .line 95
    :goto_1
    iput-object v5, v0, Lj40;->b0:Ljava/lang/Object;

    .line 96
    .line 97
    iput-object v5, v0, Lj40;->c0:Lr30;

    .line 98
    .line 99
    iput v1, v0, Lj40;->d0:I

    .line 100
    .line 101
    iput v3, v0, Lj40;->Z:I

    .line 102
    .line 103
    invoke-interface {p0, p1, v0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object p0

    .line 107
    if-ne p0, v2, :cond_5

    .line 108
    .line 109
    :goto_2
    move-object v5, v2

    .line 110
    goto :goto_4

    .line 111
    :cond_5
    :goto_3
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 112
    .line 113
    :goto_4
    return-object v5

    .line 114
    :pswitch_0
    instance-of v0, p2, Lf40;

    .line 115
    .line 116
    if-eqz v0, :cond_6

    .line 117
    .line 118
    move-object v0, p2

    .line 119
    check-cast v0, Lf40;

    .line 120
    .line 121
    iget v1, v0, Lf40;->Z:I

    .line 122
    .line 123
    and-int v3, v1, v2

    .line 124
    .line 125
    if-eqz v3, :cond_6

    .line 126
    .line 127
    sub-int/2addr v1, v2

    .line 128
    iput v1, v0, Lf40;->Z:I

    .line 129
    .line 130
    goto :goto_5

    .line 131
    :cond_6
    new-instance v0, Lf40;

    .line 132
    .line 133
    invoke-direct {v0, p0, p2}, Lf40;-><init>(Lob;Lkotlin/coroutines/Continuation;)V

    .line 134
    .line 135
    .line 136
    :goto_5
    iget-object p2, v0, Lf40;->Y:Ljava/lang/Object;

    .line 137
    .line 138
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    move-result-object v1

    .line 142
    iget v2, v0, Lf40;->Z:I

    .line 143
    .line 144
    if-eqz v2, :cond_8

    .line 145
    .line 146
    if-ne v2, v4, :cond_7

    .line 147
    .line 148
    iget-object p1, v0, Lf40;->b0:Ljava/lang/Object;

    .line 149
    .line 150
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 151
    .line 152
    .line 153
    goto :goto_6

    .line 154
    :cond_7
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 155
    .line 156
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 157
    .line 158
    .line 159
    goto :goto_7

    .line 160
    :cond_8
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 161
    .line 162
    .line 163
    iget-object p2, p0, Lob;->W:Ljava/lang/Object;

    .line 164
    .line 165
    check-cast p2, Lz90;

    .line 166
    .line 167
    iput-object p1, v0, Lf40;->b0:Ljava/lang/Object;

    .line 168
    .line 169
    iput v4, v0, Lf40;->Z:I

    .line 170
    .line 171
    invoke-interface {p2, p1, v0}, Lz90;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    .line 173
    .line 174
    move-result-object p2

    .line 175
    if-ne p2, v1, :cond_9

    .line 176
    .line 177
    move-object v5, v1

    .line 178
    goto :goto_7

    .line 179
    :cond_9
    :goto_6
    check-cast p2, Ljava/lang/Boolean;

    .line 180
    .line 181
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 182
    .line 183
    .line 184
    move-result p2

    .line 185
    if-nez p2, :cond_a

    .line 186
    .line 187
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 188
    .line 189
    :goto_7
    return-object v5

    .line 190
    :cond_a
    iget-object p2, p0, Lob;->X:Ljava/lang/Object;

    .line 191
    .line 192
    check-cast p2, Lm01;

    .line 193
    .line 194
    iput-object p1, p2, Lm01;->V:Ljava/lang/Object;

    .line 195
    .line 196
    new-instance p1, Lb;

    .line 197
    .line 198
    invoke-direct {p1, p0}, Lb;-><init>(Lr30;)V

    .line 199
    .line 200
    .line 201
    throw p1

    .line 202
    :pswitch_1
    instance-of v0, p2, Lc40;

    .line 203
    .line 204
    if-eqz v0, :cond_b

    .line 205
    .line 206
    move-object v0, p2

    .line 207
    check-cast v0, Lc40;

    .line 208
    .line 209
    iget v6, v0, Lc40;->Z:I

    .line 210
    .line 211
    and-int v7, v6, v2

    .line 212
    .line 213
    if-eqz v7, :cond_b

    .line 214
    .line 215
    sub-int/2addr v6, v2

    .line 216
    iput v6, v0, Lc40;->Z:I

    .line 217
    .line 218
    goto :goto_8

    .line 219
    :cond_b
    new-instance v0, Lc40;

    .line 220
    .line 221
    invoke-direct {v0, p0, p2}, Lc40;-><init>(Lob;Lkotlin/coroutines/Continuation;)V

    .line 222
    .line 223
    .line 224
    :goto_8
    iget-object p2, v0, Lc40;->Y:Ljava/lang/Object;

    .line 225
    .line 226
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 227
    .line 228
    .line 229
    move-result-object v2

    .line 230
    iget v6, v0, Lc40;->Z:I

    .line 231
    .line 232
    if-eqz v6, :cond_e

    .line 233
    .line 234
    if-eq v6, v4, :cond_d

    .line 235
    .line 236
    if-ne v6, v3, :cond_c

    .line 237
    .line 238
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 239
    .line 240
    .line 241
    goto :goto_b

    .line 242
    :cond_c
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 243
    .line 244
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 245
    .line 246
    .line 247
    goto :goto_c

    .line 248
    :cond_d
    iget v1, v0, Lc40;->c0:I

    .line 249
    .line 250
    iget-object p1, v0, Lc40;->b0:Ljava/lang/Object;

    .line 251
    .line 252
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 253
    .line 254
    .line 255
    goto :goto_9

    .line 256
    :cond_e
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 257
    .line 258
    .line 259
    iget-object p2, p0, Lob;->W:Ljava/lang/Object;

    .line 260
    .line 261
    check-cast p2, Le1;

    .line 262
    .line 263
    iput-object p1, v0, Lc40;->b0:Ljava/lang/Object;

    .line 264
    .line 265
    iput v1, v0, Lc40;->c0:I

    .line 266
    .line 267
    iput v4, v0, Lc40;->Z:I

    .line 268
    .line 269
    invoke-virtual {p2, p1, v0}, Le1;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    .line 271
    .line 272
    move-result-object p2

    .line 273
    if-ne p2, v2, :cond_f

    .line 274
    .line 275
    goto :goto_a

    .line 276
    :cond_f
    :goto_9
    check-cast p2, Ljava/lang/Boolean;

    .line 277
    .line 278
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 279
    .line 280
    .line 281
    move-result p2

    .line 282
    if-eqz p2, :cond_11

    .line 283
    .line 284
    iget-object p0, p0, Lob;->X:Ljava/lang/Object;

    .line 285
    .line 286
    check-cast p0, Lr30;

    .line 287
    .line 288
    iput-object v5, v0, Lc40;->b0:Ljava/lang/Object;

    .line 289
    .line 290
    iput v1, v0, Lc40;->c0:I

    .line 291
    .line 292
    iput v3, v0, Lc40;->Z:I

    .line 293
    .line 294
    invoke-interface {p0, p1, v0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 295
    .line 296
    .line 297
    move-result-object p0

    .line 298
    if-ne p0, v2, :cond_10

    .line 299
    .line 300
    :goto_a
    move-object v5, v2

    .line 301
    goto :goto_c

    .line 302
    :cond_10
    :goto_b
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 303
    .line 304
    :goto_c
    return-object v5

    .line 305
    :cond_11
    new-instance p1, Lb;

    .line 306
    .line 307
    invoke-direct {p1, p0}, Lb;-><init>(Lr30;)V

    .line 308
    .line 309
    .line 310
    throw p1

    .line 311
    :pswitch_2
    check-cast p1, Lgh;

    .line 312
    .line 313
    instance-of p2, p1, Lnh;

    .line 314
    .line 315
    if-eqz p2, :cond_14

    .line 316
    .line 317
    iget-object p0, p0, Lob;->W:Ljava/lang/Object;

    .line 318
    .line 319
    check-cast p0, Lm01;

    .line 320
    .line 321
    iget-object p0, p0, Lm01;->V:Ljava/lang/Object;

    .line 322
    .line 323
    check-cast p0, Lgk;

    .line 324
    .line 325
    check-cast p1, Lnh;

    .line 326
    .line 327
    iget-object p1, p1, Lnh;->a:Lqe;

    .line 328
    .line 329
    iget-object p2, p0, Lgk;->k:Ljava/lang/Object;

    .line 330
    .line 331
    monitor-enter p2

    .line 332
    :try_start_0
    iget-object v0, p0, Lgk;->u:Lbk;

    .line 333
    .line 334
    sget-object v2, Lbk;->CLOSING:Lbk;

    .line 335
    .line 336
    if-eq v0, v2, :cond_13

    .line 337
    .line 338
    sget-object v2, Lbk;->CLOSED:Lbk;

    .line 339
    .line 340
    if-ne v0, v2, :cond_12

    .line 341
    .line 342
    goto :goto_d

    .line 343
    :cond_12
    iput-object p1, p0, Lgk;->q:Lqe;

    .line 344
    .line 345
    iget-object p1, p0, Lgk;->i:Lup;

    .line 346
    .line 347
    new-instance v0, Lck;

    .line 348
    .line 349
    invoke-direct {v0, p0, v5, v1}, Lck;-><init>(Lgk;Lkotlin/coroutines/Continuation;I)V

    .line 350
    .line 351
    .line 352
    const/4 p0, 0x3

    .line 353
    invoke-static {p1, v5, v5, v0, p0}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 354
    .line 355
    .line 356
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 357
    .line 358
    :cond_13
    :goto_d
    monitor-exit p2

    .line 359
    goto/16 :goto_12

    .line 360
    .line 361
    :catchall_0
    move-exception p0

    .line 362
    monitor-exit p2

    .line 363
    throw p0

    .line 364
    :cond_14
    instance-of p2, p1, Lmh;

    .line 365
    .line 366
    if-eqz p2, :cond_15

    .line 367
    .line 368
    iget-object p0, p0, Lob;->W:Ljava/lang/Object;

    .line 369
    .line 370
    check-cast p0, Lm01;

    .line 371
    .line 372
    iget-object p0, p0, Lm01;->V:Ljava/lang/Object;

    .line 373
    .line 374
    check-cast p0, Lgk;

    .line 375
    .line 376
    invoke-virtual {p0}, Lgk;->n()V

    .line 377
    .line 378
    .line 379
    goto/16 :goto_12

    .line 380
    .line 381
    :cond_15
    instance-of p2, p1, Llh;

    .line 382
    .line 383
    if-eqz p2, :cond_1b

    .line 384
    .line 385
    iget-object p2, p0, Lob;->W:Ljava/lang/Object;

    .line 386
    .line 387
    check-cast p2, Lm01;

    .line 388
    .line 389
    iget-object p2, p2, Lm01;->V:Ljava/lang/Object;

    .line 390
    .line 391
    check-cast p2, Lgk;

    .line 392
    .line 393
    invoke-virtual {p2}, Lgk;->n()V

    .line 394
    .line 395
    .line 396
    iget-object p0, p0, Lob;->X:Ljava/lang/Object;

    .line 397
    .line 398
    check-cast p0, Lzb;

    .line 399
    .line 400
    check-cast p1, Llh;

    .line 401
    .line 402
    iget-object p2, p0, Lzb;->q:Ljava/lang/Object;

    .line 403
    .line 404
    monitor-enter p2

    .line 405
    :try_start_1
    invoke-virtual {p0}, Lzb;->c()Z

    .line 406
    .line 407
    .line 408
    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 409
    if-eqz v0, :cond_16

    .line 410
    .line 411
    :goto_e
    monitor-exit p2

    .line 412
    goto :goto_12

    .line 413
    :cond_16
    :try_start_2
    iget-object v0, p1, Llh;->i:Lte;

    .line 414
    .line 415
    if-eqz v0, :cond_1a

    .line 416
    .line 417
    iput-object v0, p0, Lzb;->u:Lte;

    .line 418
    .line 419
    iget v0, v0, Lte;->a:I

    .line 420
    .line 421
    const/4 v1, 0x6

    .line 422
    if-ne v0, v1, :cond_17

    .line 423
    .line 424
    goto :goto_f

    .line 425
    :cond_17
    if-ne v0, v4, :cond_18

    .line 426
    .line 427
    goto :goto_f

    .line 428
    :cond_18
    if-ne v0, v3, :cond_19

    .line 429
    .line 430
    :goto_f
    sget-object p1, Lle;->c:Lle;

    .line 431
    .line 432
    iput-object p1, p0, Lzb;->s:Lle;

    .line 433
    .line 434
    const-string p1, "CXCP"

    .line 435
    .line 436
    new-instance v0, Ljava/lang/StringBuilder;

    .line 437
    .line 438
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 439
    .line 440
    .line 441
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 442
    .line 443
    .line 444
    const-string v1, " is disconnected"

    .line 445
    .line 446
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 447
    .line 448
    .line 449
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 450
    .line 451
    .line 452
    move-result-object v0

    .line 453
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 454
    .line 455
    .line 456
    goto :goto_10

    .line 457
    :catchall_1
    move-exception p0

    .line 458
    goto :goto_11

    .line 459
    :cond_19
    sget-object v0, Lle;->d:Lle;

    .line 460
    .line 461
    iput-object v0, p0, Lzb;->s:Lle;

    .line 462
    .line 463
    const-string v0, "CXCP"

    .line 464
    .line 465
    new-instance v1, Ljava/lang/StringBuilder;

    .line 466
    .line 467
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 468
    .line 469
    .line 470
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 471
    .line 472
    .line 473
    const-string v2, " encountered error: "

    .line 474
    .line 475
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 476
    .line 477
    .line 478
    iget-object p1, p1, Llh;->i:Lte;

    .line 479
    .line 480
    iget p1, p1, Lte;->a:I

    .line 481
    .line 482
    invoke-static {p1}, Lte;->a(I)Ljava/lang/String;

    .line 483
    .line 484
    .line 485
    move-result-object p1

    .line 486
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 487
    .line 488
    .line 489
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 490
    .line 491
    .line 492
    move-result-object p1

    .line 493
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    .line 495
    .line 496
    goto :goto_10

    .line 497
    :cond_1a
    sget-object p1, Lle;->f:Lle;

    .line 498
    .line 499
    iput-object p1, p0, Lzb;->s:Lle;

    .line 500
    .line 501
    :goto_10
    iget-object p1, p0, Lzb;->f:Lle1;

    .line 502
    .line 503
    invoke-virtual {p1}, Lle1;->d()V

    .line 504
    .line 505
    .line 506
    invoke-virtual {p0}, Lzb;->g()V

    .line 507
    .line 508
    .line 509
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 510
    .line 511
    goto :goto_e

    .line 512
    :goto_11
    monitor-exit p2

    .line 513
    throw p0

    .line 514
    :cond_1b
    :goto_12
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 515
    .line 516
    return-object p0

    .line 517
    :pswitch_3
    check-cast p1, Lqf;

    .line 518
    .line 519
    iget-object p1, p1, Lqf;->a:Ljava/lang/String;

    .line 520
    .line 521
    iget-object p2, p0, Lob;->W:Ljava/lang/Object;

    .line 522
    .line 523
    check-cast p2, Ljava/lang/String;

    .line 524
    .line 525
    invoke-static {p1, p2}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 526
    .line 527
    .line 528
    move-result p2

    .line 529
    if-eqz p2, :cond_1c

    .line 530
    .line 531
    const-string p2, "CXCP"

    .line 532
    .line 533
    new-instance v0, Ljava/lang/StringBuilder;

    .line 534
    .line 535
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 536
    .line 537
    .line 538
    invoke-static {p1}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 539
    .line 540
    .line 541
    move-result-object p1

    .line 542
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 543
    .line 544
    .line 545
    const-string p1, " has become available! Notifying listeners..."

    .line 546
    .line 547
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 548
    .line 549
    .line 550
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 551
    .line 552
    .line 553
    move-result-object p1

    .line 554
    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 555
    .line 556
    .line 557
    iget-object p0, p0, Lob;->X:Ljava/lang/Object;

    .line 558
    .line 559
    check-cast p0, Lrb;

    .line 560
    .line 561
    iget-object p0, p0, Lrb;->W:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 562
    .line 563
    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 564
    .line 565
    .line 566
    move-result-object p0

    .line 567
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 568
    .line 569
    .line 570
    :goto_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 571
    .line 572
    .line 573
    move-result p1

    .line 574
    if-eqz p1, :cond_1c

    .line 575
    .line 576
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 577
    .line 578
    .line 579
    move-result-object p1

    .line 580
    check-cast p1, Lzm;

    .line 581
    .line 582
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 583
    .line 584
    invoke-virtual {p1, p2}, Lej0;->S(Ljava/lang/Object;)Z

    .line 585
    .line 586
    .line 587
    goto :goto_13

    .line 588
    :cond_1c
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 589
    .line 590
    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
