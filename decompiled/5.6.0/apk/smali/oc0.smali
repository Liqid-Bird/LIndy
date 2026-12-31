.class public final synthetic Loc0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Li9;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Lqc0;


# direct methods
.method public synthetic constructor <init>(Lqc0;I)V
    .locals 0

    .line 1
    iput p2, p0, Loc0;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Loc0;->W:Lqc0;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;Lao;)V
    .locals 26

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    iget v2, v0, Loc0;->V:I

    .line 6
    .line 7
    const/16 v3, 0xc

    .line 8
    .line 9
    const/16 v4, 0xb

    .line 10
    .line 11
    const/16 v5, 0x6b9

    .line 12
    .line 13
    const-string v6, "com.google"

    .line 14
    .line 15
    const/4 v7, 0x3

    .line 16
    const/4 v8, 0x5

    .line 17
    const-string v9, ", Stacktrace: "

    .line 18
    .line 19
    const-string v10, "Cause: "

    .line 20
    .line 21
    const/4 v11, 0x1

    .line 22
    const/4 v12, 0x0

    .line 23
    const/4 v13, 0x0

    .line 24
    iget-object v0, v0, Loc0;->W:Lqc0;

    .line 25
    .line 26
    packed-switch v2, :pswitch_data_0

    .line 27
    .line 28
    .line 29
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    .line 31
    .line 32
    move-object/from16 v2, p1

    .line 33
    .line 34
    check-cast v2, Ljava/util/List;

    .line 35
    .line 36
    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    check-cast v2, Law0;

    .line 44
    .line 45
    new-instance v3, Lw20;

    .line 46
    .line 47
    invoke-direct {v3, v7, v1}, Lw20;-><init>(ILao;)V

    .line 48
    .line 49
    .line 50
    check-cast v0, Luc0;

    .line 51
    .line 52
    iget-object v1, v2, Law0;->b:Ljava/util/List;

    .line 53
    .line 54
    new-instance v7, Ljava/util/ArrayList;

    .line 55
    .line 56
    invoke-static {v1}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 57
    .line 58
    .line 59
    move-result v8

    .line 60
    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 61
    .line 62
    .line 63
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 68
    .line 69
    .line 70
    move-result v8

    .line 71
    if-eqz v8, :cond_0

    .line 72
    .line 73
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v8

    .line 77
    check-cast v8, Ljava/lang/String;

    .line 78
    .line 79
    new-instance v9, Lcom/google/android/gms/common/api/Scope;

    .line 80
    .line 81
    invoke-direct {v9, v11, v8}, Lcom/google/android/gms/common/api/Scope;-><init>(ILjava/lang/String;)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    goto :goto_0

    .line 88
    :cond_0
    sget-object v1, Lwc0;->V:Lwc0;

    .line 89
    .line 90
    iget-object v0, v0, Luc0;->V:Landroid/content/Context;

    .line 91
    .line 92
    invoke-virtual {v1, v0}, Lwc0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    check-cast v0, Lnq1;

    .line 97
    .line 98
    new-instance v1, Landroid/accounts/Account;

    .line 99
    .line 100
    iget-object v2, v2, Law0;->a:Ljava/lang/String;

    .line 101
    .line 102
    invoke-direct {v1, v2, v6}, Landroid/accounts/Account;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    invoke-static {v7}, Lxq1;->g(Ljava/util/AbstractCollection;)Lxq1;

    .line 106
    .line 107
    .line 108
    move-result-object v2

    .line 109
    new-instance v6, Lcom/google/android/gms/auth/api/identity/RevokeAccessRequest;

    .line 110
    .line 111
    invoke-direct {v6, v2, v1, v13}, Lcom/google/android/gms/auth/api/identity/RevokeAccessRequest;-><init>(Ljava/util/List;Landroid/accounts/Account;Ljava/lang/String;)V

    .line 112
    .line 113
    .line 114
    iget-object v1, v0, Lnq1;->k:Ljava/lang/String;

    .line 115
    .line 116
    new-instance v2, Lcom/google/android/gms/auth/api/identity/RevokeAccessRequest;

    .line 117
    .line 118
    iget-object v7, v6, Lcom/google/android/gms/auth/api/identity/RevokeAccessRequest;->V:Lxq1;

    .line 119
    .line 120
    iget-object v6, v6, Lcom/google/android/gms/auth/api/identity/RevokeAccessRequest;->W:Landroid/accounts/Account;

    .line 121
    .line 122
    invoke-direct {v2, v7, v6, v1}, Lcom/google/android/gms/auth/api/identity/RevokeAccessRequest;-><init>(Ljava/util/List;Landroid/accounts/Account;Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    invoke-static {}, Lek0;->b()Lek0;

    .line 126
    .line 127
    .line 128
    move-result-object v1

    .line 129
    sget-object v6, Lnu1;->c:Ly10;

    .line 130
    .line 131
    filled-new-array {v6}, [Ly10;

    .line 132
    .line 133
    .line 134
    move-result-object v6

    .line 135
    iput-object v6, v1, Lek0;->d:Ljava/lang/Object;

    .line 136
    .line 137
    new-instance v6, Lyo1;

    .line 138
    .line 139
    const/4 v7, 0x2

    .line 140
    invoke-direct {v6, v7, v0, v2}, Lyo1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 141
    .line 142
    .line 143
    iput-object v6, v1, Lek0;->c:Ljava/lang/Object;

    .line 144
    .line 145
    iput v5, v1, Lek0;->b:I

    .line 146
    .line 147
    invoke-virtual {v1}, Lek0;->a()Lek0;

    .line 148
    .line 149
    .line 150
    move-result-object v1

    .line 151
    invoke-virtual {v0, v11, v1}, Lgc0;->b(ILek0;)Lso2;

    .line 152
    .line 153
    .line 154
    move-result-object v0

    .line 155
    new-instance v1, Lh;

    .line 156
    .line 157
    invoke-direct {v1, v4, v3}, Lh;-><init>(ILjava/lang/Object;)V

    .line 158
    .line 159
    .line 160
    new-instance v2, Lep;

    .line 161
    .line 162
    const/16 v4, 0xd

    .line 163
    .line 164
    invoke-direct {v2, v4, v1}, Lep;-><init>(ILjava/lang/Object;)V

    .line 165
    .line 166
    .line 167
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 168
    .line 169
    .line 170
    sget-object v1, Lnf1;->a:Lni0;

    .line 171
    .line 172
    invoke-virtual {v0, v1, v2}, Lso2;->d(Ljava/util/concurrent/Executor;Lbu0;)Lso2;

    .line 173
    .line 174
    .line 175
    new-instance v1, Lep;

    .line 176
    .line 177
    const/16 v2, 0xe

    .line 178
    .line 179
    invoke-direct {v1, v2, v3}, Lep;-><init>(ILjava/lang/Object;)V

    .line 180
    .line 181
    .line 182
    invoke-virtual {v0, v1}, Lso2;->h(Lzt0;)Lso2;

    .line 183
    .line 184
    .line 185
    return-void

    .line 186
    :pswitch_0
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 187
    .line 188
    .line 189
    move-object/from16 v2, p1

    .line 190
    .line 191
    check-cast v2, Ljava/util/List;

    .line 192
    .line 193
    const/4 v3, 0x0

    .line 194
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 195
    .line 196
    .line 197
    move-result-object v4

    .line 198
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 199
    .line 200
    .line 201
    check-cast v4, Llv0;

    .line 202
    .line 203
    invoke-interface {v2, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 204
    .line 205
    .line 206
    move-result-object v2

    .line 207
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 208
    .line 209
    .line 210
    check-cast v2, Ljava/lang/Boolean;

    .line 211
    .line 212
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 213
    .line 214
    .line 215
    move-result v2

    .line 216
    new-instance v5, Lw20;

    .line 217
    .line 218
    const/4 v7, 0x7

    .line 219
    invoke-direct {v5, v7, v1}, Lw20;-><init>(ILao;)V

    .line 220
    .line 221
    .line 222
    check-cast v0, Luc0;

    .line 223
    .line 224
    :try_start_0
    iget-object v1, v4, Llv0;->a:Ljava/util/List;

    .line 225
    .line 226
    new-instance v15, Ljava/util/ArrayList;

    .line 227
    .line 228
    invoke-static {v1}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 229
    .line 230
    .line 231
    move-result v7

    .line 232
    invoke-direct {v15, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 233
    .line 234
    .line 235
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 236
    .line 237
    .line 238
    move-result-object v1

    .line 239
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 240
    .line 241
    .line 242
    move-result v7

    .line 243
    if-eqz v7, :cond_1

    .line 244
    .line 245
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 246
    .line 247
    .line 248
    move-result-object v7

    .line 249
    check-cast v7, Ljava/lang/String;

    .line 250
    .line 251
    new-instance v8, Lcom/google/android/gms/common/api/Scope;

    .line 252
    .line 253
    invoke-direct {v8, v11, v7}, Lcom/google/android/gms/common/api/Scope;-><init>(ILjava/lang/String;)V

    .line 254
    .line 255
    .line 256
    invoke-virtual {v15, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 257
    .line 258
    .line 259
    goto :goto_1

    .line 260
    :catch_0
    move-exception v0

    .line 261
    goto/16 :goto_5

    .line 262
    .line 263
    :cond_1
    invoke-virtual {v15}, Ljava/util/ArrayList;->isEmpty()Z

    .line 264
    .line 265
    .line 266
    move-result v1

    .line 267
    xor-int/2addr v1, v11

    .line 268
    const-string v7, "requestedScopes cannot be null or empty"

    .line 269
    .line 270
    invoke-static {v7, v1}, Lkg2;->a(Ljava/lang/String;Z)V

    .line 271
    .line 272
    .line 273
    iget-object v1, v4, Llv0;->b:Ljava/lang/String;

    .line 274
    .line 275
    if-eqz v1, :cond_2

    .line 276
    .line 277
    invoke-static {v1}, Lkg2;->d(Ljava/lang/String;)V

    .line 278
    .line 279
    .line 280
    move-object/from16 v20, v1

    .line 281
    .line 282
    goto :goto_2

    .line 283
    :cond_2
    move-object/from16 v20, v13

    .line 284
    .line 285
    :goto_2
    iget-object v1, v4, Llv0;->d:Ljava/lang/String;

    .line 286
    .line 287
    if-eqz v1, :cond_3

    .line 288
    .line 289
    move-object/from16 v16, v1

    .line 290
    .line 291
    move/from16 v17, v11

    .line 292
    .line 293
    :goto_3
    move/from16 v25, v17

    .line 294
    .line 295
    goto :goto_4

    .line 296
    :cond_3
    move/from16 v17, v3

    .line 297
    .line 298
    move-object/from16 v16, v13

    .line 299
    .line 300
    goto :goto_3

    .line 301
    :goto_4
    iget-object v1, v4, Llv0;->c:Ljava/lang/String;

    .line 302
    .line 303
    if-eqz v1, :cond_4

    .line 304
    .line 305
    new-instance v13, Landroid/accounts/Account;

    .line 306
    .line 307
    invoke-direct {v13, v1, v6}, Landroid/accounts/Account;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    .line 309
    .line 310
    :cond_4
    move-object/from16 v19, v13

    .line 311
    .line 312
    new-instance v14, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;

    .line 313
    .line 314
    const/16 v24, 0x0

    .line 315
    .line 316
    const/16 v23, 0x0

    .line 317
    .line 318
    const/16 v21, 0x0

    .line 319
    .line 320
    const/16 v18, 0x0

    .line 321
    .line 322
    move/from16 v22, v3

    .line 323
    .line 324
    invoke-direct/range {v14 .. v25}, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;-><init>(Ljava/util/List;Ljava/lang/String;ZZLandroid/accounts/Account;Ljava/lang/String;Ljava/lang/String;ZLandroid/os/Bundle;ZI)V

    .line 325
    .line 326
    .line 327
    sget-object v1, Lwc0;->V:Lwc0;

    .line 328
    .line 329
    iget-object v3, v0, Luc0;->V:Landroid/content/Context;

    .line 330
    .line 331
    invoke-virtual {v1, v3}, Lwc0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 332
    .line 333
    .line 334
    move-result-object v1

    .line 335
    check-cast v1, Lnq1;

    .line 336
    .line 337
    invoke-virtual {v1, v14}, Lnq1;->c(Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;)Lso2;

    .line 338
    .line 339
    .line 340
    move-result-object v1

    .line 341
    new-instance v3, Ltc0;

    .line 342
    .line 343
    invoke-direct {v3, v2, v0, v5}, Ltc0;-><init>(ZLuc0;Lw20;)V

    .line 344
    .line 345
    .line 346
    new-instance v0, Lep;

    .line 347
    .line 348
    const/16 v2, 0xf

    .line 349
    .line 350
    invoke-direct {v0, v2, v3}, Lep;-><init>(ILjava/lang/Object;)V

    .line 351
    .line 352
    .line 353
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 354
    .line 355
    .line 356
    sget-object v2, Lnf1;->a:Lni0;

    .line 357
    .line 358
    invoke-virtual {v1, v2, v0}, Lso2;->d(Ljava/util/concurrent/Executor;Lbu0;)Lso2;

    .line 359
    .line 360
    .line 361
    new-instance v0, Lep;

    .line 362
    .line 363
    const/16 v3, 0x10

    .line 364
    .line 365
    invoke-direct {v0, v3, v5}, Lep;-><init>(ILjava/lang/Object;)V

    .line 366
    .line 367
    .line 368
    invoke-virtual {v1, v2, v0}, Lso2;->c(Ljava/util/concurrent/Executor;Lzt0;)Lso2;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 369
    .line 370
    .line 371
    goto :goto_6

    .line 372
    :goto_5
    new-instance v1, Lk6;

    .line 373
    .line 374
    sget-object v2, Lm6;->API_EXCEPTION:Lm6;

    .line 375
    .line 376
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 377
    .line 378
    .line 379
    move-result-object v3

    .line 380
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 381
    .line 382
    .line 383
    move-result-object v4

    .line 384
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 385
    .line 386
    .line 387
    move-result-object v0

    .line 388
    new-instance v6, Ljava/lang/StringBuilder;

    .line 389
    .line 390
    invoke-direct {v6, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 391
    .line 392
    .line 393
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 394
    .line 395
    .line 396
    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 397
    .line 398
    .line 399
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 400
    .line 401
    .line 402
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 403
    .line 404
    .line 405
    move-result-object v0

    .line 406
    invoke-direct {v1, v2, v3, v0}, Lk6;-><init>(Lm6;Ljava/lang/String;Ljava/lang/String;)V

    .line 407
    .line 408
    .line 409
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 410
    .line 411
    .line 412
    move-result-object v0

    .line 413
    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 414
    .line 415
    .line 416
    move-result-object v0

    .line 417
    invoke-virtual {v5, v0}, Lw20;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 418
    .line 419
    .line 420
    :goto_6
    return-void

    .line 421
    :pswitch_1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 422
    .line 423
    .line 424
    move-object/from16 v2, p1

    .line 425
    .line 426
    check-cast v2, Ljava/util/List;

    .line 427
    .line 428
    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 429
    .line 430
    .line 431
    move-result-object v2

    .line 432
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 433
    .line 434
    .line 435
    check-cast v2, Ljava/lang/String;

    .line 436
    .line 437
    new-instance v6, Lw20;

    .line 438
    .line 439
    const/4 v8, 0x6

    .line 440
    invoke-direct {v6, v8, v1}, Lw20;-><init>(ILao;)V

    .line 441
    .line 442
    .line 443
    check-cast v0, Luc0;

    .line 444
    .line 445
    sget-object v1, Lwc0;->V:Lwc0;

    .line 446
    .line 447
    iget-object v0, v0, Luc0;->V:Landroid/content/Context;

    .line 448
    .line 449
    invoke-virtual {v1, v0}, Lwc0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    .line 451
    .line 452
    move-result-object v0

    .line 453
    check-cast v0, Lnq1;

    .line 454
    .line 455
    iget-object v1, v0, Lnq1;->k:Ljava/lang/String;

    .line 456
    .line 457
    new-instance v8, Lcom/google/android/gms/auth/api/identity/ClearTokenRequest;

    .line 458
    .line 459
    invoke-direct {v8, v2, v1}, Lcom/google/android/gms/auth/api/identity/ClearTokenRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 460
    .line 461
    .line 462
    invoke-static {}, Lek0;->b()Lek0;

    .line 463
    .line 464
    .line 465
    move-result-object v1

    .line 466
    sget-object v2, Lnu1;->d:Ly10;

    .line 467
    .line 468
    filled-new-array {v2}, [Ly10;

    .line 469
    .line 470
    .line 471
    move-result-object v2

    .line 472
    iput-object v2, v1, Lek0;->d:Ljava/lang/Object;

    .line 473
    .line 474
    new-instance v2, Lyo1;

    .line 475
    .line 476
    invoke-direct {v2, v7, v0, v8}, Lyo1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 477
    .line 478
    .line 479
    iput-object v2, v1, Lek0;->c:Ljava/lang/Object;

    .line 480
    .line 481
    iput v5, v1, Lek0;->b:I

    .line 482
    .line 483
    invoke-virtual {v1}, Lek0;->a()Lek0;

    .line 484
    .line 485
    .line 486
    move-result-object v1

    .line 487
    invoke-virtual {v0, v11, v1}, Lgc0;->b(ILek0;)Lso2;

    .line 488
    .line 489
    .line 490
    move-result-object v0

    .line 491
    new-instance v1, Lh;

    .line 492
    .line 493
    const/16 v2, 0xa

    .line 494
    .line 495
    invoke-direct {v1, v2, v6}, Lh;-><init>(ILjava/lang/Object;)V

    .line 496
    .line 497
    .line 498
    new-instance v2, Lep;

    .line 499
    .line 500
    invoke-direct {v2, v4, v1}, Lep;-><init>(ILjava/lang/Object;)V

    .line 501
    .line 502
    .line 503
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 504
    .line 505
    .line 506
    sget-object v1, Lnf1;->a:Lni0;

    .line 507
    .line 508
    invoke-virtual {v0, v1, v2}, Lso2;->d(Ljava/util/concurrent/Executor;Lbu0;)Lso2;

    .line 509
    .line 510
    .line 511
    new-instance v1, Lep;

    .line 512
    .line 513
    invoke-direct {v1, v3, v6}, Lep;-><init>(ILjava/lang/Object;)V

    .line 514
    .line 515
    .line 516
    invoke-virtual {v0, v1}, Lso2;->h(Lzt0;)Lso2;

    .line 517
    .line 518
    .line 519
    return-void

    .line 520
    :pswitch_2
    new-instance v2, Lw20;

    .line 521
    .line 522
    invoke-direct {v2, v8, v1}, Lw20;-><init>(ILao;)V

    .line 523
    .line 524
    .line 525
    check-cast v0, Luc0;

    .line 526
    .line 527
    iget-object v1, v0, Luc0;->W:Lvc0;

    .line 528
    .line 529
    iget-object v0, v0, Luc0;->V:Landroid/content/Context;

    .line 530
    .line 531
    invoke-virtual {v1, v0}, Lvc0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 532
    .line 533
    .line 534
    move-result-object v0

    .line 535
    check-cast v0, Lkr;

    .line 536
    .line 537
    new-instance v1, Lml;

    .line 538
    .line 539
    invoke-direct {v1}, Lml;-><init>()V

    .line 540
    .line 541
    .line 542
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    .line 543
    .line 544
    .line 545
    move-result-object v4

    .line 546
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 547
    .line 548
    .line 549
    new-instance v5, Ld50;

    .line 550
    .line 551
    invoke-direct {v5, v3, v2}, Ld50;-><init>(ILjava/lang/Object;)V

    .line 552
    .line 553
    .line 554
    new-instance v2, Ld50;

    .line 555
    .line 556
    iget-object v0, v0, Lkr;->a:Landroid/content/Context;

    .line 557
    .line 558
    invoke-direct {v2, v8, v0}, Ld50;-><init>(ILjava/lang/Object;)V

    .line 559
    .line 560
    .line 561
    const-string v0, "androidx.credentials.TYPE_CLEAR_CREDENTIAL_STATE"

    .line 562
    .line 563
    invoke-static {v2, v0}, Ld50;->n(Ld50;Ljava/lang/Object;)Lnr;

    .line 564
    .line 565
    .line 566
    move-result-object v0

    .line 567
    if-nez v0, :cond_5

    .line 568
    .line 569
    new-instance v0, Lkl;

    .line 570
    .line 571
    invoke-direct {v0}, Lkl;-><init>()V

    .line 572
    .line 573
    .line 574
    invoke-virtual {v5, v0}, Ld50;->h(Ljava/lang/Object;)V

    .line 575
    .line 576
    .line 577
    goto :goto_7

    .line 578
    :cond_5
    invoke-interface {v0, v1, v13, v4, v5}, Lnr;->onClearCredential(Lml;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljr;)V

    .line 579
    .line 580
    .line 581
    :goto_7
    return-void

    .line 582
    :pswitch_3
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 583
    .line 584
    .line 585
    move-object/from16 v2, p1

    .line 586
    .line 587
    check-cast v2, Ljava/util/List;

    .line 588
    .line 589
    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 590
    .line 591
    .line 592
    move-result-object v2

    .line 593
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 594
    .line 595
    .line 596
    check-cast v2, Lnb0;

    .line 597
    .line 598
    new-instance v3, Lw20;

    .line 599
    .line 600
    const/4 v4, 0x4

    .line 601
    invoke-direct {v3, v4, v1}, Lw20;-><init>(ILao;)V

    .line 602
    .line 603
    .line 604
    check-cast v0, Luc0;

    .line 605
    .line 606
    iget-object v1, v2, Lnb0;->e:Ljava/lang/String;

    .line 607
    .line 608
    :try_start_1
    iget-object v4, v2, Lnb0;->c:Ljava/lang/String;

    .line 609
    .line 610
    if-eqz v4, :cond_e

    .line 611
    .line 612
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 613
    .line 614
    .line 615
    move-result v5

    .line 616
    if-nez v5, :cond_6

    .line 617
    .line 618
    goto/16 :goto_a

    .line 619
    .line 620
    :cond_6
    iget-object v15, v0, Luc0;->Y:Lm40;

    .line 621
    .line 622
    if-nez v15, :cond_7

    .line 623
    .line 624
    new-instance v0, Lgb0;

    .line 625
    .line 626
    sget-object v1, Lib0;->NO_ACTIVITY:Lib0;

    .line 627
    .line 628
    const-string v2, "No activity available"

    .line 629
    .line 630
    invoke-direct {v0, v1, v2, v13}, Lgb0;-><init>(Lib0;Ljava/lang/String;Ljava/lang/String;)V

    .line 631
    .line 632
    .line 633
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 634
    .line 635
    .line 636
    move-result-object v0

    .line 637
    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 638
    .line 639
    .line 640
    move-result-object v0

    .line 641
    invoke-virtual {v3, v0}, Lw20;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 642
    .line 643
    .line 644
    goto/16 :goto_c

    .line 645
    .line 646
    :catch_1
    move-exception v0

    .line 647
    goto/16 :goto_b

    .line 648
    .line 649
    :cond_7
    iget-boolean v5, v2, Lnb0;->a:Z

    .line 650
    .line 651
    if-eqz v5, :cond_a

    .line 652
    .line 653
    iget-object v2, v2, Lnb0;->d:Ljava/lang/String;

    .line 654
    .line 655
    if-eqz v2, :cond_8

    .line 656
    .line 657
    goto :goto_8

    .line 658
    :cond_8
    move-object v2, v13

    .line 659
    :goto_8
    if-eqz v1, :cond_9

    .line 660
    .line 661
    move-object v13, v1

    .line 662
    :cond_9
    new-instance v1, Lcc0;

    .line 663
    .line 664
    invoke-direct {v1, v4, v2, v13}, Lcc0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 665
    .line 666
    .line 667
    goto :goto_9

    .line 668
    :cond_a
    iget-object v2, v2, Lnb0;->b:Lmb0;

    .line 669
    .line 670
    iget-boolean v5, v2, Lmb0;->a:Z

    .line 671
    .line 672
    iget-boolean v2, v2, Lmb0;->b:Z

    .line 673
    .line 674
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 675
    .line 676
    .line 677
    move-result v6

    .line 678
    if-lez v6, :cond_d

    .line 679
    .line 680
    if-eqz v1, :cond_b

    .line 681
    .line 682
    move-object v13, v1

    .line 683
    :cond_b
    new-instance v1, Lvb0;

    .line 684
    .line 685
    invoke-direct {v1, v4, v13, v5, v2}, Lvb0;-><init>(Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 686
    .line 687
    .line 688
    :goto_9
    new-instance v2, Ljava/util/ArrayList;

    .line 689
    .line 690
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 691
    .line 692
    .line 693
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 694
    .line 695
    .line 696
    iget-object v1, v0, Luc0;->W:Lvc0;

    .line 697
    .line 698
    iget-object v4, v0, Luc0;->V:Landroid/content/Context;

    .line 699
    .line 700
    invoke-virtual {v1, v4}, Lvc0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 701
    .line 702
    .line 703
    new-instance v1, Llb0;

    .line 704
    .line 705
    invoke-static {v2}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 706
    .line 707
    .line 708
    move-result-object v2

    .line 709
    invoke-direct {v1, v2}, Llb0;-><init>(Ljava/util/List;)V

    .line 710
    .line 711
    .line 712
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    .line 713
    .line 714
    .line 715
    move-result-object v18

    .line 716
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 717
    .line 718
    .line 719
    new-instance v2, Lao;

    .line 720
    .line 721
    const/16 v4, 0x1b

    .line 722
    .line 723
    invoke-direct {v2, v4, v0, v3}, Lao;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 724
    .line 725
    .line 726
    new-instance v0, Ld50;

    .line 727
    .line 728
    invoke-direct {v0, v8, v15}, Ld50;-><init>(ILjava/lang/Object;)V

    .line 729
    .line 730
    .line 731
    invoke-static {v0, v1}, Ld50;->n(Ld50;Ljava/lang/Object;)Lnr;

    .line 732
    .line 733
    .line 734
    move-result-object v14

    .line 735
    if-nez v14, :cond_c

    .line 736
    .line 737
    new-instance v0, Lkb0;

    .line 738
    .line 739
    const-string v1, "getCredentialAsync no provider dependencies found - please ensure the desired provider dependencies are added"

    .line 740
    .line 741
    invoke-direct {v0, v1}, Lkb0;-><init>(Ljava/lang/CharSequence;)V

    .line 742
    .line 743
    .line 744
    invoke-virtual {v2, v0}, Lao;->h(Ljava/lang/Object;)V

    .line 745
    .line 746
    .line 747
    goto :goto_c

    .line 748
    :cond_c
    const/16 v17, 0x0

    .line 749
    .line 750
    move-object/from16 v16, v1

    .line 751
    .line 752
    move-object/from16 v19, v2

    .line 753
    .line 754
    invoke-interface/range {v14 .. v19}, Lnr;->onGetCredential(Landroid/content/Context;Llb0;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljr;)V

    .line 755
    .line 756
    .line 757
    goto :goto_c

    .line 758
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 759
    .line 760
    const-string v1, "serverClientId should not be empty"

    .line 761
    .line 762
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 763
    .line 764
    .line 765
    throw v0

    .line 766
    :cond_e
    :goto_a
    new-instance v0, Lgb0;

    .line 767
    .line 768
    sget-object v1, Lib0;->MISSING_SERVER_CLIENT_ID:Lib0;

    .line 769
    .line 770
    const-string v2, "CredentialManager requires a serverClientId."

    .line 771
    .line 772
    invoke-direct {v0, v1, v2, v13}, Lgb0;-><init>(Lib0;Ljava/lang/String;Ljava/lang/String;)V

    .line 773
    .line 774
    .line 775
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 776
    .line 777
    .line 778
    move-result-object v0

    .line 779
    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 780
    .line 781
    .line 782
    move-result-object v0

    .line 783
    invoke-virtual {v3, v0}, Lw20;->d(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 784
    .line 785
    .line 786
    goto :goto_c

    .line 787
    :goto_b
    new-instance v1, Lgb0;

    .line 788
    .line 789
    sget-object v2, Lib0;->UNKNOWN:Lib0;

    .line 790
    .line 791
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 792
    .line 793
    .line 794
    move-result-object v4

    .line 795
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 796
    .line 797
    .line 798
    move-result-object v5

    .line 799
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 800
    .line 801
    .line 802
    move-result-object v0

    .line 803
    new-instance v6, Ljava/lang/StringBuilder;

    .line 804
    .line 805
    invoke-direct {v6, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 806
    .line 807
    .line 808
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 809
    .line 810
    .line 811
    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 812
    .line 813
    .line 814
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 815
    .line 816
    .line 817
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 818
    .line 819
    .line 820
    move-result-object v0

    .line 821
    invoke-direct {v1, v2, v4, v0}, Lgb0;-><init>(Lib0;Ljava/lang/String;Ljava/lang/String;)V

    .line 822
    .line 823
    .line 824
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 825
    .line 826
    .line 827
    move-result-object v0

    .line 828
    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 829
    .line 830
    .line 831
    move-result-object v0

    .line 832
    invoke-virtual {v3, v0}, Lw20;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 833
    .line 834
    .line 835
    :goto_c
    return-void

    .line 836
    :pswitch_4
    :try_start_2
    check-cast v0, Luc0;

    .line 837
    .line 838
    iget-object v0, v0, Luc0;->V:Landroid/content/Context;

    .line 839
    .line 840
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 841
    .line 842
    .line 843
    move-result-object v2

    .line 844
    const-string v3, "default_web_client_id"

    .line 845
    .line 846
    const-string v4, "string"

    .line 847
    .line 848
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 849
    .line 850
    .line 851
    move-result-object v5

    .line 852
    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 853
    .line 854
    .line 855
    move-result v2

    .line 856
    if-eqz v2, :cond_f

    .line 857
    .line 858
    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 859
    .line 860
    .line 861
    move-result-object v0

    .line 862
    goto :goto_d

    .line 863
    :cond_f
    move-object v0, v13

    .line 864
    :goto_d
    invoke-static {v0}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 865
    .line 866
    .line 867
    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 868
    goto :goto_e

    .line 869
    :catchall_0
    move-exception v0

    .line 870
    instance-of v2, v0, Lf50;

    .line 871
    .line 872
    if-eqz v2, :cond_10

    .line 873
    .line 874
    check-cast v0, Lf50;

    .line 875
    .line 876
    iget-object v2, v0, Lf50;->V:Ljava/lang/String;

    .line 877
    .line 878
    iget-object v0, v0, Lf50;->W:Ljava/lang/String;

    .line 879
    .line 880
    filled-new-array {v2, v0, v13}, [Ljava/lang/Object;

    .line 881
    .line 882
    .line 883
    move-result-object v0

    .line 884
    invoke-static {v0}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 885
    .line 886
    .line 887
    move-result-object v0

    .line 888
    goto :goto_e

    .line 889
    :cond_10
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 890
    .line 891
    .line 892
    move-result-object v2

    .line 893
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 894
    .line 895
    .line 896
    move-result-object v2

    .line 897
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    .line 898
    .line 899
    .line 900
    move-result-object v3

    .line 901
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 902
    .line 903
    .line 904
    move-result-object v4

    .line 905
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 906
    .line 907
    .line 908
    move-result-object v0

    .line 909
    new-instance v5, Ljava/lang/StringBuilder;

    .line 910
    .line 911
    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 912
    .line 913
    .line 914
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 915
    .line 916
    .line 917
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 918
    .line 919
    .line 920
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 921
    .line 922
    .line 923
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 924
    .line 925
    .line 926
    move-result-object v0

    .line 927
    filled-new-array {v2, v3, v0}, [Ljava/lang/String;

    .line 928
    .line 929
    .line 930
    move-result-object v0

    .line 931
    invoke-static {v0}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 932
    .line 933
    .line 934
    move-result-object v0

    .line 935
    :goto_e
    invoke-virtual {v1, v0}, Lao;->p(Ljava/lang/Object;)V

    .line 936
    .line 937
    .line 938
    return-void

    .line 939
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
