.class public final synthetic Lwo1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final synthetic W:Lwo1;

.field public static final synthetic X:Lwo1;


# instance fields
.field public final synthetic V:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lwo1;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lwo1;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lwo1;->W:Lwo1;

    .line 8
    .line 9
    new-instance v0, Lwo1;

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    invoke-direct {v0, v1}, Lwo1;-><init>(I)V

    .line 13
    .line 14
    .line 15
    sput-object v0, Lwo1;->X:Lwo1;

    .line 16
    .line 17
    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lwo1;->V:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 4

    .line 1
    iget p0, p0, Lwo1;->V:I

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    packed-switch p0, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    check-cast p1, Ljava/util/Map$Entry;

    .line 8
    .line 9
    check-cast p2, Ljava/util/Map$Entry;

    .line 10
    .line 11
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    check-cast p0, Ljava/lang/Comparable;

    .line 26
    .line 27
    check-cast p1, Ljava/lang/Comparable;

    .line 28
    .line 29
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    .line 34
    .line 35
    invoke-interface {p0, p1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    .line 36
    .line 37
    .line 38
    move-result p0

    .line 39
    return p0

    .line 40
    :pswitch_0
    check-cast p1, Lcom/google/android/gms/common/api/Scope;

    .line 41
    .line 42
    check-cast p2, Lcom/google/android/gms/common/api/Scope;

    .line 43
    .line 44
    iget-object p0, p1, Lcom/google/android/gms/common/api/Scope;->W:Ljava/lang/String;

    .line 45
    .line 46
    iget-object p1, p2, Lcom/google/android/gms/common/api/Scope;->W:Ljava/lang/String;

    .line 47
    .line 48
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    move-result p0

    .line 52
    return p0

    .line 53
    :pswitch_1
    check-cast p1, Lci;

    .line 54
    .line 55
    iget-object p0, p1, Lci;->b:Ljava/util/ArrayList;

    .line 56
    .line 57
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 62
    .line 63
    .line 64
    move-result p1

    .line 65
    if-eqz p1, :cond_4

    .line 66
    .line 67
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    check-cast p1, Lmc1;

    .line 72
    .line 73
    sget-object v1, Lnc1;->k0:Ljava/util/List;

    .line 74
    .line 75
    iget p1, p1, Lmc1;->c:I

    .line 76
    .line 77
    new-instance v2, Ljc1;

    .line 78
    .line 79
    invoke-direct {v2, p1}, Ljc1;-><init>(I)V

    .line 80
    .line 81
    .line 82
    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 83
    .line 84
    .line 85
    move-result p1

    .line 86
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 91
    .line 92
    .line 93
    move-result v1

    .line 94
    if-eqz v1, :cond_1

    .line 95
    .line 96
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    check-cast v1, Lmc1;

    .line 101
    .line 102
    sget-object v2, Lnc1;->k0:Ljava/util/List;

    .line 103
    .line 104
    iget v1, v1, Lmc1;->c:I

    .line 105
    .line 106
    new-instance v3, Ljc1;

    .line 107
    .line 108
    invoke-direct {v3, v1}, Ljc1;-><init>(I)V

    .line 109
    .line 110
    .line 111
    invoke-interface {v2, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 112
    .line 113
    .line 114
    move-result v1

    .line 115
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 116
    .line 117
    .line 118
    move-result-object v1

    .line 119
    invoke-virtual {p1, v1}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    .line 120
    .line 121
    .line 122
    move-result v2

    .line 123
    if-gez v2, :cond_0

    .line 124
    .line 125
    move-object p1, v1

    .line 126
    goto :goto_0

    .line 127
    :cond_1
    check-cast p2, Lci;

    .line 128
    .line 129
    iget-object p0, p2, Lci;->b:Ljava/util/ArrayList;

    .line 130
    .line 131
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 132
    .line 133
    .line 134
    move-result-object p0

    .line 135
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 136
    .line 137
    .line 138
    move-result p2

    .line 139
    if-eqz p2, :cond_4

    .line 140
    .line 141
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 142
    .line 143
    .line 144
    move-result-object p2

    .line 145
    check-cast p2, Lmc1;

    .line 146
    .line 147
    sget-object v0, Lnc1;->k0:Ljava/util/List;

    .line 148
    .line 149
    iget p2, p2, Lmc1;->c:I

    .line 150
    .line 151
    new-instance v1, Ljc1;

    .line 152
    .line 153
    invoke-direct {v1, p2}, Ljc1;-><init>(I)V

    .line 154
    .line 155
    .line 156
    invoke-interface {v0, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 157
    .line 158
    .line 159
    move-result p2

    .line 160
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 161
    .line 162
    .line 163
    move-result-object p2

    .line 164
    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 165
    .line 166
    .line 167
    move-result v0

    .line 168
    if-eqz v0, :cond_3

    .line 169
    .line 170
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 171
    .line 172
    .line 173
    move-result-object v0

    .line 174
    check-cast v0, Lmc1;

    .line 175
    .line 176
    sget-object v1, Lnc1;->k0:Ljava/util/List;

    .line 177
    .line 178
    iget v0, v0, Lmc1;->c:I

    .line 179
    .line 180
    new-instance v2, Ljc1;

    .line 181
    .line 182
    invoke-direct {v2, v0}, Ljc1;-><init>(I)V

    .line 183
    .line 184
    .line 185
    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 186
    .line 187
    .line 188
    move-result v0

    .line 189
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 190
    .line 191
    .line 192
    move-result-object v0

    .line 193
    invoke-virtual {p2, v0}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    .line 194
    .line 195
    .line 196
    move-result v1

    .line 197
    if-gez v1, :cond_2

    .line 198
    .line 199
    move-object p2, v0

    .line 200
    goto :goto_1

    .line 201
    :cond_3
    invoke-virtual {p1, p2}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    .line 202
    .line 203
    .line 204
    move-result v0

    .line 205
    goto :goto_2

    .line 206
    :cond_4
    invoke-static {}, Lb5;->r()V

    .line 207
    .line 208
    .line 209
    :goto_2
    return v0

    .line 210
    :pswitch_2
    check-cast p1, Lci;

    .line 211
    .line 212
    iget-object p0, p1, Lci;->b:Ljava/util/ArrayList;

    .line 213
    .line 214
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 215
    .line 216
    .line 217
    move-result-object p0

    .line 218
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 219
    .line 220
    .line 221
    move-result p1

    .line 222
    if-eqz p1, :cond_9

    .line 223
    .line 224
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 225
    .line 226
    .line 227
    move-result-object p1

    .line 228
    check-cast p1, Lmc1;

    .line 229
    .line 230
    sget-object v1, Lnc1;->i0:Ljava/util/List;

    .line 231
    .line 232
    iget-object p1, p1, Lmc1;->h:Lmo2;

    .line 233
    .line 234
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 235
    .line 236
    .line 237
    invoke-interface {v1, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 238
    .line 239
    .line 240
    move-result p1

    .line 241
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 242
    .line 243
    .line 244
    move-result-object p1

    .line 245
    :cond_5
    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 246
    .line 247
    .line 248
    move-result v1

    .line 249
    if-eqz v1, :cond_6

    .line 250
    .line 251
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 252
    .line 253
    .line 254
    move-result-object v1

    .line 255
    check-cast v1, Lmc1;

    .line 256
    .line 257
    sget-object v2, Lnc1;->i0:Ljava/util/List;

    .line 258
    .line 259
    iget-object v1, v1, Lmc1;->h:Lmo2;

    .line 260
    .line 261
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 262
    .line 263
    .line 264
    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 265
    .line 266
    .line 267
    move-result v1

    .line 268
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 269
    .line 270
    .line 271
    move-result-object v1

    .line 272
    invoke-virtual {p1, v1}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    .line 273
    .line 274
    .line 275
    move-result v2

    .line 276
    if-gez v2, :cond_5

    .line 277
    .line 278
    move-object p1, v1

    .line 279
    goto :goto_3

    .line 280
    :cond_6
    check-cast p2, Lci;

    .line 281
    .line 282
    iget-object p0, p2, Lci;->b:Ljava/util/ArrayList;

    .line 283
    .line 284
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 285
    .line 286
    .line 287
    move-result-object p0

    .line 288
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 289
    .line 290
    .line 291
    move-result p2

    .line 292
    if-eqz p2, :cond_9

    .line 293
    .line 294
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 295
    .line 296
    .line 297
    move-result-object p2

    .line 298
    check-cast p2, Lmc1;

    .line 299
    .line 300
    sget-object v0, Lnc1;->i0:Ljava/util/List;

    .line 301
    .line 302
    iget-object p2, p2, Lmc1;->h:Lmo2;

    .line 303
    .line 304
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 305
    .line 306
    .line 307
    invoke-interface {v0, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 308
    .line 309
    .line 310
    move-result p2

    .line 311
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 312
    .line 313
    .line 314
    move-result-object p2

    .line 315
    :cond_7
    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 316
    .line 317
    .line 318
    move-result v0

    .line 319
    if-eqz v0, :cond_8

    .line 320
    .line 321
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 322
    .line 323
    .line 324
    move-result-object v0

    .line 325
    check-cast v0, Lmc1;

    .line 326
    .line 327
    sget-object v1, Lnc1;->i0:Ljava/util/List;

    .line 328
    .line 329
    iget-object v0, v0, Lmc1;->h:Lmo2;

    .line 330
    .line 331
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 332
    .line 333
    .line 334
    invoke-interface {v1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 335
    .line 336
    .line 337
    move-result v0

    .line 338
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 339
    .line 340
    .line 341
    move-result-object v0

    .line 342
    invoke-virtual {p2, v0}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    .line 343
    .line 344
    .line 345
    move-result v1

    .line 346
    if-gez v1, :cond_7

    .line 347
    .line 348
    move-object p2, v0

    .line 349
    goto :goto_4

    .line 350
    :cond_8
    invoke-virtual {p1, p2}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    .line 351
    .line 352
    .line 353
    move-result v0

    .line 354
    goto :goto_5

    .line 355
    :cond_9
    invoke-static {}, Lb5;->r()V

    .line 356
    .line 357
    .line 358
    :goto_5
    return v0

    .line 359
    :pswitch_3
    check-cast p1, Landroid/util/Size;

    .line 360
    .line 361
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    .line 362
    .line 363
    .line 364
    move-result p0

    .line 365
    int-to-long v0, p0

    .line 366
    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    .line 367
    .line 368
    .line 369
    move-result p0

    .line 370
    int-to-long p0, p0

    .line 371
    mul-long/2addr v0, p0

    .line 372
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 373
    .line 374
    .line 375
    move-result-object p0

    .line 376
    check-cast p2, Landroid/util/Size;

    .line 377
    .line 378
    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    .line 379
    .line 380
    .line 381
    move-result p1

    .line 382
    int-to-long v0, p1

    .line 383
    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    .line 384
    .line 385
    .line 386
    move-result p1

    .line 387
    int-to-long p1, p1

    .line 388
    mul-long/2addr v0, p1

    .line 389
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 390
    .line 391
    .line 392
    move-result-object p1

    .line 393
    invoke-interface {p0, p1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    .line 394
    .line 395
    .line 396
    move-result p0

    .line 397
    return p0

    .line 398
    :pswitch_4
    check-cast p1, Lbv0;

    .line 399
    .line 400
    iget-object p0, p1, Lbv0;->V:Ljava/lang/Object;

    .line 401
    .line 402
    check-cast p0, Ljava/lang/String;

    .line 403
    .line 404
    check-cast p2, Lbv0;

    .line 405
    .line 406
    iget-object p1, p2, Lbv0;->V:Ljava/lang/Object;

    .line 407
    .line 408
    check-cast p1, Ljava/lang/String;

    .line 409
    .line 410
    if-nez p0, :cond_b

    .line 411
    .line 412
    if-nez p1, :cond_a

    .line 413
    .line 414
    goto :goto_6

    .line 415
    :cond_a
    const/4 v0, -0x1

    .line 416
    goto :goto_6

    .line 417
    :cond_b
    if-nez p1, :cond_c

    .line 418
    .line 419
    const/4 v0, 0x1

    .line 420
    goto :goto_6

    .line 421
    :cond_c
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/Object;)I

    .line 422
    .line 423
    .line 424
    move-result v0

    .line 425
    :goto_6
    return v0

    .line 426
    :pswitch_5
    check-cast p1, Ly10;

    .line 427
    .line 428
    check-cast p2, Ly10;

    .line 429
    .line 430
    iget-object p0, p1, Ly10;->V:Ljava/lang/String;

    .line 431
    .line 432
    iget-object v0, p2, Ly10;->V:Ljava/lang/String;

    .line 433
    .line 434
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 435
    .line 436
    .line 437
    move-result p0

    .line 438
    if-nez p0, :cond_d

    .line 439
    .line 440
    iget-object p0, p1, Ly10;->V:Ljava/lang/String;

    .line 441
    .line 442
    iget-object p1, p2, Ly10;->V:Ljava/lang/String;

    .line 443
    .line 444
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 445
    .line 446
    .line 447
    move-result p0

    .line 448
    goto :goto_7

    .line 449
    :cond_d
    invoke-virtual {p1}, Ly10;->b()J

    .line 450
    .line 451
    .line 452
    move-result-wide p0

    .line 453
    invoke-virtual {p2}, Ly10;->b()J

    .line 454
    .line 455
    .line 456
    move-result-wide v0

    .line 457
    cmp-long p0, p0, v0

    .line 458
    .line 459
    :goto_7
    return p0

    .line 460
    :pswitch_6
    check-cast p1, Lcom/google/android/gms/common/api/Scope;

    .line 461
    .line 462
    check-cast p2, Lcom/google/android/gms/common/api/Scope;

    .line 463
    .line 464
    iget-object p0, p1, Lcom/google/android/gms/common/api/Scope;->W:Ljava/lang/String;

    .line 465
    .line 466
    iget-object p1, p2, Lcom/google/android/gms/common/api/Scope;->W:Ljava/lang/String;

    .line 467
    .line 468
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 469
    .line 470
    .line 471
    move-result p0

    .line 472
    return p0

    .line 473
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
