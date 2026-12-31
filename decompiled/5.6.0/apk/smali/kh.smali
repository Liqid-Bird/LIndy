.class public final Lkh;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Lmr1;

.field public final c:Lyr0;

.field public d:Llf;

.field public e:Luf;

.field public f:Lb7;

.field public g:Z

.field public final h:Ljava/util/LinkedHashMap;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/lang/Object;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lkh;->a:Ljava/lang/Object;

    .line 10
    .line 11
    new-instance v0, Lmr1;

    .line 12
    .line 13
    const/16 v1, 0x10

    .line 14
    .line 15
    invoke-direct {v0, v1}, Lmr1;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object v0, p0, Lkh;->b:Lmr1;

    .line 19
    .line 20
    new-instance v0, Lyr0;

    .line 21
    .line 22
    invoke-direct {v0}, Lyr0;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object v0, p0, Lkh;->c:Lyr0;

    .line 26
    .line 27
    sget-object v0, Luf;->CLOSED:Luf;

    .line 28
    .line 29
    iput-object v0, p0, Lkh;->e:Luf;

    .line 30
    .line 31
    new-instance v1, Ljava/util/LinkedHashMap;

    .line 32
    .line 33
    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 34
    .line 35
    .line 36
    iput-object v1, p0, Lkh;->h:Ljava/util/LinkedHashMap;

    .line 37
    .line 38
    const/4 v1, 0x0

    .line 39
    invoke-virtual {p0, v0, v1}, Lkh;->c(Luf;Lb7;)V

    .line 40
    .line 41
    .line 42
    return-void
.end method


# virtual methods
.method public final a(Llf;Lwd0;)V
    .locals 7

    .line 1
    sget-object v0, Lsd0;->b:Lsd0;

    .line 2
    .line 3
    sget-object v1, Lsd0;->c:Lsd0;

    .line 4
    .line 5
    iget-object v2, p0, Lkh;->d:Llf;

    .line 6
    .line 7
    const-string v3, "CXCP"

    .line 8
    .line 9
    if-eq p1, v2, :cond_0

    .line 10
    .line 11
    invoke-static {v3}, Lnf2;->e(Ljava/lang/String;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    if-eqz p0, :cond_15

    .line 16
    .line 17
    new-instance p0, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    const-string v0, "Ignored stale transition "

    .line 20
    .line 21
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    const-string p2, " for "

    .line 28
    .line 29
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-static {v3, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    .line 41
    .line 42
    return-void

    .line 43
    :cond_0
    iget-object p1, p0, Lkh;->e:Luf;

    .line 44
    .line 45
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    .line 47
    .line 48
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 49
    .line 50
    .line 51
    sget-object v2, Ljh;->a:[I

    .line 52
    .line 53
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 54
    .line 55
    .line 56
    move-result p1

    .line 57
    aget p1, v2, p1

    .line 58
    .line 59
    const/4 v2, 0x1

    .line 60
    const/4 v4, 0x0

    .line 61
    if-eq p1, v2, :cond_12

    .line 62
    .line 63
    sget-object v2, Lud0;->b:Lud0;

    .line 64
    .line 65
    sget-object v5, Ltd0;->b:Ltd0;

    .line 66
    .line 67
    const/4 v6, 0x2

    .line 68
    if-eq p1, v6, :cond_c

    .line 69
    .line 70
    const/4 v6, 0x3

    .line 71
    if-eq p1, v6, :cond_8

    .line 72
    .line 73
    const/4 v2, 0x4

    .line 74
    if-eq p1, v2, :cond_5

    .line 75
    .line 76
    const/4 v2, 0x5

    .line 77
    if-eq p1, v2, :cond_1

    .line 78
    .line 79
    goto/16 :goto_1

    .line 80
    .line 81
    :cond_1
    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    move-result p1

    .line 85
    if-eqz p1, :cond_2

    .line 86
    .line 87
    new-instance p1, Lhh;

    .line 88
    .line 89
    sget-object v0, Luf;->OPENING:Luf;

    .line 90
    .line 91
    invoke-direct {p1, v0, v4}, Lhh;-><init>(Luf;Lb7;)V

    .line 92
    .line 93
    .line 94
    :goto_0
    move-object v4, p1

    .line 95
    goto/16 :goto_1

    .line 96
    .line 97
    :cond_2
    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    move-result p1

    .line 101
    if-eqz p1, :cond_3

    .line 102
    .line 103
    new-instance p1, Lhh;

    .line 104
    .line 105
    sget-object v0, Luf;->OPEN:Luf;

    .line 106
    .line 107
    invoke-direct {p1, v0, v4}, Lhh;-><init>(Luf;Lb7;)V

    .line 108
    .line 109
    .line 110
    goto :goto_0

    .line 111
    :cond_3
    instance-of p1, p2, Lrd0;

    .line 112
    .line 113
    if-eqz p1, :cond_14

    .line 114
    .line 115
    move-object p1, p2

    .line 116
    check-cast p1, Lrd0;

    .line 117
    .line 118
    iget p1, p1, Lrd0;->b:I

    .line 119
    .line 120
    invoke-static {p1}, Lwx1;->a(I)Z

    .line 121
    .line 122
    .line 123
    move-result v0

    .line 124
    if-eqz v0, :cond_4

    .line 125
    .line 126
    new-instance v4, Lhh;

    .line 127
    .line 128
    sget-object v0, Luf;->PENDING_OPEN:Luf;

    .line 129
    .line 130
    invoke-static {p1}, Lwx1;->b(I)Lb7;

    .line 131
    .line 132
    .line 133
    move-result-object p1

    .line 134
    invoke-direct {v4, v0, p1}, Lhh;-><init>(Luf;Lb7;)V

    .line 135
    .line 136
    .line 137
    goto/16 :goto_1

    .line 138
    .line 139
    :cond_4
    new-instance v4, Lhh;

    .line 140
    .line 141
    sget-object v0, Luf;->CLOSED:Luf;

    .line 142
    .line 143
    invoke-static {p1}, Lwx1;->b(I)Lb7;

    .line 144
    .line 145
    .line 146
    move-result-object p1

    .line 147
    invoke-direct {v4, v0, p1}, Lhh;-><init>(Luf;Lb7;)V

    .line 148
    .line 149
    .line 150
    goto/16 :goto_1

    .line 151
    .line 152
    :cond_5
    invoke-virtual {p2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 153
    .line 154
    .line 155
    move-result p1

    .line 156
    if-eqz p1, :cond_6

    .line 157
    .line 158
    new-instance p1, Lhh;

    .line 159
    .line 160
    sget-object v0, Luf;->CLOSED:Luf;

    .line 161
    .line 162
    invoke-direct {p1, v0, v4}, Lhh;-><init>(Luf;Lb7;)V

    .line 163
    .line 164
    .line 165
    goto :goto_0

    .line 166
    :cond_6
    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 167
    .line 168
    .line 169
    move-result p1

    .line 170
    if-eqz p1, :cond_7

    .line 171
    .line 172
    new-instance p1, Lhh;

    .line 173
    .line 174
    sget-object v0, Luf;->OPENING:Luf;

    .line 175
    .line 176
    invoke-direct {p1, v0, v4}, Lhh;-><init>(Luf;Lb7;)V

    .line 177
    .line 178
    .line 179
    goto :goto_0

    .line 180
    :cond_7
    instance-of p1, p2, Lrd0;

    .line 181
    .line 182
    if-eqz p1, :cond_14

    .line 183
    .line 184
    new-instance v4, Lhh;

    .line 185
    .line 186
    sget-object p1, Luf;->CLOSING:Luf;

    .line 187
    .line 188
    move-object v0, p2

    .line 189
    check-cast v0, Lrd0;

    .line 190
    .line 191
    iget v0, v0, Lrd0;->b:I

    .line 192
    .line 193
    invoke-static {v0}, Lwx1;->b(I)Lb7;

    .line 194
    .line 195
    .line 196
    move-result-object v0

    .line 197
    invoke-direct {v4, p1, v0}, Lhh;-><init>(Luf;Lb7;)V

    .line 198
    .line 199
    .line 200
    goto/16 :goto_1

    .line 201
    .line 202
    :cond_8
    invoke-virtual {p2, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 203
    .line 204
    .line 205
    move-result p1

    .line 206
    if-eqz p1, :cond_9

    .line 207
    .line 208
    new-instance p1, Lhh;

    .line 209
    .line 210
    sget-object v0, Luf;->CLOSING:Luf;

    .line 211
    .line 212
    invoke-direct {p1, v0, v4}, Lhh;-><init>(Luf;Lb7;)V

    .line 213
    .line 214
    .line 215
    goto :goto_0

    .line 216
    :cond_9
    invoke-virtual {p2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 217
    .line 218
    .line 219
    move-result p1

    .line 220
    if-eqz p1, :cond_a

    .line 221
    .line 222
    new-instance p1, Lhh;

    .line 223
    .line 224
    sget-object v0, Luf;->CLOSED:Luf;

    .line 225
    .line 226
    invoke-direct {p1, v0, v4}, Lhh;-><init>(Luf;Lb7;)V

    .line 227
    .line 228
    .line 229
    goto/16 :goto_0

    .line 230
    .line 231
    :cond_a
    instance-of p1, p2, Lrd0;

    .line 232
    .line 233
    if-eqz p1, :cond_14

    .line 234
    .line 235
    move-object p1, p2

    .line 236
    check-cast p1, Lrd0;

    .line 237
    .line 238
    iget p1, p1, Lrd0;->b:I

    .line 239
    .line 240
    invoke-static {p1}, Lwx1;->a(I)Z

    .line 241
    .line 242
    .line 243
    move-result v0

    .line 244
    if-eqz v0, :cond_b

    .line 245
    .line 246
    new-instance v4, Lhh;

    .line 247
    .line 248
    sget-object v0, Luf;->PENDING_OPEN:Luf;

    .line 249
    .line 250
    invoke-static {p1}, Lwx1;->b(I)Lb7;

    .line 251
    .line 252
    .line 253
    move-result-object p1

    .line 254
    invoke-direct {v4, v0, p1}, Lhh;-><init>(Luf;Lb7;)V

    .line 255
    .line 256
    .line 257
    goto/16 :goto_1

    .line 258
    .line 259
    :cond_b
    new-instance v4, Lhh;

    .line 260
    .line 261
    sget-object v0, Luf;->CLOSED:Luf;

    .line 262
    .line 263
    invoke-static {p1}, Lwx1;->b(I)Lb7;

    .line 264
    .line 265
    .line 266
    move-result-object p1

    .line 267
    invoke-direct {v4, v0, p1}, Lhh;-><init>(Luf;Lb7;)V

    .line 268
    .line 269
    .line 270
    goto/16 :goto_1

    .line 271
    .line 272
    :cond_c
    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 273
    .line 274
    .line 275
    move-result p1

    .line 276
    if-eqz p1, :cond_d

    .line 277
    .line 278
    new-instance p1, Lhh;

    .line 279
    .line 280
    sget-object v0, Luf;->OPEN:Luf;

    .line 281
    .line 282
    invoke-direct {p1, v0, v4}, Lhh;-><init>(Luf;Lb7;)V

    .line 283
    .line 284
    .line 285
    goto/16 :goto_0

    .line 286
    .line 287
    :cond_d
    instance-of p1, p2, Lrd0;

    .line 288
    .line 289
    if-eqz p1, :cond_10

    .line 290
    .line 291
    move-object p1, p2

    .line 292
    check-cast p1, Lrd0;

    .line 293
    .line 294
    iget v0, p1, Lrd0;->b:I

    .line 295
    .line 296
    iget-boolean p1, p1, Lrd0;->c:Z

    .line 297
    .line 298
    if-eqz p1, :cond_e

    .line 299
    .line 300
    new-instance v4, Lhh;

    .line 301
    .line 302
    sget-object p1, Luf;->OPENING:Luf;

    .line 303
    .line 304
    invoke-static {v0}, Lwx1;->b(I)Lb7;

    .line 305
    .line 306
    .line 307
    move-result-object v0

    .line 308
    invoke-direct {v4, p1, v0}, Lhh;-><init>(Luf;Lb7;)V

    .line 309
    .line 310
    .line 311
    goto :goto_1

    .line 312
    :cond_e
    invoke-static {v0}, Lwx1;->a(I)Z

    .line 313
    .line 314
    .line 315
    move-result p1

    .line 316
    if-eqz p1, :cond_f

    .line 317
    .line 318
    new-instance v4, Lhh;

    .line 319
    .line 320
    sget-object p1, Luf;->PENDING_OPEN:Luf;

    .line 321
    .line 322
    invoke-static {v0}, Lwx1;->b(I)Lb7;

    .line 323
    .line 324
    .line 325
    move-result-object v0

    .line 326
    invoke-direct {v4, p1, v0}, Lhh;-><init>(Luf;Lb7;)V

    .line 327
    .line 328
    .line 329
    goto :goto_1

    .line 330
    :cond_f
    new-instance v4, Lhh;

    .line 331
    .line 332
    sget-object p1, Luf;->CLOSING:Luf;

    .line 333
    .line 334
    invoke-static {v0}, Lwx1;->b(I)Lb7;

    .line 335
    .line 336
    .line 337
    move-result-object v0

    .line 338
    invoke-direct {v4, p1, v0}, Lhh;-><init>(Luf;Lb7;)V

    .line 339
    .line 340
    .line 341
    goto :goto_1

    .line 342
    :cond_10
    invoke-virtual {p2, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 343
    .line 344
    .line 345
    move-result p1

    .line 346
    if-eqz p1, :cond_11

    .line 347
    .line 348
    new-instance p1, Lhh;

    .line 349
    .line 350
    sget-object v0, Luf;->CLOSING:Luf;

    .line 351
    .line 352
    invoke-direct {p1, v0, v4}, Lhh;-><init>(Luf;Lb7;)V

    .line 353
    .line 354
    .line 355
    goto/16 :goto_0

    .line 356
    .line 357
    :cond_11
    invoke-virtual {p2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 358
    .line 359
    .line 360
    move-result p1

    .line 361
    if-eqz p1, :cond_14

    .line 362
    .line 363
    new-instance p1, Lhh;

    .line 364
    .line 365
    sget-object v0, Luf;->CLOSED:Luf;

    .line 366
    .line 367
    invoke-direct {p1, v0, v4}, Lhh;-><init>(Luf;Lb7;)V

    .line 368
    .line 369
    .line 370
    goto/16 :goto_0

    .line 371
    .line 372
    :cond_12
    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 373
    .line 374
    .line 375
    move-result p1

    .line 376
    if-eqz p1, :cond_13

    .line 377
    .line 378
    new-instance p1, Lhh;

    .line 379
    .line 380
    sget-object v0, Luf;->OPENING:Luf;

    .line 381
    .line 382
    invoke-direct {p1, v0, v4}, Lhh;-><init>(Luf;Lb7;)V

    .line 383
    .line 384
    .line 385
    goto/16 :goto_0

    .line 386
    .line 387
    :cond_13
    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 388
    .line 389
    .line 390
    move-result p1

    .line 391
    if-eqz p1, :cond_14

    .line 392
    .line 393
    new-instance p1, Lhh;

    .line 394
    .line 395
    sget-object v0, Luf;->OPEN:Luf;

    .line 396
    .line 397
    invoke-direct {p1, v0, v4}, Lhh;-><init>(Luf;Lb7;)V

    .line 398
    .line 399
    .line 400
    goto/16 :goto_0

    .line 401
    .line 402
    :cond_14
    :goto_1
    if-nez v4, :cond_16

    .line 403
    .line 404
    invoke-static {}, Lnf2;->i()Z

    .line 405
    .line 406
    .line 407
    move-result p1

    .line 408
    if-eqz p1, :cond_15

    .line 409
    .line 410
    new-instance p1, Ljava/lang/StringBuilder;

    .line 411
    .line 412
    const-string v0, "Impermissible state transition: current camera internal state: "

    .line 413
    .line 414
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 415
    .line 416
    .line 417
    iget-object p0, p0, Lkh;->e:Luf;

    .line 418
    .line 419
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 420
    .line 421
    .line 422
    const-string p0, ", received graph state: "

    .line 423
    .line 424
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 425
    .line 426
    .line 427
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 428
    .line 429
    .line 430
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 431
    .line 432
    .line 433
    move-result-object p0

    .line 434
    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    .line 436
    .line 437
    :cond_15
    return-void

    .line 438
    :cond_16
    iget-object p1, v4, Lhh;->a:Luf;

    .line 439
    .line 440
    iput-object p1, p0, Lkh;->e:Luf;

    .line 441
    .line 442
    iget-object p1, v4, Lhh;->b:Lb7;

    .line 443
    .line 444
    iput-object p1, p0, Lkh;->f:Lb7;

    .line 445
    .line 446
    invoke-static {v3}, Lnf2;->e(Ljava/lang/String;)Z

    .line 447
    .line 448
    .line 449
    move-result p1

    .line 450
    if-eqz p1, :cond_17

    .line 451
    .line 452
    new-instance p1, Ljava/lang/StringBuilder;

    .line 453
    .line 454
    const-string p2, "Updated current camera internal state to "

    .line 455
    .line 456
    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 457
    .line 458
    .line 459
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 460
    .line 461
    .line 462
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 463
    .line 464
    .line 465
    move-result-object p1

    .line 466
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 467
    .line 468
    .line 469
    :cond_17
    iget-object p1, p0, Lkh;->e:Luf;

    .line 470
    .line 471
    iget-object p2, p0, Lkh;->f:Lb7;

    .line 472
    .line 473
    invoke-virtual {p0, p1, p2}, Lkh;->c(Luf;Lb7;)V

    .line 474
    .line 475
    .line 476
    return-void
.end method

.method public final b(Llf;Lwd0;)V
    .locals 4

    .line 1
    const-string v0, "Ignoring graph state update "

    .line 2
    .line 3
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lkh;->a:Ljava/lang/Object;

    .line 7
    .line 8
    monitor-enter v1

    .line 9
    :try_start_0
    iget-boolean v2, p0, Lkh;->g:Z

    .line 10
    .line 11
    if-eqz v2, :cond_1

    .line 12
    .line 13
    invoke-static {}, Lnf2;->i()Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    if-eqz p0, :cond_0

    .line 18
    .line 19
    const-string p0, "CXCP"

    .line 20
    .line 21
    new-instance p1, Ljava/lang/StringBuilder;

    .line 22
    .line 23
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    const-string p2, " on removed camera."

    .line 30
    .line 31
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    .line 40
    .line 41
    goto :goto_0

    .line 42
    :catchall_0
    move-exception p0

    .line 43
    goto :goto_1

    .line 44
    :cond_0
    :goto_0
    monitor-exit v1

    .line 45
    return-void

    .line 46
    :cond_1
    :try_start_1
    const-string v0, "CXCP"

    .line 47
    .line 48
    invoke-static {v0}, Lnf2;->e(Ljava/lang/String;)Z

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    if-eqz v0, :cond_2

    .line 53
    .line 54
    const-string v0, "CXCP"

    .line 55
    .line 56
    new-instance v2, Ljava/lang/StringBuilder;

    .line 57
    .line 58
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 59
    .line 60
    .line 61
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    const-string v3, " state updated to "

    .line 65
    .line 66
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v2

    .line 76
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    .line 78
    .line 79
    :cond_2
    invoke-virtual {p0, p1, p2}, Lkh;->a(Llf;Lwd0;)V

    .line 80
    .line 81
    .line 82
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 83
    .line 84
    monitor-exit v1

    .line 85
    return-void

    .line 86
    :goto_1
    monitor-exit v1

    .line 87
    throw p0
.end method

.method public final c(Luf;Lb7;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lkh;->b:Lmr1;

    .line 2
    .line 3
    iget-object v0, v0, Lmr1;->W:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, Lyr0;

    .line 6
    .line 7
    new-instance v1, Llh0;

    .line 8
    .line 9
    const/4 v2, 0x1

    .line 10
    invoke-direct {v1, v2, p1}, Llh0;-><init>(ILjava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0, v1}, Lyr0;->i(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    sget-object v0, Lih;->a:[I

    .line 20
    .line 21
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    aget v0, v0, v1

    .line 26
    .line 27
    if-eq v0, v2, :cond_4

    .line 28
    .line 29
    const/4 v1, 0x2

    .line 30
    if-eq v0, v1, :cond_3

    .line 31
    .line 32
    const/4 v1, 0x3

    .line 33
    if-eq v0, v1, :cond_2

    .line 34
    .line 35
    const/4 v1, 0x4

    .line 36
    if-eq v0, v1, :cond_1

    .line 37
    .line 38
    const/4 v1, 0x5

    .line 39
    if-ne v0, v1, :cond_0

    .line 40
    .line 41
    sget-object p1, Lfh;->PENDING_OPEN:Lfh;

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_0
    const-string p0, "Unexpected CameraInternal state: "

    .line 45
    .line 46
    invoke-static {p0, p1}, Lb5;->o(Ljava/lang/String;Ljava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :cond_1
    sget-object p1, Lfh;->CLOSING:Lfh;

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_2
    sget-object p1, Lfh;->OPEN:Lfh;

    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_3
    sget-object p1, Lfh;->OPENING:Lfh;

    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_4
    sget-object p1, Lfh;->CLOSED:Lfh;

    .line 60
    .line 61
    :goto_0
    new-instance v0, La7;

    .line 62
    .line 63
    invoke-direct {v0, p1, p2}, La7;-><init>(Lfh;Lb7;)V

    .line 64
    .line 65
    .line 66
    iget-object p1, p0, Lkh;->c:Lyr0;

    .line 67
    .line 68
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 69
    .line 70
    .line 71
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 72
    .line 73
    .line 74
    move-result-object p2

    .line 75
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 76
    .line 77
    .line 78
    move-result-object v1

    .line 79
    invoke-static {p2, v1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    move-result p2

    .line 83
    if-eqz p2, :cond_5

    .line 84
    .line 85
    invoke-virtual {p1, v0}, Lyr0;->l(Ljava/lang/Object;)V

    .line 86
    .line 87
    .line 88
    goto :goto_1

    .line 89
    :cond_5
    invoke-virtual {p1, v0}, Lyr0;->i(Ljava/lang/Object;)V

    .line 90
    .line 91
    .line 92
    :goto_1
    iget-object p1, p0, Lkh;->a:Ljava/lang/Object;

    .line 93
    .line 94
    monitor-enter p1

    .line 95
    :try_start_0
    iget-object p0, p0, Lkh;->h:Ljava/util/LinkedHashMap;

    .line 96
    .line 97
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    invoke-static {p0}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 102
    .line 103
    .line 104
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 105
    monitor-exit p1

    .line 106
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 107
    .line 108
    .line 109
    move-result-object p0

    .line 110
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 111
    .line 112
    .line 113
    move-result p1

    .line 114
    if-eqz p1, :cond_6

    .line 115
    .line 116
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    move-result-object p1

    .line 120
    check-cast p1, Ljava/util/Map$Entry;

    .line 121
    .line 122
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    move-result-object p2

    .line 126
    check-cast p2, Lpo;

    .line 127
    .line 128
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 129
    .line 130
    .line 131
    move-result-object p1

    .line 132
    check-cast p1, Ljava/util/concurrent/Executor;

    .line 133
    .line 134
    new-instance v1, Lc3;

    .line 135
    .line 136
    const/16 v2, 0x8

    .line 137
    .line 138
    invoke-direct {v1, v2, p2, v0}, Lc3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 139
    .line 140
    .line 141
    invoke-interface {p1, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 142
    .line 143
    .line 144
    goto :goto_2

    .line 145
    :cond_6
    return-void

    .line 146
    :catchall_0
    move-exception p0

    .line 147
    monitor-exit p1

    .line 148
    throw p0
.end method
