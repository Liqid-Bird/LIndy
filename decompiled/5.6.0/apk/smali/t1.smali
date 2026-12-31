.class public final synthetic Lt1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lj90;


# instance fields
.field public final synthetic V:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 9
    iput p1, p0, Lt1;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld50;)V
    .locals 0

    .line 1
    const/16 p1, 0xd

    .line 2
    .line 3
    iput p1, p0, Lt1;->V:I

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 6

    .line 1
    iget p0, p0, Lt1;->V:I

    .line 2
    .line 3
    const-string v0, "a"

    .line 4
    .line 5
    const-class v1, Lr50;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x1

    .line 9
    packed-switch p0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    const-string p0, ""

    .line 13
    .line 14
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    .line 15
    .line 16
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    const-string v1, "get"

    .line 21
    .line 22
    const-class v2, Ljava/lang/String;

    .line 23
    .line 24
    filled-new-array {v2, v2}, [Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    const-string v2, "ro.build.backported_fixes.alias_bitset.long_list"

    .line 33
    .line 34
    filled-new-array {v2, p0}, [Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    .line 44
    .line 45
    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 46
    .line 47
    move-object p0, v0

    .line 48
    :catch_0
    new-instance v0, Lcn0;

    .line 49
    .line 50
    const/16 v1, 0xa

    .line 51
    .line 52
    invoke-direct {v0, v1}, Lcn0;-><init>(I)V

    .line 53
    .line 54
    .line 55
    new-array v1, v3, [C

    .line 56
    .line 57
    const/16 v2, 0x2c

    .line 58
    .line 59
    const/4 v3, 0x0

    .line 60
    aput-char v2, v1, v3

    .line 61
    .line 62
    invoke-static {p0, v1}, Lgd1;->m(Ljava/lang/String;[C)Ljava/util/List;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 71
    .line 72
    .line 73
    move-result v1

    .line 74
    if-eqz v1, :cond_0

    .line 75
    .line 76
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    check-cast v1, Ljava/lang/String;

    .line 81
    .line 82
    :try_start_1
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 83
    .line 84
    .line 85
    move-result-wide v1

    .line 86
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    invoke-virtual {v0, v1}, Lcn0;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 91
    .line 92
    .line 93
    goto :goto_0

    .line 94
    :catch_1
    :cond_0
    invoke-static {v0}, Lgm;->a(Lcn0;)Lcn0;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 99
    .line 100
    .line 101
    invoke-virtual {p0}, Lr;->a()I

    .line 102
    .line 103
    .line 104
    move-result v0

    .line 105
    new-array v0, v0, [J

    .line 106
    .line 107
    invoke-virtual {p0, v3}, Lcn0;->listIterator(I)Ljava/util/ListIterator;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    move v1, v3

    .line 112
    :goto_1
    move-object v2, p0

    .line 113
    check-cast v2, Lan0;

    .line 114
    .line 115
    invoke-virtual {v2}, Lan0;->hasNext()Z

    .line 116
    .line 117
    .line 118
    move-result v4

    .line 119
    if-eqz v4, :cond_1

    .line 120
    .line 121
    invoke-virtual {v2}, Lan0;->next()Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object v2

    .line 125
    check-cast v2, Ljava/lang/Number;

    .line 126
    .line 127
    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    .line 128
    .line 129
    .line 130
    move-result-wide v4

    .line 131
    add-int/lit8 v2, v1, 0x1

    .line 132
    .line 133
    aput-wide v4, v0, v1

    .line 134
    .line 135
    move v1, v2

    .line 136
    goto :goto_1

    .line 137
    :cond_1
    invoke-static {v0}, Ljava/util/BitSet;->valueOf([J)Ljava/util/BitSet;

    .line 138
    .line 139
    .line 140
    move-result-object p0

    .line 141
    invoke-virtual {p0}, Ljava/util/BitSet;->size()I

    .line 142
    .line 143
    .line 144
    move-result v0

    .line 145
    if-nez v0, :cond_2

    .line 146
    .line 147
    sget-object p0, Llz;->V:Llz;

    .line 148
    .line 149
    goto :goto_4

    .line 150
    :cond_2
    new-instance v1, Lj61;

    .line 151
    .line 152
    invoke-direct {v1, v0}, Lj61;-><init>(I)V

    .line 153
    .line 154
    .line 155
    :goto_2
    if-ltz v3, :cond_5

    .line 156
    .line 157
    invoke-virtual {p0, v3}, Ljava/util/BitSet;->get(I)Z

    .line 158
    .line 159
    .line 160
    move-result v0

    .line 161
    if-eqz v0, :cond_3

    .line 162
    .line 163
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 164
    .line 165
    .line 166
    move-result-object v0

    .line 167
    invoke-virtual {v1, v0}, Lj61;->add(Ljava/lang/Object;)Z

    .line 168
    .line 169
    .line 170
    :cond_3
    const v0, 0x7fffffff

    .line 171
    .line 172
    .line 173
    if-ne v3, v0, :cond_4

    .line 174
    .line 175
    goto :goto_3

    .line 176
    :cond_4
    add-int/lit8 v3, v3, 0x1

    .line 177
    .line 178
    invoke-virtual {p0, v3}, Ljava/util/BitSet;->nextSetBit(I)I

    .line 179
    .line 180
    .line 181
    move-result v3

    .line 182
    goto :goto_2

    .line 183
    :cond_5
    :goto_3
    iget-object p0, v1, Lj61;->V:Luo0;

    .line 184
    .line 185
    invoke-virtual {p0}, Luo0;->b()Luo0;

    .line 186
    .line 187
    .line 188
    iget p0, p0, Luo0;->d0:I

    .line 189
    .line 190
    if-lez p0, :cond_6

    .line 191
    .line 192
    move-object p0, v1

    .line 193
    goto :goto_4

    .line 194
    :cond_6
    sget-object p0, Lj61;->W:Lj61;

    .line 195
    .line 196
    :goto_4
    return-object p0

    .line 197
    :pswitch_0
    const/high16 p0, 0x2000000

    .line 198
    .line 199
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 200
    .line 201
    .line 202
    move-result-object p0

    .line 203
    return-object p0

    .line 204
    :pswitch_1
    :try_start_2
    invoke-virtual {v1, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 205
    .line 206
    .line 207
    move-result-object v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 208
    :catch_2
    return-object v2

    .line 209
    :pswitch_2
    :try_start_3
    invoke-virtual {v1, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 210
    .line 211
    .line 212
    move-result-object v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 213
    :catch_3
    return-object v2

    .line 214
    :pswitch_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 215
    .line 216
    return-object p0

    .line 217
    :pswitch_4
    sget-object p0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 218
    .line 219
    const-string v0, "google"

    .line 220
    .line 221
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 222
    .line 223
    .line 224
    move-result p0

    .line 225
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 226
    .line 227
    .line 228
    move-result-object p0

    .line 229
    return-object p0

    .line 230
    :pswitch_5
    new-instance p0, Lxp0;

    .line 231
    .line 232
    const/4 v0, 0x2

    .line 233
    invoke-direct {p0, v0}, Lxp0;-><init>(I)V

    .line 234
    .line 235
    .line 236
    return-object p0

    .line 237
    :pswitch_6
    new-instance p0, Ljava/util/ArrayList;

    .line 238
    .line 239
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 240
    .line 241
    .line 242
    new-instance v0, Lyd1;

    .line 243
    .line 244
    invoke-direct {v0}, Lyd1;-><init>()V

    .line 245
    .line 246
    .line 247
    sget-object v1, Lde1;->e:Ltc1;

    .line 248
    .line 249
    sget-object v1, Lbe1;->PRIV:Lbe1;

    .line 250
    .line 251
    sget-object v2, Lzd1;->S1080P_16_9:Lzd1;

    .line 252
    .line 253
    sget-object v3, Lde1;->e:Ltc1;

    .line 254
    .line 255
    invoke-static {v1, v2, v3}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 256
    .line 257
    .line 258
    move-result-object v4

    .line 259
    invoke-static {v0, v4, v1, v2, v3}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 260
    .line 261
    .line 262
    invoke-static {p0, v0}, Lgp;->d(Ljava/util/ArrayList;Lyd1;)Lyd1;

    .line 263
    .line 264
    .line 265
    move-result-object v0

    .line 266
    invoke-static {v1, v2, v3}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 267
    .line 268
    .line 269
    move-result-object v4

    .line 270
    invoke-virtual {v0, v4}, Lyd1;->a(Lde1;)V

    .line 271
    .line 272
    .line 273
    sget-object v4, Lzd1;->S1440P_16_9:Lzd1;

    .line 274
    .line 275
    invoke-static {v1, v4, v3}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 276
    .line 277
    .line 278
    move-result-object v4

    .line 279
    invoke-virtual {v0, v4}, Lyd1;->a(Lde1;)V

    .line 280
    .line 281
    .line 282
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 283
    .line 284
    .line 285
    new-instance v0, Lyd1;

    .line 286
    .line 287
    invoke-direct {v0}, Lyd1;-><init>()V

    .line 288
    .line 289
    .line 290
    invoke-static {v1, v2, v3}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 291
    .line 292
    .line 293
    move-result-object v4

    .line 294
    invoke-virtual {v0, v4}, Lyd1;->a(Lde1;)V

    .line 295
    .line 296
    .line 297
    sget-object v4, Lzd1;->UHD:Lzd1;

    .line 298
    .line 299
    invoke-static {v1, v4, v3}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 300
    .line 301
    .line 302
    move-result-object v4

    .line 303
    invoke-virtual {v0, v4}, Lyd1;->a(Lde1;)V

    .line 304
    .line 305
    .line 306
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 307
    .line 308
    .line 309
    new-instance v0, Lyd1;

    .line 310
    .line 311
    invoke-direct {v0}, Lyd1;-><init>()V

    .line 312
    .line 313
    .line 314
    invoke-static {v1, v2, v3}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 315
    .line 316
    .line 317
    move-result-object v4

    .line 318
    invoke-virtual {v0, v4}, Lyd1;->a(Lde1;)V

    .line 319
    .line 320
    .line 321
    sget-object v4, Lbe1;->YUV:Lbe1;

    .line 322
    .line 323
    invoke-static {v4, v2, v3}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 324
    .line 325
    .line 326
    move-result-object v4

    .line 327
    invoke-static {v0, v4, v1, v2, v3}, Lgp;->u(Lyd1;Lde1;Lbe1;Lzd1;Ltc1;)V

    .line 328
    .line 329
    .line 330
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 331
    .line 332
    .line 333
    return-object p0

    .line 334
    :pswitch_7
    sget-object p0, Lzd0;->a:Lcf1;

    .line 335
    .line 336
    new-instance p0, Ljava/util/ArrayList;

    .line 337
    .line 338
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 339
    .line 340
    .line 341
    new-instance v0, Lyd1;

    .line 342
    .line 343
    invoke-direct {v0}, Lyd1;-><init>()V

    .line 344
    .line 345
    .line 346
    sget-object v1, Lde1;->e:Ltc1;

    .line 347
    .line 348
    sget-object v1, Lbe1;->PRIV:Lbe1;

    .line 349
    .line 350
    sget-object v2, Lzd1;->S1080P_16_9:Lzd1;

    .line 351
    .line 352
    sget-object v3, Lde1;->e:Ltc1;

    .line 353
    .line 354
    invoke-static {v1, v2, v3}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 355
    .line 356
    .line 357
    move-result-object v4

    .line 358
    invoke-virtual {v0, v4}, Lyd1;->a(Lde1;)V

    .line 359
    .line 360
    .line 361
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 362
    .line 363
    .line 364
    new-instance v0, Lyd1;

    .line 365
    .line 366
    invoke-direct {v0}, Lyd1;-><init>()V

    .line 367
    .line 368
    .line 369
    sget-object v4, Lzd1;->S720P_16_9:Lzd1;

    .line 370
    .line 371
    invoke-static {v1, v4, v3}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 372
    .line 373
    .line 374
    move-result-object v1

    .line 375
    invoke-virtual {v0, v1}, Lyd1;->a(Lde1;)V

    .line 376
    .line 377
    .line 378
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 379
    .line 380
    .line 381
    sget-object v0, Lzd1;->MAXIMUM_16_9:Lzd1;

    .line 382
    .line 383
    invoke-static {v2, v0}, Lzd0;->a(Lzd1;Lzd1;)Ljava/util/ArrayList;

    .line 384
    .line 385
    .line 386
    move-result-object v1

    .line 387
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 388
    .line 389
    .line 390
    sget-object v1, Lzd1;->UHD:Lzd1;

    .line 391
    .line 392
    invoke-static {v2, v1}, Lzd0;->a(Lzd1;Lzd1;)Ljava/util/ArrayList;

    .line 393
    .line 394
    .line 395
    move-result-object v3

    .line 396
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 397
    .line 398
    .line 399
    sget-object v3, Lzd1;->S1440P_16_9:Lzd1;

    .line 400
    .line 401
    invoke-static {v2, v3}, Lzd0;->a(Lzd1;Lzd1;)Ljava/util/ArrayList;

    .line 402
    .line 403
    .line 404
    move-result-object v3

    .line 405
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 406
    .line 407
    .line 408
    invoke-static {v2, v2}, Lzd0;->a(Lzd1;Lzd1;)Ljava/util/ArrayList;

    .line 409
    .line 410
    .line 411
    move-result-object v3

    .line 412
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 413
    .line 414
    .line 415
    invoke-static {v4, v0}, Lzd0;->a(Lzd1;Lzd1;)Ljava/util/ArrayList;

    .line 416
    .line 417
    .line 418
    move-result-object v0

    .line 419
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 420
    .line 421
    .line 422
    invoke-static {v4, v1}, Lzd0;->a(Lzd1;Lzd1;)Ljava/util/ArrayList;

    .line 423
    .line 424
    .line 425
    move-result-object v0

    .line 426
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 427
    .line 428
    .line 429
    invoke-static {v4, v2}, Lzd0;->a(Lzd1;Lzd1;)Ljava/util/ArrayList;

    .line 430
    .line 431
    .line 432
    move-result-object v0

    .line 433
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 434
    .line 435
    .line 436
    sget-object v0, Lzd1;->X_VGA:Lzd1;

    .line 437
    .line 438
    sget-object v1, Lzd1;->MAXIMUM_4_3:Lzd1;

    .line 439
    .line 440
    invoke-static {v0, v1}, Lzd0;->a(Lzd1;Lzd1;)Ljava/util/ArrayList;

    .line 441
    .line 442
    .line 443
    move-result-object v0

    .line 444
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 445
    .line 446
    .line 447
    sget-object v0, Lzd1;->S1080P_4_3:Lzd1;

    .line 448
    .line 449
    invoke-static {v0, v1}, Lzd0;->a(Lzd1;Lzd1;)Ljava/util/ArrayList;

    .line 450
    .line 451
    .line 452
    move-result-object v0

    .line 453
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 454
    .line 455
    .line 456
    return-object p0

    .line 457
    :pswitch_8
    new-instance p0, Lxp0;

    .line 458
    .line 459
    const/4 v0, 0x3

    .line 460
    invoke-direct {p0, v0}, Lxp0;-><init>(I)V

    .line 461
    .line 462
    .line 463
    return-object p0

    .line 464
    :pswitch_9
    new-instance p0, Lxp0;

    .line 465
    .line 466
    invoke-direct {p0, v3}, Lxp0;-><init>(I)V

    .line 467
    .line 468
    .line 469
    return-object p0

    .line 470
    :pswitch_a
    new-instance p0, Lt01;

    .line 471
    .line 472
    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession;-><init>()V

    .line 473
    .line 474
    .line 475
    return-object p0

    .line 476
    :pswitch_b
    sget-object p0, Landroidx/camera/core/internal/compat/quirk/BackportedFixQuirk;->a:Lcf1;

    .line 477
    .line 478
    new-instance p0, Lz8;

    .line 479
    .line 480
    invoke-direct {p0}, Lz8;-><init>()V

    .line 481
    .line 482
    .line 483
    return-object p0

    .line 484
    :pswitch_c
    sget-object p0, Lzz0;->V:Lt;

    .line 485
    .line 486
    sget-object p0, Lzz0;->V:Lt;

    .line 487
    .line 488
    invoke-virtual {p0}, Lt;->a()Ljava/util/Random;

    .line 489
    .line 490
    .line 491
    move-result-object p0

    .line 492
    const/high16 v0, 0x7fff0000

    .line 493
    .line 494
    invoke-virtual {p0, v0}, Ljava/util/Random;->nextInt(I)I

    .line 495
    .line 496
    .line 497
    move-result p0

    .line 498
    const/high16 v0, 0x10000

    .line 499
    .line 500
    add-int/2addr p0, v0

    .line 501
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 502
    .line 503
    .line 504
    move-result-object p0

    .line 505
    return-object p0

    .line 506
    nop

    .line 507
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
