.class public final synthetic Lii2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljava/lang/Object;

.field public final synthetic X:Ljava/lang/Object;

.field public final synthetic Y:Ljava/lang/Object;

.field public final synthetic Z:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p5, p0, Lii2;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lii2;->X:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p2, p0, Lii2;->Y:Ljava/lang/Object;

    .line 6
    .line 7
    iput-object p3, p0, Lii2;->Z:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p4, p0, Lii2;->W:Ljava/lang/Object;

    .line 10
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lii2;->V:I

    .line 4
    .line 5
    const/4 v2, 0x4

    .line 6
    packed-switch v1, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    iget-object v1, v0, Lii2;->X:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v1, Lho2;

    .line 12
    .line 13
    iget-object v3, v0, Lii2;->Y:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v3, Lyo1;

    .line 16
    .line 17
    iget-object v4, v0, Lii2;->Z:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v4, Ldo2;

    .line 20
    .line 21
    iget-object v0, v0, Lii2;->W:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast v0, Lcom/google/mlkit/common/model/RemoteModel;

    .line 24
    .line 25
    sget-object v5, Laj2;->zzaW:Laj2;

    .line 26
    .line 27
    iget-object v6, v3, Lyo1;->W:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast v6, Lb4;

    .line 30
    .line 31
    iput-object v5, v6, Lb4;->W:Ljava/lang/Object;

    .line 32
    .line 33
    const-string v5, "NA"

    .line 34
    .line 35
    iget-object v7, v1, Lho2;->e:Llf1;

    .line 36
    .line 37
    invoke-virtual {v7}, Llf1;->g()Z

    .line 38
    .line 39
    .line 40
    move-result v8

    .line 41
    if-eqz v8, :cond_0

    .line 42
    .line 43
    invoke-virtual {v7}, Llf1;->f()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v7

    .line 47
    check-cast v7, Ljava/lang/String;

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_0
    iget-object v7, v1, Lho2;->g:Ljava/lang/String;

    .line 51
    .line 52
    sget-object v8, Lfl0;->c:Lfl0;

    .line 53
    .line 54
    invoke-virtual {v8, v7}, Lfl0;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v7

    .line 58
    :goto_0
    invoke-virtual {v1, v5, v7}, Lho2;->c(Ljava/lang/String;Ljava/lang/String;)Let;

    .line 59
    .line 60
    .line 61
    move-result-object v5

    .line 62
    iput-object v5, v3, Lyo1;->X:Ljava/lang/Object;

    .line 63
    .line 64
    iget-object v5, v1, Lho2;->d:Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;

    .line 65
    .line 66
    const-string v7, "Model downloaded without its beginning time recorded."

    .line 67
    .line 68
    const-string v8, "RemoteModelUtils"

    .line 69
    .line 70
    sget-object v9, Lko2;->a:Lec0;

    .line 71
    .line 72
    iget-object v10, v4, Ldo2;->d:Lcom/google/mlkit/common/sdkinternal/ModelType;

    .line 73
    .line 74
    invoke-virtual {v0}, Lcom/google/mlkit/common/model/RemoteModel;->getModelHash()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v11

    .line 78
    new-instance v12, Loe1;

    .line 79
    .line 80
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 81
    .line 82
    .line 83
    new-instance v13, Lx0;

    .line 84
    .line 85
    const/16 v14, 0x14

    .line 86
    .line 87
    invoke-direct {v13, v14}, Lx0;-><init>(I)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v0}, Lcom/google/mlkit/common/model/RemoteModel;->getModelNameForBackend()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v14

    .line 94
    iput-object v14, v13, Lx0;->W:Ljava/lang/Object;

    .line 95
    .line 96
    sget-object v14, Llj2;->zzd:Llj2;

    .line 97
    .line 98
    iput-object v14, v13, Lx0;->Y:Ljava/lang/Object;

    .line 99
    .line 100
    if-nez v11, :cond_1

    .line 101
    .line 102
    const-string v11, ""

    .line 103
    .line 104
    :cond_1
    iput-object v11, v13, Lx0;->X:Ljava/lang/Object;

    .line 105
    .line 106
    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    .line 107
    .line 108
    .line 109
    move-result v10

    .line 110
    const/4 v11, 0x2

    .line 111
    if-eq v10, v11, :cond_4

    .line 112
    .line 113
    if-eq v10, v2, :cond_3

    .line 114
    .line 115
    const/4 v2, 0x5

    .line 116
    if-eq v10, v2, :cond_2

    .line 117
    .line 118
    sget-object v2, Lkj2;->zza:Lkj2;

    .line 119
    .line 120
    goto :goto_1

    .line 121
    :cond_2
    sget-object v2, Lkj2;->zzh:Lkj2;

    .line 122
    .line 123
    goto :goto_1

    .line 124
    :cond_3
    sget-object v2, Lkj2;->zzb:Lkj2;

    .line 125
    .line 126
    goto :goto_1

    .line 127
    :cond_4
    sget-object v2, Lkj2;->zzd:Lkj2;

    .line 128
    .line 129
    :goto_1
    iput-object v2, v13, Lx0;->Z:Ljava/lang/Object;

    .line 130
    .line 131
    new-instance v2, Lmj2;

    .line 132
    .line 133
    invoke-direct {v2, v13}, Lmj2;-><init>(Lx0;)V

    .line 134
    .line 135
    .line 136
    iput-object v2, v12, Loe1;->V:Ljava/lang/Object;

    .line 137
    .line 138
    new-instance v2, Loj2;

    .line 139
    .line 140
    invoke-direct {v2, v12}, Loj2;-><init>(Loe1;)V

    .line 141
    .line 142
    .line 143
    new-instance v10, Lb4;

    .line 144
    .line 145
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 146
    .line 147
    .line 148
    iget-object v11, v4, Ldo2;->a:Lyi2;

    .line 149
    .line 150
    iput-object v11, v10, Lb4;->X:Ljava/lang/Object;

    .line 151
    .line 152
    iget-object v11, v4, Ldo2;->e:Lij2;

    .line 153
    .line 154
    iput-object v11, v10, Lb4;->Z:Ljava/lang/Object;

    .line 155
    .line 156
    iget v11, v4, Ldo2;->f:I

    .line 157
    .line 158
    int-to-long v11, v11

    .line 159
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 160
    .line 161
    .line 162
    move-result-object v11

    .line 163
    iput-object v11, v10, Lb4;->a0:Ljava/lang/Object;

    .line 164
    .line 165
    iput-object v2, v10, Lb4;->V:Ljava/lang/Object;

    .line 166
    .line 167
    iget-boolean v2, v4, Ldo2;->b:Z

    .line 168
    .line 169
    const-wide/16 v13, 0x0

    .line 170
    .line 171
    if-eqz v2, :cond_5

    .line 172
    .line 173
    invoke-virtual {v5, v0}, Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;->getModelDownloadBeginTimeMs(Lcom/google/mlkit/common/model/RemoteModel;)J

    .line 174
    .line 175
    .line 176
    move-result-wide v15

    .line 177
    cmp-long v2, v15, v13

    .line 178
    .line 179
    if-nez v2, :cond_6

    .line 180
    .line 181
    invoke-virtual {v9, v8, v7}, Lec0;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    .line 183
    .line 184
    :cond_5
    const-wide v19, 0x7fffffffffffffffL

    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    goto :goto_3

    .line 190
    :cond_6
    invoke-virtual {v5, v0}, Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;->getModelFirstUseTimeMs(Lcom/google/mlkit/common/model/RemoteModel;)J

    .line 191
    .line 192
    .line 193
    move-result-wide v17

    .line 194
    cmp-long v2, v17, v13

    .line 195
    .line 196
    if-nez v2, :cond_7

    .line 197
    .line 198
    const-wide v19, 0x7fffffffffffffffL

    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 204
    .line 205
    .line 206
    move-result-wide v11

    .line 207
    invoke-virtual {v5, v0, v11, v12}, Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;->setModelFirstUseTimeMs(Lcom/google/mlkit/common/model/RemoteModel;J)V

    .line 208
    .line 209
    .line 210
    move-wide/from16 v17, v11

    .line 211
    .line 212
    goto :goto_2

    .line 213
    :cond_7
    const-wide v19, 0x7fffffffffffffffL

    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    :goto_2
    sub-long v17, v17, v15

    .line 219
    .line 220
    and-long v11, v17, v19

    .line 221
    .line 222
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 223
    .line 224
    .line 225
    move-result-object v2

    .line 226
    iput-object v2, v10, Lb4;->W:Ljava/lang/Object;

    .line 227
    .line 228
    :goto_3
    iget-boolean v2, v4, Ldo2;->c:Z

    .line 229
    .line 230
    if-eqz v2, :cond_9

    .line 231
    .line 232
    invoke-virtual {v5, v0}, Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;->getModelDownloadBeginTimeMs(Lcom/google/mlkit/common/model/RemoteModel;)J

    .line 233
    .line 234
    .line 235
    move-result-wide v4

    .line 236
    cmp-long v0, v4, v13

    .line 237
    .line 238
    if-nez v0, :cond_8

    .line 239
    .line 240
    invoke-virtual {v9, v8, v7}, Lec0;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    .line 242
    .line 243
    goto :goto_4

    .line 244
    :cond_8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 245
    .line 246
    .line 247
    move-result-wide v7

    .line 248
    sub-long/2addr v7, v4

    .line 249
    and-long v4, v7, v19

    .line 250
    .line 251
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 252
    .line 253
    .line 254
    move-result-object v0

    .line 255
    iput-object v0, v10, Lb4;->Y:Ljava/lang/Object;

    .line 256
    .line 257
    :cond_9
    :goto_4
    new-instance v0, Ljj2;

    .line 258
    .line 259
    invoke-direct {v0, v10}, Ljj2;-><init>(Lb4;)V

    .line 260
    .line 261
    .line 262
    iput-object v0, v6, Lb4;->X:Ljava/lang/Object;

    .line 263
    .line 264
    iget-object v0, v1, Lho2;->c:Lgo2;

    .line 265
    .line 266
    invoke-virtual {v0, v3}, Lgo2;->a(Lyo1;)V

    .line 267
    .line 268
    .line 269
    return-void

    .line 270
    :pswitch_0
    iget-object v1, v0, Lii2;->X:Ljava/lang/Object;

    .line 271
    .line 272
    check-cast v1, Lho2;

    .line 273
    .line 274
    iget-object v2, v0, Lii2;->Y:Ljava/lang/Object;

    .line 275
    .line 276
    check-cast v2, Lyo1;

    .line 277
    .line 278
    iget-object v3, v0, Lii2;->Z:Ljava/lang/Object;

    .line 279
    .line 280
    check-cast v3, Laj2;

    .line 281
    .line 282
    iget-object v0, v0, Lii2;->W:Ljava/lang/Object;

    .line 283
    .line 284
    check-cast v0, Ljava/lang/String;

    .line 285
    .line 286
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 287
    .line 288
    .line 289
    iget-object v4, v2, Lyo1;->W:Ljava/lang/Object;

    .line 290
    .line 291
    check-cast v4, Lb4;

    .line 292
    .line 293
    iput-object v3, v4, Lb4;->W:Ljava/lang/Object;

    .line 294
    .line 295
    iget-object v3, v4, Lb4;->V:Ljava/lang/Object;

    .line 296
    .line 297
    check-cast v3, Lfn2;

    .line 298
    .line 299
    if-eqz v3, :cond_a

    .line 300
    .line 301
    iget-object v3, v3, Lfn2;->d:Ljava/lang/String;

    .line 302
    .line 303
    if-eqz v3, :cond_a

    .line 304
    .line 305
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    .line 306
    .line 307
    .line 308
    move-result v4

    .line 309
    if-eqz v4, :cond_b

    .line 310
    .line 311
    :cond_a
    const-string v3, "NA"

    .line 312
    .line 313
    :cond_b
    invoke-virtual {v1, v3, v0}, Lho2;->c(Ljava/lang/String;Ljava/lang/String;)Let;

    .line 314
    .line 315
    .line 316
    move-result-object v0

    .line 317
    iput-object v0, v2, Lyo1;->X:Ljava/lang/Object;

    .line 318
    .line 319
    iget-object v0, v1, Lho2;->c:Lgo2;

    .line 320
    .line 321
    invoke-virtual {v0, v2}, Lgo2;->a(Lyo1;)V

    .line 322
    .line 323
    .line 324
    return-void

    .line 325
    :pswitch_1
    iget-object v1, v0, Lii2;->X:Ljava/lang/Object;

    .line 326
    .line 327
    check-cast v1, Lji2;

    .line 328
    .line 329
    iget-object v3, v0, Lii2;->Y:Ljava/lang/Object;

    .line 330
    .line 331
    check-cast v3, Lyo1;

    .line 332
    .line 333
    iget-object v4, v0, Lii2;->Z:Ljava/lang/Object;

    .line 334
    .line 335
    check-cast v4, Lyb2;

    .line 336
    .line 337
    iget-object v0, v0, Lii2;->W:Ljava/lang/Object;

    .line 338
    .line 339
    check-cast v0, Ljava/lang/String;

    .line 340
    .line 341
    iget-object v5, v3, Lyo1;->W:Ljava/lang/Object;

    .line 342
    .line 343
    check-cast v5, Le31;

    .line 344
    .line 345
    iput-object v4, v5, Le31;->Y:Ljava/lang/Object;

    .line 346
    .line 347
    iget-object v4, v5, Le31;->W:Ljava/lang/Object;

    .line 348
    .line 349
    check-cast v4, Lgg2;

    .line 350
    .line 351
    if-eqz v4, :cond_c

    .line 352
    .line 353
    iget-object v4, v4, Lgg2;->d:Ljava/lang/String;

    .line 354
    .line 355
    sget v5, Lx02;->a:I

    .line 356
    .line 357
    if-eqz v4, :cond_c

    .line 358
    .line 359
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    .line 360
    .line 361
    .line 362
    move-result v5

    .line 363
    if-eqz v5, :cond_d

    .line 364
    .line 365
    :cond_c
    const-string v4, "NA"

    .line 366
    .line 367
    :cond_d
    new-instance v5, Let;

    .line 368
    .line 369
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 370
    .line 371
    .line 372
    iget-object v6, v1, Lji2;->a:Ljava/lang/String;

    .line 373
    .line 374
    iput-object v6, v5, Let;->a:Ljava/lang/Object;

    .line 375
    .line 376
    iget-object v6, v1, Lji2;->b:Ljava/lang/String;

    .line 377
    .line 378
    iput-object v6, v5, Let;->b:Ljava/lang/Object;

    .line 379
    .line 380
    const-class v6, Lji2;

    .line 381
    .line 382
    monitor-enter v6

    .line 383
    :try_start_0
    sget-object v7, Lji2;->j:Loo2;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 384
    .line 385
    if-eqz v7, :cond_e

    .line 386
    .line 387
    monitor-exit v6

    .line 388
    goto :goto_7

    .line 389
    :cond_e
    :try_start_1
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    .line 390
    .line 391
    .line 392
    move-result-object v7

    .line 393
    invoke-virtual {v7}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 394
    .line 395
    .line 396
    move-result-object v7

    .line 397
    invoke-virtual {v7}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    .line 398
    .line 399
    .line 400
    move-result-object v7

    .line 401
    new-instance v8, Lun0;

    .line 402
    .line 403
    new-instance v9, Lvn0;

    .line 404
    .line 405
    invoke-direct {v9, v7}, Lvn0;-><init>(Landroid/os/LocaleList;)V

    .line 406
    .line 407
    .line 408
    invoke-direct {v8, v9}, Lun0;-><init>(Lvn0;)V

    .line 409
    .line 410
    .line 411
    new-array v2, v2, [Ljava/lang/Object;

    .line 412
    .line 413
    const/4 v7, 0x0

    .line 414
    move v9, v7

    .line 415
    :goto_5
    iget-object v10, v8, Lun0;->a:Lvn0;

    .line 416
    .line 417
    iget-object v10, v10, Lvn0;->a:Landroid/os/LocaleList;

    .line 418
    .line 419
    invoke-virtual {v10}, Landroid/os/LocaleList;->size()I

    .line 420
    .line 421
    .line 422
    move-result v10

    .line 423
    if-ge v7, v10, :cond_12

    .line 424
    .line 425
    iget-object v10, v8, Lun0;->a:Lvn0;

    .line 426
    .line 427
    iget-object v10, v10, Lvn0;->a:Landroid/os/LocaleList;

    .line 428
    .line 429
    invoke-virtual {v10, v7}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    .line 430
    .line 431
    .line 432
    move-result-object v10

    .line 433
    invoke-static {v10}, Lcom/google/mlkit/common/sdkinternal/CommonUtils;->languageTagFromLocale(Ljava/util/Locale;)Ljava/lang/String;

    .line 434
    .line 435
    .line 436
    move-result-object v10

    .line 437
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 438
    .line 439
    .line 440
    add-int/lit8 v11, v9, 0x1

    .line 441
    .line 442
    array-length v12, v2

    .line 443
    if-ge v12, v11, :cond_11

    .line 444
    .line 445
    shr-int/lit8 v13, v12, 0x1

    .line 446
    .line 447
    add-int/2addr v12, v13

    .line 448
    add-int/lit8 v12, v12, 0x1

    .line 449
    .line 450
    if-ge v12, v11, :cond_f

    .line 451
    .line 452
    invoke-static {v9}, Ljava/lang/Integer;->highestOneBit(I)I

    .line 453
    .line 454
    .line 455
    move-result v12

    .line 456
    add-int/2addr v12, v12

    .line 457
    :cond_f
    if-gez v12, :cond_10

    .line 458
    .line 459
    const v12, 0x7fffffff

    .line 460
    .line 461
    .line 462
    :cond_10
    invoke-static {v2, v12}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 463
    .line 464
    .line 465
    move-result-object v2

    .line 466
    :cond_11
    aput-object v10, v2, v9

    .line 467
    .line 468
    add-int/lit8 v7, v7, 0x1

    .line 469
    .line 470
    move v9, v11

    .line 471
    goto :goto_5

    .line 472
    :catchall_0
    move-exception v0

    .line 473
    goto :goto_9

    .line 474
    :cond_12
    sget-object v7, Lhl2;->W:Lgj2;

    .line 475
    .line 476
    if-nez v9, :cond_13

    .line 477
    .line 478
    sget-object v2, Loo2;->Z:Loo2;

    .line 479
    .line 480
    move-object v7, v2

    .line 481
    goto :goto_6

    .line 482
    :cond_13
    new-instance v7, Loo2;

    .line 483
    .line 484
    invoke-direct {v7, v2, v9}, Loo2;-><init>([Ljava/lang/Object;I)V

    .line 485
    .line 486
    .line 487
    :goto_6
    sput-object v7, Lji2;->j:Loo2;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 488
    .line 489
    monitor-exit v6

    .line 490
    :goto_7
    iput-object v7, v5, Let;->e:Ljava/lang/Object;

    .line 491
    .line 492
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 493
    .line 494
    iput-object v2, v5, Let;->h:Ljava/lang/Object;

    .line 495
    .line 496
    iput-object v4, v5, Let;->d:Ljava/lang/Object;

    .line 497
    .line 498
    iput-object v0, v5, Let;->c:Ljava/lang/Object;

    .line 499
    .line 500
    iget-object v0, v1, Lji2;->f:Llf1;

    .line 501
    .line 502
    invoke-virtual {v0}, Llf1;->g()Z

    .line 503
    .line 504
    .line 505
    move-result v0

    .line 506
    if-eqz v0, :cond_14

    .line 507
    .line 508
    iget-object v0, v1, Lji2;->f:Llf1;

    .line 509
    .line 510
    invoke-virtual {v0}, Llf1;->f()Ljava/lang/Object;

    .line 511
    .line 512
    .line 513
    move-result-object v0

    .line 514
    check-cast v0, Ljava/lang/String;

    .line 515
    .line 516
    goto :goto_8

    .line 517
    :cond_14
    iget-object v0, v1, Lji2;->d:Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;

    .line 518
    .line 519
    invoke-virtual {v0}, Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;->getMlSdkInstanceId()Ljava/lang/String;

    .line 520
    .line 521
    .line 522
    move-result-object v0

    .line 523
    :goto_8
    iput-object v0, v5, Let;->f:Ljava/lang/Object;

    .line 524
    .line 525
    const/16 v0, 0xa

    .line 526
    .line 527
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 528
    .line 529
    .line 530
    move-result-object v0

    .line 531
    iput-object v0, v5, Let;->j:Ljava/lang/Object;

    .line 532
    .line 533
    iget v0, v1, Lji2;->h:I

    .line 534
    .line 535
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 536
    .line 537
    .line 538
    move-result-object v0

    .line 539
    iput-object v0, v5, Let;->k:Ljava/lang/Object;

    .line 540
    .line 541
    iput-object v5, v3, Lyo1;->X:Ljava/lang/Object;

    .line 542
    .line 543
    iget-object v0, v1, Lji2;->c:Lei2;

    .line 544
    .line 545
    invoke-virtual {v0, v3}, Lei2;->a(Lyo1;)V

    .line 546
    .line 547
    .line 548
    return-void

    .line 549
    :goto_9
    :try_start_2
    monitor-exit v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 550
    throw v0

    .line 551
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
