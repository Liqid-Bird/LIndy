.class public final Lff;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lky0;


# instance fields
.field public final V:I

.field public final W:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 33
    iput v0, p0, Lff;->V:I

    const/4 v0, 0x0

    .line 34
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lff;->W:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(ILef;)V
    .locals 0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput p1, p0, Lff;->V:I

    .line 31
    iput-object p2, p0, Lff;->W:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 28
    iput-object p2, p0, Lff;->W:Ljava/lang/Object;

    iput p1, p0, Lff;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(I[Lhk0;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput p1, p0, Lff;->V:I

    .line 27
    iput-object p2, p0, Lff;->W:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lhg;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lff;->W:Ljava/lang/Object;

    .line 5
    .line 6
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    invoke-virtual {p1}, Ljava/lang/Runtime;->availableProcessors()I

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    add-int/lit8 p1, p1, -0x2

    .line 15
    .line 16
    const/4 v0, 0x4

    .line 17
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    iput p1, p0, Lff;->V:I

    .line 22
    .line 23
    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;)V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput v0, p0, Lff;->V:I

    .line 37
    iput-object p1, p0, Lff;->W:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lmo;I)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lkg2;->f(Ljava/lang/Object;)V

    iput-object p1, p0, Lff;->W:Ljava/lang/Object;

    iput p2, p0, Lff;->V:I

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lff;->W:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Lgt;

    .line 6
    .line 7
    const/16 v2, 0x8

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    iget v0, v0, Lff;->V:I

    .line 11
    .line 12
    packed-switch v0, :pswitch_data_0

    .line 13
    .line 14
    .line 15
    new-instance v1, Ljava/lang/AssertionError;

    .line 16
    .line 17
    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(I)V

    .line 18
    .line 19
    .line 20
    throw v1

    .line 21
    :pswitch_0
    new-instance v0, Lgo;

    .line 22
    .line 23
    invoke-direct {v0}, Lgo;-><init>()V

    .line 24
    .line 25
    .line 26
    return-object v0

    .line 27
    :pswitch_1
    new-instance v0, Lgi;

    .line 28
    .line 29
    invoke-direct {v0}, Lgi;-><init>()V

    .line 30
    .line 31
    .line 32
    return-object v0

    .line 33
    :pswitch_2
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    iget-object v0, v1, Lgt;->f:Lky0;

    .line 37
    .line 38
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    check-cast v0, Log1;

    .line 43
    .line 44
    iget-object v1, v1, Lgt;->w:Lky0;

    .line 45
    .line 46
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    check-cast v1, Lhd;

    .line 51
    .line 52
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 53
    .line 54
    .line 55
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 56
    .line 57
    .line 58
    new-instance v0, Lrg;

    .line 59
    .line 60
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 61
    .line 62
    .line 63
    return-object v0

    .line 64
    :pswitch_3
    new-instance v0, Lwc;

    .line 65
    .line 66
    iget-object v2, v1, Lgt;->f:Lky0;

    .line 67
    .line 68
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v2

    .line 72
    check-cast v2, Log1;

    .line 73
    .line 74
    iget-object v3, v1, Lgt;->p:Lky0;

    .line 75
    .line 76
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v3

    .line 80
    check-cast v3, Ldd;

    .line 81
    .line 82
    iget-object v1, v1, Lgt;->s:Lky0;

    .line 83
    .line 84
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object v1

    .line 88
    check-cast v1, Lr21;

    .line 89
    .line 90
    invoke-direct {v0, v2, v3, v1}, Lwc;-><init>(Log1;Ldd;Lr21;)V

    .line 91
    .line 92
    .line 93
    return-object v0

    .line 94
    :pswitch_4
    new-instance v0, Lu5;

    .line 95
    .line 96
    iget-object v2, v1, Lgt;->f:Lky0;

    .line 97
    .line 98
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object v2

    .line 102
    check-cast v2, Log1;

    .line 103
    .line 104
    iget-object v3, v1, Lgt;->e:Lky0;

    .line 105
    .line 106
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v3

    .line 110
    check-cast v3, Lpg;

    .line 111
    .line 112
    iget-object v1, v1, Lgt;->d:Lky0;

    .line 113
    .line 114
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object v1

    .line 118
    check-cast v1, Lsi0;

    .line 119
    .line 120
    invoke-direct {v0, v2, v3, v1}, Lu5;-><init>(Log1;Lpg;Lsi0;)V

    .line 121
    .line 122
    .line 123
    return-object v0

    .line 124
    :pswitch_5
    invoke-virtual {v1}, Lgt;->a()Landroid/content/Context;

    .line 125
    .line 126
    .line 127
    move-result-object v0

    .line 128
    const-string v1, "device_policy"

    .line 129
    .line 130
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    move-result-object v0

    .line 134
    new-instance v1, Ls2;

    .line 135
    .line 136
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 137
    .line 138
    .line 139
    check-cast v0, Landroid/app/admin/DevicePolicyManager;

    .line 140
    .line 141
    invoke-direct {v1, v0}, Ls2;-><init>(Landroid/app/admin/DevicePolicyManager;)V

    .line 142
    .line 143
    .line 144
    return-object v1

    .line 145
    :pswitch_6
    iget-object v0, v1, Lgt;->a:Lmr1;

    .line 146
    .line 147
    new-instance v0, Lwc1;

    .line 148
    .line 149
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 150
    .line 151
    .line 152
    return-object v0

    .line 153
    :pswitch_7
    new-instance v0, Ldd;

    .line 154
    .line 155
    iget-object v2, v1, Lgt;->n:Lky0;

    .line 156
    .line 157
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 158
    .line 159
    .line 160
    move-result-object v2

    .line 161
    check-cast v2, Lbd;

    .line 162
    .line 163
    iget-object v1, v1, Lgt;->o:Lky0;

    .line 164
    .line 165
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 166
    .line 167
    .line 168
    move-result-object v1

    .line 169
    check-cast v1, Lwc1;

    .line 170
    .line 171
    invoke-direct {v0, v2, v1}, Ldd;-><init>(Lbd;Lwc1;)V

    .line 172
    .line 173
    .line 174
    return-object v0

    .line 175
    :pswitch_8
    new-instance v3, Lr21;

    .line 176
    .line 177
    new-instance v4, Luh;

    .line 178
    .line 179
    new-instance v5, Lao;

    .line 180
    .line 181
    iget-object v0, v1, Lgt;->g:Lky0;

    .line 182
    .line 183
    iget-object v2, v1, Lgt;->a:Lmr1;

    .line 184
    .line 185
    iget-object v6, v1, Lgt;->f:Lky0;

    .line 186
    .line 187
    invoke-interface {v6}, Lly0;->get()Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object v6

    .line 191
    check-cast v6, Log1;

    .line 192
    .line 193
    invoke-direct {v5, v0, v6}, Lao;-><init>(Lly0;Log1;)V

    .line 194
    .line 195
    .line 196
    iget-object v0, v1, Lgt;->n:Lky0;

    .line 197
    .line 198
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 199
    .line 200
    .line 201
    move-result-object v0

    .line 202
    move-object v6, v0

    .line 203
    check-cast v6, Lbd;

    .line 204
    .line 205
    iget-object v0, v1, Lgt;->i:Lky0;

    .line 206
    .line 207
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 208
    .line 209
    .line 210
    move-result-object v0

    .line 211
    move-object v7, v0

    .line 212
    check-cast v7, Lyc;

    .line 213
    .line 214
    iget-object v0, v1, Lgt;->p:Lky0;

    .line 215
    .line 216
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    move-result-object v0

    .line 220
    move-object v8, v0

    .line 221
    check-cast v8, Ldd;

    .line 222
    .line 223
    iget-object v0, v1, Lgt;->m:Lky0;

    .line 224
    .line 225
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 226
    .line 227
    .line 228
    move-result-object v0

    .line 229
    move-object v9, v0

    .line 230
    check-cast v9, Lff1;

    .line 231
    .line 232
    iget-object v0, v2, Lmr1;->W:Ljava/lang/Object;

    .line 233
    .line 234
    check-cast v0, Lfg;

    .line 235
    .line 236
    iget-object v10, v0, Lfg;->e:Leg;

    .line 237
    .line 238
    iget-object v0, v1, Lgt;->f:Lky0;

    .line 239
    .line 240
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 241
    .line 242
    .line 243
    move-result-object v0

    .line 244
    move-object v11, v0

    .line 245
    check-cast v11, Log1;

    .line 246
    .line 247
    invoke-direct/range {v4 .. v11}, Luh;-><init>(Lao;Lbd;Lyc;Ldd;Lff1;Leg;Log1;)V

    .line 248
    .line 249
    .line 250
    iget-object v0, v1, Lgt;->i:Lky0;

    .line 251
    .line 252
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 253
    .line 254
    .line 255
    move-result-object v0

    .line 256
    move-object v5, v0

    .line 257
    check-cast v5, Lyc;

    .line 258
    .line 259
    new-instance v6, Lx0;

    .line 260
    .line 261
    iget-object v0, v1, Lgt;->g:Lky0;

    .line 262
    .line 263
    iget-object v7, v1, Lgt;->f:Lky0;

    .line 264
    .line 265
    invoke-interface {v7}, Lly0;->get()Ljava/lang/Object;

    .line 266
    .line 267
    .line 268
    move-result-object v7

    .line 269
    check-cast v7, Log1;

    .line 270
    .line 271
    iget-object v8, v1, Lgt;->d:Lky0;

    .line 272
    .line 273
    invoke-interface {v8}, Lly0;->get()Ljava/lang/Object;

    .line 274
    .line 275
    .line 276
    move-result-object v8

    .line 277
    check-cast v8, Lsi0;

    .line 278
    .line 279
    invoke-direct {v6, v0, v7, v8}, Lx0;-><init>(Lly0;Log1;Lsi0;)V

    .line 280
    .line 281
    .line 282
    iget-object v0, v1, Lgt;->m:Lky0;

    .line 283
    .line 284
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 285
    .line 286
    .line 287
    move-result-object v0

    .line 288
    move-object v7, v0

    .line 289
    check-cast v7, Lff1;

    .line 290
    .line 291
    iget-object v0, v1, Lgt;->q:Lky0;

    .line 292
    .line 293
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 294
    .line 295
    .line 296
    move-result-object v0

    .line 297
    move-object v8, v0

    .line 298
    check-cast v8, Ls2;

    .line 299
    .line 300
    iget-object v0, v1, Lgt;->r:Lky0;

    .line 301
    .line 302
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 303
    .line 304
    .line 305
    move-result-object v0

    .line 306
    move-object v9, v0

    .line 307
    check-cast v9, Lu5;

    .line 308
    .line 309
    iget-object v0, v2, Lmr1;->W:Ljava/lang/Object;

    .line 310
    .line 311
    check-cast v0, Lfg;

    .line 312
    .line 313
    iget-object v10, v0, Lfg;->e:Leg;

    .line 314
    .line 315
    iget-object v0, v1, Lgt;->f:Lky0;

    .line 316
    .line 317
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 318
    .line 319
    .line 320
    move-result-object v0

    .line 321
    move-object v11, v0

    .line 322
    check-cast v11, Log1;

    .line 323
    .line 324
    invoke-direct/range {v3 .. v11}, Lr21;-><init>(Luh;Lyc;Lx0;Lff1;Ls2;Lu5;Leg;Log1;)V

    .line 325
    .line 326
    .line 327
    return-object v3

    .line 328
    :pswitch_9
    new-instance v4, Lbz0;

    .line 329
    .line 330
    iget-object v0, v1, Lgt;->l:Lky0;

    .line 331
    .line 332
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 333
    .line 334
    .line 335
    move-result-object v0

    .line 336
    move-object v5, v0

    .line 337
    check-cast v5, Lgv0;

    .line 338
    .line 339
    iget-object v0, v1, Lgt;->s:Lky0;

    .line 340
    .line 341
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 342
    .line 343
    .line 344
    move-result-object v0

    .line 345
    move-object v6, v0

    .line 346
    check-cast v6, Lr21;

    .line 347
    .line 348
    iget-object v0, v1, Lgt;->t:Lky0;

    .line 349
    .line 350
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 351
    .line 352
    .line 353
    move-result-object v0

    .line 354
    move-object v7, v0

    .line 355
    check-cast v7, Lwc;

    .line 356
    .line 357
    iget-object v0, v1, Lgt;->i:Lky0;

    .line 358
    .line 359
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 360
    .line 361
    .line 362
    move-result-object v0

    .line 363
    move-object v8, v0

    .line 364
    check-cast v8, Lyc;

    .line 365
    .line 366
    iget-object v0, v1, Lgt;->f:Lky0;

    .line 367
    .line 368
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 369
    .line 370
    .line 371
    move-result-object v0

    .line 372
    move-object v9, v0

    .line 373
    check-cast v9, Log1;

    .line 374
    .line 375
    invoke-direct/range {v4 .. v9}, Lbz0;-><init>(Lgv0;Lr21;Lwc;Lyc;Log1;)V

    .line 376
    .line 377
    .line 378
    return-object v4

    .line 379
    :pswitch_a
    new-instance v0, Lff1;

    .line 380
    .line 381
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 382
    .line 383
    .line 384
    return-object v0

    .line 385
    :pswitch_b
    new-instance v0, Lgv0;

    .line 386
    .line 387
    invoke-virtual {v1}, Lgt;->a()Landroid/content/Context;

    .line 388
    .line 389
    .line 390
    move-result-object v1

    .line 391
    invoke-direct {v0, v1}, Lgv0;-><init>(Landroid/content/Context;)V

    .line 392
    .line 393
    .line 394
    return-object v0

    .line 395
    :pswitch_c
    new-instance v2, Lbd;

    .line 396
    .line 397
    invoke-virtual {v1}, Lgt;->a()Landroid/content/Context;

    .line 398
    .line 399
    .line 400
    move-result-object v3

    .line 401
    iget-object v0, v1, Lgt;->f:Lky0;

    .line 402
    .line 403
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 404
    .line 405
    .line 406
    move-result-object v0

    .line 407
    move-object v4, v0

    .line 408
    check-cast v4, Log1;

    .line 409
    .line 410
    iget-object v0, v1, Lgt;->l:Lky0;

    .line 411
    .line 412
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 413
    .line 414
    .line 415
    move-result-object v0

    .line 416
    move-object v5, v0

    .line 417
    check-cast v5, Lgv0;

    .line 418
    .line 419
    iget-object v0, v1, Lgt;->a:Lmr1;

    .line 420
    .line 421
    iget-object v0, v0, Lmr1;->W:Ljava/lang/Object;

    .line 422
    .line 423
    check-cast v0, Lfg;

    .line 424
    .line 425
    iget-object v6, v0, Lfg;->c:Lao;

    .line 426
    .line 427
    iget-object v0, v1, Lgt;->m:Lky0;

    .line 428
    .line 429
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 430
    .line 431
    .line 432
    move-result-object v0

    .line 433
    move-object v7, v0

    .line 434
    check-cast v7, Lff1;

    .line 435
    .line 436
    invoke-direct/range {v2 .. v7}, Lbd;-><init>(Landroid/content/Context;Log1;Lgv0;Lao;Lff1;)V

    .line 437
    .line 438
    .line 439
    return-object v2

    .line 440
    :pswitch_d
    invoke-virtual {v1}, Lgt;->a()Landroid/content/Context;

    .line 441
    .line 442
    .line 443
    move-result-object v0

    .line 444
    new-instance v1, Lpe;

    .line 445
    .line 446
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 447
    .line 448
    .line 449
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 450
    .line 451
    const/16 v4, 0x23

    .line 452
    .line 453
    if-lt v2, v4, :cond_0

    .line 454
    .line 455
    new-instance v2, Lac;

    .line 456
    .line 457
    invoke-direct {v2, v0}, Lac;-><init>(Landroid/content/Context;)V

    .line 458
    .line 459
    .line 460
    iput-object v2, v1, Lpe;->b:Lac;

    .line 461
    .line 462
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 463
    .line 464
    .line 465
    move-result-object v2

    .line 466
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 467
    .line 468
    .line 469
    move-result-object v4

    .line 470
    const/16 v5, 0x84

    .line 471
    .line 472
    invoke-virtual {v2, v4, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 473
    .line 474
    .line 475
    move-result-object v2
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    .line 476
    iget-object v2, v2, Landroid/content/pm/PackageInfo;->services:[Landroid/content/pm/ServiceInfo;

    .line 477
    .line 478
    if-nez v2, :cond_1

    .line 479
    .line 480
    goto :goto_2

    .line 481
    :cond_1
    array-length v4, v2

    .line 482
    const/4 v5, 0x0

    .line 483
    move-object v6, v3

    .line 484
    :goto_0
    if-ge v5, v4, :cond_5

    .line 485
    .line 486
    aget-object v7, v2, v5

    .line 487
    .line 488
    iget-object v7, v7, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    .line 489
    .line 490
    if-nez v7, :cond_2

    .line 491
    .line 492
    goto :goto_1

    .line 493
    :cond_2
    const-string v8, "androidx.camera.featurecombinationquery.PLAY_SERVICES_IMPL_PROVIDER_KEY"

    .line 494
    .line 495
    invoke-virtual {v7, v8}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 496
    .line 497
    .line 498
    move-result-object v7

    .line 499
    if-eqz v7, :cond_4

    .line 500
    .line 501
    if-nez v6, :cond_3

    .line 502
    .line 503
    move-object v6, v7

    .line 504
    goto :goto_1

    .line 505
    :cond_3
    const-string v0, "Multiple Play Services CameraDeviceSetupCompat implementations found in the manifest."

    .line 506
    .line 507
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 508
    .line 509
    .line 510
    return-object v3

    .line 511
    :cond_4
    :goto_1
    add-int/lit8 v5, v5, 0x1

    .line 512
    .line 513
    goto :goto_0

    .line 514
    :cond_5
    if-nez v6, :cond_6

    .line 515
    .line 516
    goto :goto_2

    .line 517
    :cond_6
    :try_start_1
    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 518
    .line 519
    .line 520
    move-result-object v2

    .line 521
    const-class v3, Landroid/content/Context;

    .line 522
    .line 523
    filled-new-array {v3}, [Ljava/lang/Class;

    .line 524
    .line 525
    .line 526
    move-result-object v3

    .line 527
    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 528
    .line 529
    .line 530
    move-result-object v2

    .line 531
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 532
    .line 533
    .line 534
    move-result-object v0

    .line 535
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 536
    .line 537
    .line 538
    move-result-object v0

    .line 539
    move-object v3, v0

    .line 540
    check-cast v3, Lac;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 541
    .line 542
    goto :goto_2

    .line 543
    :catch_0
    move-exception v0

    .line 544
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 545
    .line 546
    const-string v2, "Failed to instantiate Play Services CameraDeviceSetupCompat implementation"

    .line 547
    .line 548
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 549
    .line 550
    .line 551
    throw v1

    .line 552
    :catch_1
    :goto_2
    iput-object v3, v1, Lpe;->a:Lac;

    .line 553
    .line 554
    return-object v1

    .line 555
    :pswitch_e
    new-instance v0, Lyc;

    .line 556
    .line 557
    invoke-direct {v0}, Lyc;-><init>()V

    .line 558
    .line 559
    .line 560
    return-object v0

    .line 561
    :pswitch_f
    invoke-virtual {v1}, Lgt;->a()Landroid/content/Context;

    .line 562
    .line 563
    .line 564
    move-result-object v0

    .line 565
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 566
    .line 567
    .line 568
    move-result-object v0

    .line 569
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 570
    .line 571
    .line 572
    return-object v0

    .line 573
    :pswitch_10
    invoke-virtual {v1}, Lgt;->a()Landroid/content/Context;

    .line 574
    .line 575
    .line 576
    move-result-object v0

    .line 577
    const-string v1, "camera"

    .line 578
    .line 579
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 580
    .line 581
    .line 582
    move-result-object v0

    .line 583
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 584
    .line 585
    .line 586
    check-cast v0, Landroid/hardware/camera2/CameraManager;

    .line 587
    .line 588
    return-object v0

    .line 589
    :pswitch_11
    new-instance v0, Ltc;

    .line 590
    .line 591
    iget-object v2, v1, Lgt;->g:Lky0;

    .line 592
    .line 593
    iget-object v3, v1, Lgt;->f:Lky0;

    .line 594
    .line 595
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 596
    .line 597
    .line 598
    move-result-object v3

    .line 599
    check-cast v3, Log1;

    .line 600
    .line 601
    invoke-virtual {v1}, Lgt;->a()Landroid/content/Context;

    .line 602
    .line 603
    .line 604
    move-result-object v4

    .line 605
    iget-object v5, v1, Lgt;->h:Lky0;

    .line 606
    .line 607
    invoke-interface {v5}, Lly0;->get()Ljava/lang/Object;

    .line 608
    .line 609
    .line 610
    move-result-object v5

    .line 611
    check-cast v5, Landroid/content/pm/PackageManager;

    .line 612
    .line 613
    iget-object v6, v1, Lgt;->i:Lky0;

    .line 614
    .line 615
    invoke-interface {v6}, Lly0;->get()Ljava/lang/Object;

    .line 616
    .line 617
    .line 618
    move-result-object v6

    .line 619
    check-cast v6, Lyc;

    .line 620
    .line 621
    iget-object v7, v1, Lgt;->j:Lky0;

    .line 622
    .line 623
    iget-object v8, v1, Lgt;->e:Lky0;

    .line 624
    .line 625
    invoke-interface {v8}, Lly0;->get()Ljava/lang/Object;

    .line 626
    .line 627
    .line 628
    move-result-object v8

    .line 629
    check-cast v8, Lpg;

    .line 630
    .line 631
    iget-object v1, v1, Lgt;->d:Lky0;

    .line 632
    .line 633
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 634
    .line 635
    .line 636
    move-result-object v1

    .line 637
    move-object v9, v1

    .line 638
    check-cast v9, Lsi0;

    .line 639
    .line 640
    move-object v1, v0

    .line 641
    invoke-direct/range {v1 .. v9}, Ltc;-><init>(Lly0;Log1;Landroid/content/Context;Landroid/content/pm/PackageManager;Lyc;Lly0;Lpg;Lsi0;)V

    .line 642
    .line 643
    .line 644
    return-object v1

    .line 645
    :pswitch_12
    iget-object v0, v1, Lgt;->b:Lff;

    .line 646
    .line 647
    iget-object v3, v1, Lgt;->e:Lky0;

    .line 648
    .line 649
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 650
    .line 651
    .line 652
    move-result-object v3

    .line 653
    check-cast v3, Lpg;

    .line 654
    .line 655
    iget-object v1, v1, Lgt;->d:Lky0;

    .line 656
    .line 657
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 658
    .line 659
    .line 660
    move-result-object v1

    .line 661
    check-cast v1, Lsi0;

    .line 662
    .line 663
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 664
    .line 665
    .line 666
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 667
    .line 668
    .line 669
    new-instance v4, Ljava/util/ArrayList;

    .line 670
    .line 671
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 672
    .line 673
    .line 674
    sget-object v5, Ln3;->b:Ljava/util/concurrent/ThreadFactory;

    .line 675
    .line 676
    const-string v6, "CXCP-IO-"

    .line 677
    .line 678
    invoke-static {v5, v6}, Ln3;->b(Ljava/util/concurrent/ThreadFactory;Ljava/lang/String;)Ll3;

    .line 679
    .line 680
    .line 681
    move-result-object v6

    .line 682
    new-instance v7, Lk3;

    .line 683
    .line 684
    const/4 v8, -0x1

    .line 685
    invoke-direct {v7, v8, v6}, Lk3;-><init>(ILl3;)V

    .line 686
    .line 687
    .line 688
    invoke-static {v7, v2}, Ln3;->a(Lk3;I)Ljava/util/concurrent/ScheduledExecutorService;

    .line 689
    .line 690
    .line 691
    move-result-object v12

    .line 692
    invoke-virtual {v4, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 693
    .line 694
    .line 695
    new-instance v13, Lr00;

    .line 696
    .line 697
    invoke-direct {v13, v12}, Lr00;-><init>(Ljava/util/concurrent/Executor;)V

    .line 698
    .line 699
    .line 700
    const-string v2, "CXCP-BG-"

    .line 701
    .line 702
    invoke-static {v5, v2}, Ln3;->b(Ljava/util/concurrent/ThreadFactory;Ljava/lang/String;)Ll3;

    .line 703
    .line 704
    .line 705
    move-result-object v2

    .line 706
    new-instance v6, Lk3;

    .line 707
    .line 708
    invoke-direct {v6, v8, v2}, Lk3;-><init>(ILl3;)V

    .line 709
    .line 710
    .line 711
    const/4 v2, 0x4

    .line 712
    invoke-static {v6, v2}, Ln3;->a(Lk3;I)Ljava/util/concurrent/ScheduledExecutorService;

    .line 713
    .line 714
    .line 715
    move-result-object v14

    .line 716
    invoke-virtual {v4, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 717
    .line 718
    .line 719
    new-instance v15, Lr00;

    .line 720
    .line 721
    invoke-direct {v15, v14}, Lr00;-><init>(Ljava/util/concurrent/Executor;)V

    .line 722
    .line 723
    .line 724
    const-string v2, "CXCP-"

    .line 725
    .line 726
    invoke-static {v5, v2}, Ln3;->b(Ljava/util/concurrent/ThreadFactory;Ljava/lang/String;)Ll3;

    .line 727
    .line 728
    .line 729
    move-result-object v2

    .line 730
    new-instance v5, Lk3;

    .line 731
    .line 732
    const/4 v6, -0x3

    .line 733
    invoke-direct {v5, v6, v2}, Lk3;-><init>(ILl3;)V

    .line 734
    .line 735
    .line 736
    iget v2, v0, Lff;->V:I

    .line 737
    .line 738
    invoke-static {v5, v2}, Ln3;->a(Lk3;I)Ljava/util/concurrent/ScheduledExecutorService;

    .line 739
    .line 740
    .line 741
    move-result-object v2

    .line 742
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 743
    .line 744
    .line 745
    new-instance v5, Lr00;

    .line 746
    .line 747
    invoke-direct {v5, v2}, Lr00;-><init>(Ljava/util/concurrent/Executor;)V

    .line 748
    .line 749
    .line 750
    sget-object v6, Lmg;->THREAD:Lmg;

    .line 751
    .line 752
    new-instance v7, Ls5;

    .line 753
    .line 754
    const/16 v8, 0x1d

    .line 755
    .line 756
    invoke-direct {v7, v8, v4}, Ls5;-><init>(ILjava/lang/Object;)V

    .line 757
    .line 758
    .line 759
    invoke-virtual {v3, v6, v7}, Lpg;->a(Lmg;Ljava/lang/Runnable;)V

    .line 760
    .line 761
    .line 762
    new-instance v4, Ly1;

    .line 763
    .line 764
    invoke-direct {v4, v0, v3}, Ly1;-><init>(Lff;Lpg;)V

    .line 765
    .line 766
    .line 767
    new-instance v6, Ld1;

    .line 768
    .line 769
    const/16 v7, 0x19

    .line 770
    .line 771
    invoke-direct {v6, v7, v0, v3}, Ld1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 772
    .line 773
    .line 774
    new-instance v0, Lm01;

    .line 775
    .line 776
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 777
    .line 778
    .line 779
    new-instance v7, Lm01;

    .line 780
    .line 781
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 782
    .line 783
    .line 784
    new-instance v8, Lod1;

    .line 785
    .line 786
    invoke-direct {v8, v1}, Lui0;-><init>(Lsi0;)V

    .line 787
    .line 788
    .line 789
    invoke-static {v8, v5}, Lk92;->c(Lip;Lkp;)Lkp;

    .line 790
    .line 791
    .line 792
    move-result-object v8

    .line 793
    new-instance v9, Lpp;

    .line 794
    .line 795
    const-string v10, "CXCP"

    .line 796
    .line 797
    invoke-direct {v9, v10}, Lpp;-><init>(Ljava/lang/String;)V

    .line 798
    .line 799
    .line 800
    invoke-interface {v8, v9}, Lkp;->l(Lkp;)Lkp;

    .line 801
    .line 802
    .line 803
    move-result-object v8

    .line 804
    invoke-static {v8}, Lu92;->a(Lkp;)Lwo;

    .line 805
    .line 806
    .line 807
    move-result-object v8

    .line 808
    iput-object v8, v0, Lm01;->V:Ljava/lang/Object;

    .line 809
    .line 810
    new-instance v8, Lod1;

    .line 811
    .line 812
    invoke-direct {v8, v1}, Lui0;-><init>(Lsi0;)V

    .line 813
    .line 814
    .line 815
    new-instance v1, Lpp;

    .line 816
    .line 817
    const-string v9, "CXCP-Dispatch"

    .line 818
    .line 819
    invoke-direct {v1, v9}, Lpp;-><init>(Ljava/lang/String;)V

    .line 820
    .line 821
    .line 822
    invoke-static {v8, v1}, Lk92;->c(Lip;Lkp;)Lkp;

    .line 823
    .line 824
    .line 825
    move-result-object v1

    .line 826
    invoke-static {v1}, Lu92;->a(Lkp;)Lwo;

    .line 827
    .line 828
    .line 829
    move-result-object v1

    .line 830
    iput-object v1, v7, Lm01;->V:Ljava/lang/Object;

    .line 831
    .line 832
    sget-object v1, Lmg;->SCOPE:Lmg;

    .line 833
    .line 834
    new-instance v8, Lux;

    .line 835
    .line 836
    const/16 v9, 0x12

    .line 837
    .line 838
    invoke-direct {v8, v9, v0, v7}, Lux;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 839
    .line 840
    .line 841
    invoke-virtual {v3, v1, v8}, Lpg;->a(Lmg;Ljava/lang/Runnable;)V

    .line 842
    .line 843
    .line 844
    new-instance v9, Log1;

    .line 845
    .line 846
    iget-object v0, v0, Lm01;->V:Ljava/lang/Object;

    .line 847
    .line 848
    move-object v10, v0

    .line 849
    check-cast v10, Lup;

    .line 850
    .line 851
    iget-object v0, v7, Lm01;->V:Ljava/lang/Object;

    .line 852
    .line 853
    move-object v11, v0

    .line 854
    check-cast v11, Lup;

    .line 855
    .line 856
    move-object/from16 v16, v2

    .line 857
    .line 858
    move-object/from16 v18, v4

    .line 859
    .line 860
    move-object/from16 v17, v5

    .line 861
    .line 862
    move-object/from16 v19, v6

    .line 863
    .line 864
    invoke-direct/range {v9 .. v19}, Log1;-><init>(Lup;Lup;Ljava/util/concurrent/Executor;Lr00;Ljava/util/concurrent/Executor;Lr00;Ljava/util/concurrent/Executor;Lr00;Lj90;Ld1;)V

    .line 865
    .line 866
    .line 867
    return-object v9

    .line 868
    :pswitch_13
    new-instance v0, Lmb;

    .line 869
    .line 870
    iget-object v3, v1, Lgt;->f:Lky0;

    .line 871
    .line 872
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 873
    .line 874
    .line 875
    move-result-object v3

    .line 876
    check-cast v3, Log1;

    .line 877
    .line 878
    iget-object v4, v1, Lgt;->k:Lky0;

    .line 879
    .line 880
    invoke-interface {v4}, Lly0;->get()Ljava/lang/Object;

    .line 881
    .line 882
    .line 883
    move-result-object v4

    .line 884
    check-cast v4, Ltc;

    .line 885
    .line 886
    iget-object v5, v1, Lgt;->n:Lky0;

    .line 887
    .line 888
    invoke-interface {v5}, Lly0;->get()Ljava/lang/Object;

    .line 889
    .line 890
    .line 891
    move-result-object v5

    .line 892
    check-cast v5, Lbd;

    .line 893
    .line 894
    iget-object v6, v1, Lgt;->u:Lky0;

    .line 895
    .line 896
    invoke-interface {v6}, Lly0;->get()Ljava/lang/Object;

    .line 897
    .line 898
    .line 899
    move-result-object v6

    .line 900
    check-cast v6, Lbz0;

    .line 901
    .line 902
    move-object v7, v3

    .line 903
    move-object v3, v5

    .line 904
    new-instance v5, Lyc0;

    .line 905
    .line 906
    invoke-direct {v5, v2, v1}, Lyc0;-><init>(ILjava/lang/Object;)V

    .line 907
    .line 908
    .line 909
    move-object v2, v4

    .line 910
    move-object v4, v6

    .line 911
    invoke-virtual {v1}, Lgt;->a()Landroid/content/Context;

    .line 912
    .line 913
    .line 914
    move-result-object v6

    .line 915
    move-object v1, v7

    .line 916
    invoke-direct/range {v0 .. v6}, Lmb;-><init>(Log1;Ltc;Lbd;Lbz0;Lyc0;Landroid/content/Context;)V

    .line 917
    .line 918
    .line 919
    return-object v0

    .line 920
    :pswitch_14
    iget-object v0, v1, Lgt;->a:Lmr1;

    .line 921
    .line 922
    iget-object v0, v0, Lmr1;->W:Ljava/lang/Object;

    .line 923
    .line 924
    check-cast v0, Lfg;

    .line 925
    .line 926
    iget-object v2, v1, Lgt;->v:Lff;

    .line 927
    .line 928
    invoke-virtual {v1}, Lgt;->a()Landroid/content/Context;

    .line 929
    .line 930
    .line 931
    move-result-object v7

    .line 932
    iget-object v4, v1, Lgt;->f:Lky0;

    .line 933
    .line 934
    invoke-interface {v4}, Lly0;->get()Ljava/lang/Object;

    .line 935
    .line 936
    .line 937
    move-result-object v4

    .line 938
    move-object v8, v4

    .line 939
    check-cast v8, Log1;

    .line 940
    .line 941
    iget-object v1, v1, Lgt;->e:Lky0;

    .line 942
    .line 943
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 944
    .line 945
    .line 946
    move-result-object v1

    .line 947
    move-object v9, v1

    .line 948
    check-cast v9, Lpg;

    .line 949
    .line 950
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 951
    .line 952
    .line 953
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 954
    .line 955
    .line 956
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 957
    .line 958
    .line 959
    iget-object v0, v0, Lfg;->d:Lyc0;

    .line 960
    .line 961
    iget-object v0, v0, Lyc0;->W:Ljava/lang/Object;

    .line 962
    .line 963
    check-cast v0, Ljava/util/Map;

    .line 964
    .line 965
    const-string v1, "Initialize defaultCameraBackend"

    .line 966
    .line 967
    :try_start_2
    invoke-static {v1}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 968
    .line 969
    .line 970
    invoke-virtual {v2}, Lff;->get()Ljava/lang/Object;

    .line 971
    .line 972
    .line 973
    move-result-object v1

    .line 974
    check-cast v1, Lmb;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 975
    .line 976
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 977
    .line 978
    .line 979
    new-instance v2, Lgd;

    .line 980
    .line 981
    const-string v5, "CXCP-Camera2"

    .line 982
    .line 983
    invoke-direct {v2, v5}, Lgd;-><init>(Ljava/lang/String;)V

    .line 984
    .line 985
    .line 986
    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 987
    .line 988
    .line 989
    move-result v2

    .line 990
    if-nez v2, :cond_9

    .line 991
    .line 992
    new-instance v2, Lgd;

    .line 993
    .line 994
    invoke-direct {v2, v5}, Lgd;-><init>(Ljava/lang/String;)V

    .line 995
    .line 996
    .line 997
    new-instance v4, Lqg;

    .line 998
    .line 999
    invoke-direct {v4, v1}, Lqg;-><init>(Lmb;)V

    .line 1000
    .line 1001
    .line 1002
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 1003
    .line 1004
    .line 1005
    move-result v1

    .line 1006
    if-eqz v1, :cond_7

    .line 1007
    .line 1008
    invoke-static {v2, v4}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 1009
    .line 1010
    .line 1011
    move-result-object v0

    .line 1012
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1013
    .line 1014
    .line 1015
    move-object v6, v0

    .line 1016
    goto :goto_3

    .line 1017
    :cond_7
    new-instance v1, Ljava/util/LinkedHashMap;

    .line 1018
    .line 1019
    invoke-direct {v1, v0}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 1020
    .line 1021
    .line 1022
    invoke-virtual {v1, v2, v4}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1023
    .line 1024
    .line 1025
    move-object v6, v1

    .line 1026
    :goto_3
    new-instance v0, Lgd;

    .line 1027
    .line 1028
    invoke-direct {v0, v5}, Lgd;-><init>(Ljava/lang/String;)V

    .line 1029
    .line 1030
    .line 1031
    invoke-interface {v6, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 1032
    .line 1033
    .line 1034
    move-result v0

    .line 1035
    if-eqz v0, :cond_8

    .line 1036
    .line 1037
    new-instance v4, Lhd;

    .line 1038
    .line 1039
    invoke-direct/range {v4 .. v9}, Lhd;-><init>(Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Log1;Lpg;)V

    .line 1040
    .line 1041
    .line 1042
    return-object v4

    .line 1043
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    .line 1044
    .line 1045
    const-string v1, "Failed to find "

    .line 1046
    .line 1047
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1048
    .line 1049
    .line 1050
    invoke-static {v5}, Lgd;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 1051
    .line 1052
    .line 1053
    move-result-object v1

    .line 1054
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1055
    .line 1056
    .line 1057
    const-string v1, " in the list of available CameraPipe backends! Available values are "

    .line 1058
    .line 1059
    invoke-interface {v6}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 1060
    .line 1061
    .line 1062
    move-result-object v2

    .line 1063
    invoke-static {v0, v1, v2}, Lb5;->l(Ljava/lang/StringBuilder;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1064
    .line 1065
    .line 1066
    return-object v3

    .line 1067
    :cond_9
    invoke-static {v5}, Lgd;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 1068
    .line 1069
    .line 1070
    move-result-object v0

    .line 1071
    const-string v1, ". Use CameraBackendConfig#internalBackend field instead."

    .line 1072
    .line 1073
    const-string v2, "CameraBackendConfig#cameraBackends should not contain a backend with "

    .line 1074
    .line 1075
    invoke-static {v2, v0, v1}, Lb5;->p(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1076
    .line 1077
    .line 1078
    return-object v3

    .line 1079
    :catchall_0
    move-exception v0

    .line 1080
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 1081
    .line 1082
    .line 1083
    throw v0

    .line 1084
    :pswitch_15
    new-instance v0, Lre;

    .line 1085
    .line 1086
    iget-object v1, v1, Lgt;->w:Lky0;

    .line 1087
    .line 1088
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1089
    .line 1090
    .line 1091
    move-result-object v1

    .line 1092
    check-cast v1, Lhd;

    .line 1093
    .line 1094
    invoke-direct {v0, v1}, Lre;-><init>(Lhd;)V

    .line 1095
    .line 1096
    .line 1097
    return-object v0

    .line 1098
    :pswitch_16
    new-instance v0, Lui0;

    .line 1099
    .line 1100
    invoke-direct {v0, v3}, Lui0;-><init>(Lsi0;)V

    .line 1101
    .line 1102
    .line 1103
    return-object v0

    .line 1104
    :pswitch_17
    new-instance v0, Lpg;

    .line 1105
    .line 1106
    iget-object v1, v1, Lgt;->d:Lky0;

    .line 1107
    .line 1108
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1109
    .line 1110
    .line 1111
    move-result-object v1

    .line 1112
    check-cast v1, Lsi0;

    .line 1113
    .line 1114
    invoke-direct {v0, v1}, Lpg;-><init>(Lsi0;)V

    .line 1115
    .line 1116
    .line 1117
    return-object v0

    .line 1118
    nop

    .line 1119
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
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
