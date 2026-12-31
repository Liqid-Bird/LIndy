.class public final synthetic Luq0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Luq0;->V:I

    .line 2
    .line 3
    iput-object p2, p0, Luq0;->W:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    .line 1
    iget v0, p0, Luq0;->V:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x0

    .line 5
    iget-object p0, p0, Luq0;->W:Ljava/lang/Object;

    .line 6
    .line 7
    const/4 v3, 0x1

    .line 8
    packed-switch v0, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    check-cast p0, [C

    .line 12
    .line 13
    check-cast p1, Ljava/lang/CharSequence;

    .line 14
    .line 15
    check-cast p2, Ljava/lang/Integer;

    .line 16
    .line 17
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 18
    .line 19
    .line 20
    move-result p2

    .line 21
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    .line 23
    .line 24
    array-length v0, p0

    .line 25
    if-ne v0, v3, :cond_2

    .line 26
    .line 27
    instance-of v0, p1, Ljava/lang/String;

    .line 28
    .line 29
    if-eqz v0, :cond_2

    .line 30
    .line 31
    array-length v0, p0

    .line 32
    if-eqz v0, :cond_1

    .line 33
    .line 34
    if-ne v0, v3, :cond_0

    .line 35
    .line 36
    aget-char v2, p0, v2

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    const-string p0, "Array has more than one element."

    .line 40
    .line 41
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    :goto_0
    check-cast p1, Ljava/lang/String;

    .line 45
    .line 46
    invoke-virtual {p1, v2, p2}, Ljava/lang/String;->indexOf(II)I

    .line 47
    .line 48
    .line 49
    move-result p0

    .line 50
    goto :goto_3

    .line 51
    :cond_1
    new-instance p0, Ljava/util/NoSuchElementException;

    .line 52
    .line 53
    const-string p1, "Array is empty."

    .line 54
    .line 55
    invoke-direct {p0, p1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    throw p0

    .line 59
    :cond_2
    if-gez p2, :cond_3

    .line 60
    .line 61
    move p2, v2

    .line 62
    :cond_3
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    sub-int/2addr v0, v3

    .line 67
    if-gt p2, v0, :cond_6

    .line 68
    .line 69
    :goto_1
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    .line 70
    .line 71
    .line 72
    move-result v4

    .line 73
    array-length v5, p0

    .line 74
    move v6, v2

    .line 75
    :goto_2
    if-ge v6, v5, :cond_5

    .line 76
    .line 77
    aget-char v7, p0, v6

    .line 78
    .line 79
    invoke-static {v7, v4, v2}, Lg82;->b(CCZ)Z

    .line 80
    .line 81
    .line 82
    move-result v7

    .line 83
    if-eqz v7, :cond_4

    .line 84
    .line 85
    move p0, p2

    .line 86
    goto :goto_3

    .line 87
    :cond_4
    add-int/lit8 v6, v6, 0x1

    .line 88
    .line 89
    goto :goto_2

    .line 90
    :cond_5
    if-eq p2, v0, :cond_6

    .line 91
    .line 92
    add-int/lit8 p2, p2, 0x1

    .line 93
    .line 94
    goto :goto_1

    .line 95
    :cond_6
    const/4 p0, -0x1

    .line 96
    :goto_3
    if-gez p0, :cond_7

    .line 97
    .line 98
    goto :goto_4

    .line 99
    :cond_7
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 100
    .line 101
    .line 102
    move-result-object p0

    .line 103
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 104
    .line 105
    .line 106
    move-result-object p1

    .line 107
    new-instance v1, Lbv0;

    .line 108
    .line 109
    invoke-direct {v1, p0, p1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 110
    .line 111
    .line 112
    :goto_4
    return-object v1

    .line 113
    :pswitch_0
    check-cast p0, Ljava/util/List;

    .line 114
    .line 115
    move-object v6, p1

    .line 116
    check-cast v6, Ljava/lang/CharSequence;

    .line 117
    .line 118
    check-cast p2, Ljava/lang/Integer;

    .line 119
    .line 120
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 121
    .line 122
    .line 123
    move-result p1

    .line 124
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 125
    .line 126
    .line 127
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    .line 128
    .line 129
    .line 130
    move-result p2

    .line 131
    if-ne p2, v3, :cond_a

    .line 132
    .line 133
    invoke-static {p0}, Lfm;->w(Ljava/util/List;)Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    check-cast p0, Ljava/lang/String;

    .line 138
    .line 139
    const/4 p2, 0x4

    .line 140
    invoke-static {v6, p0, p1, p2}, Lgd1;->e(Ljava/lang/CharSequence;Ljava/lang/String;II)I

    .line 141
    .line 142
    .line 143
    move-result p1

    .line 144
    if-gez p1, :cond_9

    .line 145
    .line 146
    :cond_8
    :goto_5
    move-object p2, v1

    .line 147
    goto/16 :goto_a

    .line 148
    .line 149
    :cond_9
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 150
    .line 151
    .line 152
    move-result-object p1

    .line 153
    new-instance p2, Lbv0;

    .line 154
    .line 155
    invoke-direct {p2, p1, p0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 156
    .line 157
    .line 158
    goto/16 :goto_a

    .line 159
    .line 160
    :cond_a
    new-instance p2, Loh0;

    .line 161
    .line 162
    if-gez p1, :cond_b

    .line 163
    .line 164
    move p1, v2

    .line 165
    :cond_b
    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    .line 166
    .line 167
    .line 168
    move-result v0

    .line 169
    invoke-direct {p2, p1, v0, v3}, Loh0;-><init>(III)V

    .line 170
    .line 171
    .line 172
    instance-of v0, v6, Ljava/lang/String;

    .line 173
    .line 174
    iget p2, p2, Loh0;->W:I

    .line 175
    .line 176
    if-eqz v0, :cond_10

    .line 177
    .line 178
    if-le p1, p2, :cond_c

    .line 179
    .line 180
    goto :goto_5

    .line 181
    :cond_c
    :goto_6
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 182
    .line 183
    .line 184
    move-result-object v0

    .line 185
    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 186
    .line 187
    .line 188
    move-result v3

    .line 189
    if-eqz v3, :cond_e

    .line 190
    .line 191
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    move-result-object v3

    .line 195
    move-object v4, v3

    .line 196
    check-cast v4, Ljava/lang/String;

    .line 197
    .line 198
    move-object v5, v6

    .line 199
    check-cast v5, Ljava/lang/String;

    .line 200
    .line 201
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 202
    .line 203
    .line 204
    move-result v7

    .line 205
    invoke-virtual {v4, v2, v5, p1, v7}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    .line 206
    .line 207
    .line 208
    move-result v4

    .line 209
    if-eqz v4, :cond_d

    .line 210
    .line 211
    goto :goto_7

    .line 212
    :cond_e
    move-object v3, v1

    .line 213
    :goto_7
    check-cast v3, Ljava/lang/String;

    .line 214
    .line 215
    if-eqz v3, :cond_f

    .line 216
    .line 217
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 218
    .line 219
    .line 220
    move-result-object p0

    .line 221
    new-instance p2, Lbv0;

    .line 222
    .line 223
    invoke-direct {p2, p0, v3}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 224
    .line 225
    .line 226
    goto :goto_a

    .line 227
    :cond_f
    if-eq p1, p2, :cond_8

    .line 228
    .line 229
    add-int/lit8 p1, p1, 0x1

    .line 230
    .line 231
    goto :goto_6

    .line 232
    :cond_10
    if-le p1, p2, :cond_11

    .line 233
    .line 234
    goto :goto_5

    .line 235
    :cond_11
    move v7, p1

    .line 236
    :goto_8
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 237
    .line 238
    .line 239
    move-result-object p1

    .line 240
    :cond_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 241
    .line 242
    .line 243
    move-result v0

    .line 244
    if-eqz v0, :cond_13

    .line 245
    .line 246
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 247
    .line 248
    .line 249
    move-result-object v0

    .line 250
    move-object v4, v0

    .line 251
    check-cast v4, Ljava/lang/String;

    .line 252
    .line 253
    const/4 v5, 0x0

    .line 254
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 255
    .line 256
    .line 257
    move-result v8

    .line 258
    const/4 v9, 0x0

    .line 259
    invoke-static/range {v4 .. v9}, Lgd1;->i(Ljava/lang/CharSequence;ILjava/lang/CharSequence;IIZ)Z

    .line 260
    .line 261
    .line 262
    move-result v2

    .line 263
    if-eqz v2, :cond_12

    .line 264
    .line 265
    goto :goto_9

    .line 266
    :cond_13
    move-object v0, v1

    .line 267
    :goto_9
    check-cast v0, Ljava/lang/String;

    .line 268
    .line 269
    if-eqz v0, :cond_14

    .line 270
    .line 271
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 272
    .line 273
    .line 274
    move-result-object p0

    .line 275
    new-instance p2, Lbv0;

    .line 276
    .line 277
    invoke-direct {p2, p0, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 278
    .line 279
    .line 280
    goto :goto_a

    .line 281
    :cond_14
    if-eq v7, p2, :cond_8

    .line 282
    .line 283
    add-int/lit8 v7, v7, 0x1

    .line 284
    .line 285
    goto :goto_8

    .line 286
    :goto_a
    if-eqz p2, :cond_15

    .line 287
    .line 288
    iget-object p0, p2, Lbv0;->V:Ljava/lang/Object;

    .line 289
    .line 290
    iget-object p1, p2, Lbv0;->W:Ljava/lang/Object;

    .line 291
    .line 292
    check-cast p1, Ljava/lang/String;

    .line 293
    .line 294
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 295
    .line 296
    .line 297
    move-result p1

    .line 298
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 299
    .line 300
    .line 301
    move-result-object p1

    .line 302
    new-instance v1, Lbv0;

    .line 303
    .line 304
    invoke-direct {v1, p0, p1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 305
    .line 306
    .line 307
    :cond_15
    return-object v1

    .line 308
    :pswitch_1
    check-cast p0, Lj31;

    .line 309
    .line 310
    check-cast p1, Ljava/lang/Integer;

    .line 311
    .line 312
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 313
    .line 314
    .line 315
    move-result v0

    .line 316
    check-cast p2, Lip;

    .line 317
    .line 318
    invoke-interface {p2}, Lip;->getKey()Ljp;

    .line 319
    .line 320
    .line 321
    move-result-object p1

    .line 322
    iget-object p0, p0, Lj31;->Z:Lkp;

    .line 323
    .line 324
    invoke-interface {p0, p1}, Lkp;->o(Ljp;)Lip;

    .line 325
    .line 326
    .line 327
    move-result-object p0

    .line 328
    sget-object v2, Lmo2;->c0:Lmo2;

    .line 329
    .line 330
    if-eq p1, v2, :cond_17

    .line 331
    .line 332
    if-eq p2, p0, :cond_16

    .line 333
    .line 334
    const/high16 v0, -0x80000000

    .line 335
    .line 336
    goto :goto_e

    .line 337
    :cond_16
    add-int/lit8 v0, v0, 0x1

    .line 338
    .line 339
    goto :goto_e

    .line 340
    :cond_17
    move-object v2, p0

    .line 341
    check-cast v2, Lsi0;

    .line 342
    .line 343
    check-cast p2, Lsi0;

    .line 344
    .line 345
    :goto_b
    if-nez p2, :cond_18

    .line 346
    .line 347
    goto :goto_d

    .line 348
    :cond_18
    if-ne p2, v2, :cond_19

    .line 349
    .line 350
    goto :goto_c

    .line 351
    :cond_19
    instance-of p0, p2, Ln41;

    .line 352
    .line 353
    if-nez p0, :cond_1b

    .line 354
    .line 355
    :goto_c
    move-object v1, p2

    .line 356
    :goto_d
    if-ne v1, v2, :cond_1a

    .line 357
    .line 358
    if-nez v2, :cond_16

    .line 359
    .line 360
    :goto_e
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 361
    .line 362
    .line 363
    move-result-object p0

    .line 364
    return-object p0

    .line 365
    :cond_1a
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 366
    .line 367
    new-instance p1, Ljava/lang/StringBuilder;

    .line 368
    .line 369
    const-string p2, "Flow invariant is violated:\n\t\tEmission from another coroutine is detected.\n\t\tChild of "

    .line 370
    .line 371
    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 372
    .line 373
    .line 374
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 375
    .line 376
    .line 377
    const-string p2, ", expected child of "

    .line 378
    .line 379
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 380
    .line 381
    .line 382
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 383
    .line 384
    .line 385
    const-string p2, ".\n\t\tFlowCollector is not thread-safe and concurrent emissions are prohibited.\n\t\tTo mitigate this restriction please use \'channelFlow\' builder instead of \'flow\'"

    .line 386
    .line 387
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 388
    .line 389
    .line 390
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 391
    .line 392
    .line 393
    move-result-object p1

    .line 394
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 395
    .line 396
    .line 397
    move-result-object p1

    .line 398
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 399
    .line 400
    .line 401
    throw p0

    .line 402
    :cond_1b
    check-cast p2, Ln41;

    .line 403
    .line 404
    sget-object p0, Ld5;->a:Lsun/misc/Unsafe;

    .line 405
    .line 406
    sget-wide v3, Lej0;->V:J

    .line 407
    .line 408
    invoke-virtual {p0, p2, v3, v4}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 409
    .line 410
    .line 411
    move-result-object p0

    .line 412
    check-cast p0, Lbl;

    .line 413
    .line 414
    if-eqz p0, :cond_1c

    .line 415
    .line 416
    invoke-interface {p0}, Lbl;->getParent()Lsi0;

    .line 417
    .line 418
    .line 419
    move-result-object p0

    .line 420
    move-object p2, p0

    .line 421
    goto :goto_b

    .line 422
    :cond_1c
    move-object p2, v1

    .line 423
    goto :goto_b

    .line 424
    :pswitch_2
    check-cast p0, Lbr0;

    .line 425
    .line 426
    check-cast p1, Ljava/lang/Boolean;

    .line 427
    .line 428
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 429
    .line 430
    .line 431
    move-result p1

    .line 432
    check-cast p2, Lj90;

    .line 433
    .line 434
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 435
    .line 436
    .line 437
    iget-object v0, p0, Lbr0;->i:Lml0;

    .line 438
    .line 439
    if-eqz v0, :cond_1d

    .line 440
    .line 441
    invoke-virtual {v0}, Lml0;->p()Lje;

    .line 442
    .line 443
    .line 444
    move-result-object v0

    .line 445
    check-cast v0, Lv1;

    .line 446
    .line 447
    iget-object v0, v0, Lv1;->c:Lje;

    .line 448
    .line 449
    invoke-interface {v0, p1}, Lje;->k(Z)Lkn0;

    .line 450
    .line 451
    .line 452
    move-result-object v1

    .line 453
    :cond_1d
    if-nez v1, :cond_1e

    .line 454
    .line 455
    invoke-interface {p2}, Lj90;->a()Ljava/lang/Object;

    .line 456
    .line 457
    .line 458
    goto :goto_f

    .line 459
    :cond_1e
    new-instance p1, Lux;

    .line 460
    .line 461
    const/16 v0, 0x9

    .line 462
    .line 463
    invoke-direct {p1, v0, v1, p2}, Lux;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 464
    .line 465
    .line 466
    iget-object p0, p0, Lbr0;->a:Lm40;

    .line 467
    .line 468
    invoke-static {p0}, Lzu1;->c(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    .line 469
    .line 470
    .line 471
    move-result-object p0

    .line 472
    invoke-interface {v1, p1, p0}, Lkn0;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 473
    .line 474
    .line 475
    :goto_f
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 476
    .line 477
    return-object p0

    .line 478
    nop

    .line 479
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
