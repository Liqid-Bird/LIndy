.class public final Lct;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lky0;


# instance fields
.field public final V:I

.field public final W:Ljava/lang/Object;

.field public final X:Ljava/lang/Object;

.field public final Y:Ljava/lang/Object;


# direct methods
.method public constructor <init>(ILy9;Lkp;Lq30;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p4, p0, Lct;->W:Ljava/lang/Object;

    .line 5
    .line 6
    iput p1, p0, Lct;->V:I

    .line 7
    .line 8
    iput-object p2, p0, Lct;->X:Ljava/lang/Object;

    .line 9
    .line 10
    iput-object p3, p0, Lct;->Y:Ljava/lang/Object;

    .line 11
    .line 12
    return-void
.end method

.method public constructor <init>(Lzs;Lbt;Ldt;I)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lct;->W:Ljava/lang/Object;

    .line 15
    iput-object p2, p0, Lct;->X:Ljava/lang/Object;

    .line 16
    iput-object p3, p0, Lct;->Y:Ljava/lang/Object;

    .line 17
    iput p4, p0, Lct;->V:I

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .locals 13

    .line 1
    iget-object v0, p0, Lct;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lzs;

    .line 4
    .line 5
    iget-object v1, p0, Lct;->Y:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Ldt;

    .line 8
    .line 9
    iget-object v2, p0, Lct;->X:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v2, Lbt;

    .line 12
    .line 13
    const/4 v3, 0x0

    .line 14
    iget p0, p0, Lct;->V:I

    .line 15
    .line 16
    packed-switch p0, :pswitch_data_0

    .line 17
    .line 18
    .line 19
    new-instance v0, Ljava/lang/AssertionError;

    .line 20
    .line 21
    invoke-direct {v0, p0}, Ljava/lang/AssertionError;-><init>(I)V

    .line 22
    .line 23
    .line 24
    throw v0

    .line 25
    :pswitch_0
    iget-object p0, v1, Ldt;->a:Lcj1;

    .line 26
    .line 27
    iget-object p0, p0, Lcj1;->c:Ld61;

    .line 28
    .line 29
    return-object p0

    .line 30
    :pswitch_1
    new-instance p0, Llk1;

    .line 31
    .line 32
    iget-object v3, v2, Lbt;->k:Lky0;

    .line 33
    .line 34
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    check-cast v3, Lnk1;

    .line 39
    .line 40
    iget-object v0, v0, Lzs;->a:Lb4;

    .line 41
    .line 42
    iget-object v0, v0, Lb4;->X:Ljava/lang/Object;

    .line 43
    .line 44
    check-cast v0, Ljg;

    .line 45
    .line 46
    invoke-static {v0}, Lmg2;->a(Ljava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    iget-object v2, v2, Lbt;->j:Lky0;

    .line 50
    .line 51
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    check-cast v2, Lbh;

    .line 56
    .line 57
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v2}, Lbh;->a()Lrz0;

    .line 61
    .line 62
    .line 63
    move-result-object v2

    .line 64
    const-class v4, Landroidx/camera/camera2/compat/quirk/ConfigureSurfaceToSecondarySessionFailQuirk;

    .line 65
    .line 66
    invoke-virtual {v2, v4}, Lrz0;->a(Ljava/lang/Class;)Z

    .line 67
    .line 68
    .line 69
    move-result v4

    .line 70
    if-nez v4, :cond_1

    .line 71
    .line 72
    const-class v4, Landroidx/camera/camera2/compat/quirk/PreviewOrientationIncorrectQuirk;

    .line 73
    .line 74
    invoke-virtual {v2, v4}, Lrz0;->a(Ljava/lang/Class;)Z

    .line 75
    .line 76
    .line 77
    move-result v4

    .line 78
    if-nez v4, :cond_1

    .line 79
    .line 80
    const-class v4, Landroidx/camera/camera2/compat/quirk/TextureViewIsClosedQuirk;

    .line 81
    .line 82
    invoke-virtual {v2, v4}, Lrz0;->a(Ljava/lang/Class;)Z

    .line 83
    .line 84
    .line 85
    move-result v2

    .line 86
    if-eqz v2, :cond_0

    .line 87
    .line 88
    goto :goto_0

    .line 89
    :cond_0
    sget-object v2, Lmo2;->e0:Lmo2;

    .line 90
    .line 91
    goto :goto_1

    .line 92
    :cond_1
    :goto_0
    new-instance v2, Lch0;

    .line 93
    .line 94
    invoke-direct {v2}, Lch0;-><init>()V

    .line 95
    .line 96
    .line 97
    :goto_1
    iget-object v1, v1, Ldt;->i:Lky0;

    .line 98
    .line 99
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v1

    .line 103
    check-cast v1, Ld61;

    .line 104
    .line 105
    invoke-direct {p0, v3, v0, v2, v1}, Llk1;-><init>(Lnk1;Ljg;Lah0;Ld61;)V

    .line 106
    .line 107
    .line 108
    return-object p0

    .line 109
    :pswitch_2
    new-instance p0, Lvj;

    .line 110
    .line 111
    iget-object v0, v2, Lbt;->e:Lky0;

    .line 112
    .line 113
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    check-cast v0, Lig;

    .line 118
    .line 119
    iget-object v1, v1, Ldt;->f:Lky0;

    .line 120
    .line 121
    iget-object v3, v2, Lbt;->k:Lky0;

    .line 122
    .line 123
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    move-result-object v3

    .line 127
    check-cast v3, Lnk1;

    .line 128
    .line 129
    iget-object v2, v2, Lbt;->q:Lky0;

    .line 130
    .line 131
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object v2

    .line 135
    check-cast v2, Lfh1;

    .line 136
    .line 137
    invoke-direct {p0, v0, v1, v3, v2}, Lvj;-><init>(Lig;Lly0;Lnk1;Lfh1;)V

    .line 138
    .line 139
    .line 140
    return-object p0

    .line 141
    :pswitch_3
    new-instance p0, Lyj1;

    .line 142
    .line 143
    iget-object v0, v1, Ldt;->b:Lky0;

    .line 144
    .line 145
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    move-result-object v0

    .line 149
    check-cast v0, Lgk1;

    .line 150
    .line 151
    invoke-virtual {v2}, Lbt;->a()Ltf1;

    .line 152
    .line 153
    .line 154
    move-result-object v1

    .line 155
    invoke-direct {p0, v0, v1}, Lyj1;-><init>(Lgk1;Ltf1;)V

    .line 156
    .line 157
    .line 158
    return-object p0

    .line 159
    :pswitch_4
    new-instance p0, Llj;

    .line 160
    .line 161
    iget-object v0, v2, Lbt;->e:Lky0;

    .line 162
    .line 163
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    move-result-object v0

    .line 167
    check-cast v0, Lig;

    .line 168
    .line 169
    iget-object v1, v1, Ldt;->b:Lky0;

    .line 170
    .line 171
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 172
    .line 173
    .line 174
    move-result-object v1

    .line 175
    check-cast v1, Lgk1;

    .line 176
    .line 177
    iget-object v3, v2, Lbt;->f:Lky0;

    .line 178
    .line 179
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    move-result-object v3

    .line 183
    check-cast v3, Lqo1;

    .line 184
    .line 185
    iget-object v4, v2, Lbt;->k:Lky0;

    .line 186
    .line 187
    invoke-interface {v4}, Lly0;->get()Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object v4

    .line 191
    check-cast v4, Lnk1;

    .line 192
    .line 193
    invoke-virtual {v2}, Lbt;->a()Ltf1;

    .line 194
    .line 195
    .line 196
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 197
    .line 198
    .line 199
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 200
    .line 201
    .line 202
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 203
    .line 204
    .line 205
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 206
    .line 207
    .line 208
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 209
    .line 210
    .line 211
    sget-object v1, Lcg;->g:Lbg;

    .line 212
    .line 213
    iget-object v0, v0, Lig;->b:Lcg;

    .line 214
    .line 215
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 216
    .line 217
    .line 218
    invoke-static {v0}, Lbg;->c(Lcg;)Z

    .line 219
    .line 220
    .line 221
    return-object p0

    .line 222
    :pswitch_5
    move-object p0, v2

    .line 223
    new-instance v2, Luj;

    .line 224
    .line 225
    iget-object v0, v1, Ldt;->d:Lky0;

    .line 226
    .line 227
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 228
    .line 229
    .line 230
    move-result-object v0

    .line 231
    move-object v3, v0

    .line 232
    check-cast v3, Llj;

    .line 233
    .line 234
    iget-object v0, p0, Lbt;->r:Lky0;

    .line 235
    .line 236
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 237
    .line 238
    .line 239
    move-result-object v0

    .line 240
    move-object v4, v0

    .line 241
    check-cast v4, Lo30;

    .line 242
    .line 243
    iget-object v0, p0, Lbt;->q:Lky0;

    .line 244
    .line 245
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 246
    .line 247
    .line 248
    move-result-object v0

    .line 249
    move-object v5, v0

    .line 250
    check-cast v5, Lfh1;

    .line 251
    .line 252
    iget-object v0, p0, Lbt;->u:Lky0;

    .line 253
    .line 254
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 255
    .line 256
    .line 257
    move-result-object v0

    .line 258
    move-object v6, v0

    .line 259
    check-cast v6, Lol1;

    .line 260
    .line 261
    iget-object v0, p0, Lbt;->k:Lky0;

    .line 262
    .line 263
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 264
    .line 265
    .line 266
    move-result-object v0

    .line 267
    move-object v7, v0

    .line 268
    check-cast v7, Lnk1;

    .line 269
    .line 270
    iget-object v0, p0, Lbt;->m:Lky0;

    .line 271
    .line 272
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 273
    .line 274
    .line 275
    move-result-object v0

    .line 276
    move-object v8, v0

    .line 277
    check-cast v8, Lxm;

    .line 278
    .line 279
    iget-object v0, p0, Lbt;->j:Lky0;

    .line 280
    .line 281
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 282
    .line 283
    .line 284
    move-result-object v0

    .line 285
    check-cast v0, Lbh;

    .line 286
    .line 287
    iget-object v9, p0, Lbt;->c:Lzs;

    .line 288
    .line 289
    invoke-virtual {v9}, Lzs;->a()Lre;

    .line 290
    .line 291
    .line 292
    move-result-object v9

    .line 293
    iget-object v10, p0, Lbt;->E:Lky0;

    .line 294
    .line 295
    invoke-interface {v10}, Lly0;->get()Ljava/lang/Object;

    .line 296
    .line 297
    .line 298
    move-result-object v10

    .line 299
    check-cast v10, Lxh0;

    .line 300
    .line 301
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 302
    .line 303
    .line 304
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 305
    .line 306
    .line 307
    invoke-virtual {v0}, Lbh;->a()Lrz0;

    .line 308
    .line 309
    .line 310
    move-result-object v11

    .line 311
    const-class v12, Landroidx/camera/camera2/compat/quirk/UseTorchAsFlashQuirk;

    .line 312
    .line 313
    invoke-virtual {v11, v12}, Lrz0;->a(Ljava/lang/Class;)Z

    .line 314
    .line 315
    .line 316
    move-result v11

    .line 317
    if-eqz v11, :cond_2

    .line 318
    .line 319
    new-instance v11, Lmr1;

    .line 320
    .line 321
    invoke-direct {v11, v0, v9, v10}, Lmr1;-><init>(Lbh;Lre;Lxh0;)V

    .line 322
    .line 323
    .line 324
    :goto_2
    move-object v9, v11

    .line 325
    goto :goto_3

    .line 326
    :cond_2
    sget-object v11, Lmo2;->g0:Lmo2;

    .line 327
    .line 328
    goto :goto_2

    .line 329
    :goto_3
    iget-object p0, p0, Lbt;->e:Lky0;

    .line 330
    .line 331
    invoke-interface {p0}, Lly0;->get()Ljava/lang/Object;

    .line 332
    .line 333
    .line 334
    move-result-object p0

    .line 335
    move-object v10, p0

    .line 336
    check-cast v10, Lig;

    .line 337
    .line 338
    iget-object v11, v1, Ldt;->e:Lky0;

    .line 339
    .line 340
    iget-object p0, v1, Ldt;->b:Lky0;

    .line 341
    .line 342
    invoke-interface {p0}, Lly0;->get()Ljava/lang/Object;

    .line 343
    .line 344
    .line 345
    move-result-object p0

    .line 346
    move-object v12, p0

    .line 347
    check-cast v12, Lgk1;

    .line 348
    .line 349
    invoke-direct/range {v2 .. v12}, Luj;-><init>(Llj;Lo30;Lfh1;Lol1;Lnk1;Lxm;Lsk1;Lig;Lly0;Lgk1;)V

    .line 350
    .line 351
    .line 352
    return-object v2

    .line 353
    :pswitch_6
    iget-object p0, v1, Ldt;->f:Lky0;

    .line 354
    .line 355
    iget-object v0, v1, Ldt;->g:Lky0;

    .line 356
    .line 357
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 358
    .line 359
    .line 360
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 361
    .line 362
    .line 363
    sget-boolean v1, Lvj;->c:Z

    .line 364
    .line 365
    if-eqz v1, :cond_3

    .line 366
    .line 367
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 368
    .line 369
    .line 370
    move-result-object p0

    .line 371
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 372
    .line 373
    .line 374
    check-cast p0, Lqj;

    .line 375
    .line 376
    return-object p0

    .line 377
    :cond_3
    invoke-interface {p0}, Lly0;->get()Ljava/lang/Object;

    .line 378
    .line 379
    .line 380
    move-result-object p0

    .line 381
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 382
    .line 383
    .line 384
    check-cast p0, Lqj;

    .line 385
    .line 386
    return-object p0

    .line 387
    :pswitch_7
    move-object p0, v2

    .line 388
    move-object v2, v0

    .line 389
    new-instance v0, Ltj1;

    .line 390
    .line 391
    move-object v4, v1

    .line 392
    iget-object v1, v4, Ldt;->h:Lky0;

    .line 393
    .line 394
    move-object v3, v2

    .line 395
    iget-object v2, v4, Ldt;->e:Lky0;

    .line 396
    .line 397
    iget-object v5, v4, Ldt;->b:Lky0;

    .line 398
    .line 399
    invoke-interface {v5}, Lly0;->get()Ljava/lang/Object;

    .line 400
    .line 401
    .line 402
    move-result-object v5

    .line 403
    check-cast v5, Lgk1;

    .line 404
    .line 405
    iget-object v4, v4, Ldt;->j:Lky0;

    .line 406
    .line 407
    iget-object p0, p0, Lbt;->k:Lky0;

    .line 408
    .line 409
    invoke-interface {p0}, Lly0;->get()Ljava/lang/Object;

    .line 410
    .line 411
    .line 412
    move-result-object p0

    .line 413
    check-cast p0, Lnk1;

    .line 414
    .line 415
    iget-object v3, v3, Lzs;->a:Lb4;

    .line 416
    .line 417
    iget-object v3, v3, Lb4;->a0:Ljava/lang/Object;

    .line 418
    .line 419
    move-object v6, v3

    .line 420
    check-cast v6, Lbj;

    .line 421
    .line 422
    move-object v3, v5

    .line 423
    move-object v5, p0

    .line 424
    invoke-direct/range {v0 .. v6}, Ltj1;-><init>(Lly0;Lly0;Lgk1;Lly0;Lnk1;Lbj;)V

    .line 425
    .line 426
    .line 427
    return-object v0

    .line 428
    :pswitch_8
    move-object v4, v1

    .line 429
    move-object p0, v2

    .line 430
    new-instance v0, Lxv;

    .line 431
    .line 432
    iget-object v1, v4, Ldt;->k:Lky0;

    .line 433
    .line 434
    iget-object p0, p0, Lbt;->k:Lky0;

    .line 435
    .line 436
    invoke-interface {p0}, Lly0;->get()Ljava/lang/Object;

    .line 437
    .line 438
    .line 439
    move-result-object p0

    .line 440
    check-cast p0, Lnk1;

    .line 441
    .line 442
    invoke-direct {v0, v1, p0}, Lxv;-><init>(Lly0;Lnk1;)V

    .line 443
    .line 444
    .line 445
    return-object v0

    .line 446
    :pswitch_9
    move-object v4, v1

    .line 447
    iget-object p0, v4, Ldt;->a:Lcj1;

    .line 448
    .line 449
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 450
    .line 451
    .line 452
    return-object v3

    .line 453
    :pswitch_a
    move-object v4, v1

    .line 454
    move-object p0, v2

    .line 455
    iget-object v0, v4, Ldt;->a:Lcj1;

    .line 456
    .line 457
    iget-object p0, p0, Lbt;->y:Lky0;

    .line 458
    .line 459
    invoke-interface {p0}, Lly0;->get()Ljava/lang/Object;

    .line 460
    .line 461
    .line 462
    move-result-object p0

    .line 463
    check-cast p0, Lkh;

    .line 464
    .line 465
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 466
    .line 467
    .line 468
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 469
    .line 470
    .line 471
    const-string v1, "CXCP"

    .line 472
    .line 473
    invoke-static {v1}, Lnf2;->e(Ljava/lang/String;)Z

    .line 474
    .line 475
    .line 476
    move-result v2

    .line 477
    if-eqz v2, :cond_4

    .line 478
    .line 479
    const-string v2, "Prepared UseCaseGraphContext (Deferred)"

    .line 480
    .line 481
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 482
    .line 483
    .line 484
    :cond_4
    new-instance v1, Lbj1;

    .line 485
    .line 486
    const/4 v2, 0x0

    .line 487
    invoke-direct {v1, v0, v2}, Lbj1;-><init>(Lcj1;I)V

    .line 488
    .line 489
    .line 490
    new-instance v2, Lbj1;

    .line 491
    .line 492
    const/4 v3, 0x1

    .line 493
    invoke-direct {v2, v0, v3}, Lbj1;-><init>(Lcj1;I)V

    .line 494
    .line 495
    .line 496
    iget-object v0, v0, Lcj1;->b:Lxd0;

    .line 497
    .line 498
    new-instance v3, Lgk1;

    .line 499
    .line 500
    invoke-direct {v3, v1, p0, v0, v2}, Lgk1;-><init>(Lbj1;Lkh;Lxd0;Lbj1;)V

    .line 501
    .line 502
    .line 503
    return-object v3

    .line 504
    :pswitch_b
    move-object p0, v2

    .line 505
    new-instance v4, Lhj1;

    .line 506
    .line 507
    iget-object v0, v1, Ldt;->b:Lky0;

    .line 508
    .line 509
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 510
    .line 511
    .line 512
    move-result-object v0

    .line 513
    move-object v5, v0

    .line 514
    check-cast v5, Lgk1;

    .line 515
    .line 516
    iget-object p0, p0, Lbt;->k:Lky0;

    .line 517
    .line 518
    invoke-interface {p0}, Lly0;->get()Ljava/lang/Object;

    .line 519
    .line 520
    .line 521
    move-result-object p0

    .line 522
    move-object v6, p0

    .line 523
    check-cast v6, Lnk1;

    .line 524
    .line 525
    iget-object p0, v1, Ldt;->c:Lky0;

    .line 526
    .line 527
    invoke-interface {p0}, Lly0;->get()Ljava/lang/Object;

    .line 528
    .line 529
    .line 530
    move-result-object p0

    .line 531
    if-nez p0, :cond_5

    .line 532
    .line 533
    iget-object p0, v1, Ldt;->l:Lky0;

    .line 534
    .line 535
    invoke-interface {p0}, Lly0;->get()Ljava/lang/Object;

    .line 536
    .line 537
    .line 538
    move-result-object p0

    .line 539
    move-object v7, p0

    .line 540
    check-cast v7, Lkj1;

    .line 541
    .line 542
    iget-object v8, v1, Ldt;->j:Lky0;

    .line 543
    .line 544
    iget-object v9, v1, Ldt;->i:Lky0;

    .line 545
    .line 546
    iget-object v10, v1, Ldt;->h:Lky0;

    .line 547
    .line 548
    invoke-direct/range {v4 .. v10}, Lhj1;-><init>(Lgk1;Lnk1;Lkj1;Lly0;Lly0;Lly0;)V

    .line 549
    .line 550
    .line 551
    return-object v4

    .line 552
    :cond_5
    invoke-static {}, Lox0;->a()V

    .line 553
    .line 554
    .line 555
    return-object v3

    .line 556
    nop

    .line 557
    :pswitch_data_0
    .packed-switch 0x0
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
