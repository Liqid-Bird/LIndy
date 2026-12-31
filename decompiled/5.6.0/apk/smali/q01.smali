.class public final Lq01;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lq01;->a:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget v0, v0, Lq01;->a:I

    .line 6
    .line 7
    const-wide/16 v2, 0x0

    .line 8
    .line 9
    const/4 v4, 0x4

    .line 10
    const/4 v5, 0x3

    .line 11
    const/4 v6, 0x2

    .line 12
    const/4 v7, 0x1

    .line 13
    const/4 v8, 0x0

    .line 14
    const/4 v9, 0x0

    .line 15
    packed-switch v0, :pswitch_data_0

    .line 16
    .line 17
    .line 18
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-ge v2, v0, :cond_2

    .line 27
    .line 28
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 29
    .line 30
    .line 31
    move-result v2

    .line 32
    int-to-char v3, v2

    .line 33
    if-eq v3, v7, :cond_1

    .line 34
    .line 35
    if-eq v3, v6, :cond_0

    .line 36
    .line 37
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 38
    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_0
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v9

    .line 45
    goto :goto_0

    .line 46
    :cond_1
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 47
    .line 48
    .line 49
    move-result v8

    .line 50
    goto :goto_0

    .line 51
    :cond_2
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 52
    .line 53
    .line 54
    new-instance v0, Ln9;

    .line 55
    .line 56
    invoke-direct {v0, v9, v8}, Ln9;-><init>(Ljava/lang/String;Z)V

    .line 57
    .line 58
    .line 59
    return-object v0

    .line 60
    :pswitch_0
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 61
    .line 62
    .line 63
    move-result v0

    .line 64
    move v11, v8

    .line 65
    move v14, v11

    .line 66
    move/from16 v17, v14

    .line 67
    .line 68
    move-object v12, v9

    .line 69
    move-object v13, v12

    .line 70
    move-object v15, v13

    .line 71
    move-object/from16 v16, v15

    .line 72
    .line 73
    move-object/from16 v18, v16

    .line 74
    .line 75
    move-object/from16 v19, v18

    .line 76
    .line 77
    :goto_1
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 78
    .line 79
    .line 80
    move-result v2

    .line 81
    if-ge v2, v0, :cond_3

    .line 82
    .line 83
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 84
    .line 85
    .line 86
    move-result v2

    .line 87
    int-to-char v3, v2

    .line 88
    packed-switch v3, :pswitch_data_1

    .line 89
    .line 90
    .line 91
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 92
    .line 93
    .line 94
    goto :goto_1

    .line 95
    :pswitch_1
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v19

    .line 99
    goto :goto_1

    .line 100
    :pswitch_2
    sget-object v3, Ljr1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 101
    .line 102
    invoke-static {v1, v2, v3}, Lwg2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 103
    .line 104
    .line 105
    move-result-object v18

    .line 106
    goto :goto_1

    .line 107
    :pswitch_3
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 108
    .line 109
    .line 110
    move-result v17

    .line 111
    goto :goto_1

    .line 112
    :pswitch_4
    invoke-static {v2, v1}, Lwg2;->f(ILandroid/os/Parcel;)Ljava/util/ArrayList;

    .line 113
    .line 114
    .line 115
    move-result-object v16

    .line 116
    goto :goto_1

    .line 117
    :pswitch_5
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v15

    .line 121
    goto :goto_1

    .line 122
    :pswitch_6
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 123
    .line 124
    .line 125
    move-result v14

    .line 126
    goto :goto_1

    .line 127
    :pswitch_7
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object v13

    .line 131
    goto :goto_1

    .line 132
    :pswitch_8
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v12

    .line 136
    goto :goto_1

    .line 137
    :pswitch_9
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 138
    .line 139
    .line 140
    move-result v11

    .line 141
    goto :goto_1

    .line 142
    :cond_3
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 143
    .line 144
    .line 145
    new-instance v10, Lm9;

    .line 146
    .line 147
    invoke-direct/range {v10 .. v19}, Lm9;-><init>(ZLjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/util/ArrayList;ZLjava/util/ArrayList;Ljava/lang/String;)V

    .line 148
    .line 149
    .line 150
    return-object v10

    .line 151
    :pswitch_a
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 152
    .line 153
    .line 154
    move-result v0

    .line 155
    move v15, v8

    .line 156
    move/from16 v16, v15

    .line 157
    .line 158
    move-object v11, v9

    .line 159
    move-object v12, v11

    .line 160
    move-object v13, v12

    .line 161
    move-object v14, v13

    .line 162
    move-object/from16 v17, v14

    .line 163
    .line 164
    :goto_2
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 165
    .line 166
    .line 167
    move-result v2

    .line 168
    if-ge v2, v0, :cond_4

    .line 169
    .line 170
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 171
    .line 172
    .line 173
    move-result v2

    .line 174
    int-to-char v3, v2

    .line 175
    packed-switch v3, :pswitch_data_2

    .line 176
    .line 177
    .line 178
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 179
    .line 180
    .line 181
    goto :goto_2

    .line 182
    :pswitch_b
    sget-object v3, Ljr1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 183
    .line 184
    invoke-static {v1, v2, v3}, Lwg2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 185
    .line 186
    .line 187
    move-result-object v17

    .line 188
    goto :goto_2

    .line 189
    :pswitch_c
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 190
    .line 191
    .line 192
    move-result v16

    .line 193
    goto :goto_2

    .line 194
    :pswitch_d
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 195
    .line 196
    .line 197
    move-result v15

    .line 198
    goto :goto_2

    .line 199
    :pswitch_e
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 200
    .line 201
    .line 202
    move-result-object v14

    .line 203
    goto :goto_2

    .line 204
    :pswitch_f
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 205
    .line 206
    .line 207
    move-result-object v13

    .line 208
    goto :goto_2

    .line 209
    :pswitch_10
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    move-result-object v12

    .line 213
    goto :goto_2

    .line 214
    :pswitch_11
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object v11

    .line 218
    goto :goto_2

    .line 219
    :cond_4
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 220
    .line 221
    .line 222
    new-instance v10, Lbc0;

    .line 223
    .line 224
    invoke-direct/range {v10 .. v17}, Lbc0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/util/List;)V

    .line 225
    .line 226
    .line 227
    return-object v10

    .line 228
    :pswitch_12
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 229
    .line 230
    .line 231
    move-result v0

    .line 232
    move-object v2, v9

    .line 233
    :goto_3
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 234
    .line 235
    .line 236
    move-result v3

    .line 237
    if-ge v3, v0, :cond_7

    .line 238
    .line 239
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 240
    .line 241
    .line 242
    move-result v3

    .line 243
    int-to-char v4, v3

    .line 244
    if-eq v4, v7, :cond_6

    .line 245
    .line 246
    if-eq v4, v6, :cond_5

    .line 247
    .line 248
    invoke-static {v3, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 249
    .line 250
    .line 251
    goto :goto_3

    .line 252
    :cond_5
    invoke-static {v3, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 253
    .line 254
    .line 255
    move-result-object v2

    .line 256
    goto :goto_3

    .line 257
    :cond_6
    invoke-static {v3, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 258
    .line 259
    .line 260
    move-result-object v9

    .line 261
    goto :goto_3

    .line 262
    :cond_7
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 263
    .line 264
    .line 265
    new-instance v0, Lcom/google/android/gms/auth/api/identity/ClearTokenRequest;

    .line 266
    .line 267
    invoke-direct {v0, v9, v2}, Lcom/google/android/gms/auth/api/identity/ClearTokenRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    .line 269
    .line 270
    return-object v0

    .line 271
    :pswitch_13
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 272
    .line 273
    .line 274
    move-result v0

    .line 275
    :goto_4
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 276
    .line 277
    .line 278
    move-result v2

    .line 279
    if-ge v2, v0, :cond_a

    .line 280
    .line 281
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 282
    .line 283
    .line 284
    move-result v2

    .line 285
    int-to-char v3, v2

    .line 286
    if-eq v3, v7, :cond_9

    .line 287
    .line 288
    if-eq v3, v6, :cond_8

    .line 289
    .line 290
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 291
    .line 292
    .line 293
    goto :goto_4

    .line 294
    :cond_8
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 295
    .line 296
    .line 297
    move-result v8

    .line 298
    goto :goto_4

    .line 299
    :cond_9
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 300
    .line 301
    .line 302
    move-result-object v9

    .line 303
    goto :goto_4

    .line 304
    :cond_a
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 305
    .line 306
    .line 307
    new-instance v0, Ljr1;

    .line 308
    .line 309
    invoke-direct {v0, v9, v8}, Ljr1;-><init>(Ljava/lang/String;Z)V

    .line 310
    .line 311
    .line 312
    return-object v0

    .line 313
    :pswitch_14
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 314
    .line 315
    .line 316
    move-result v0

    .line 317
    :goto_5
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 318
    .line 319
    .line 320
    move-result v2

    .line 321
    if-ge v2, v0, :cond_c

    .line 322
    .line 323
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 324
    .line 325
    .line 326
    move-result v2

    .line 327
    int-to-char v3, v2

    .line 328
    if-eq v3, v7, :cond_b

    .line 329
    .line 330
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 331
    .line 332
    .line 333
    goto :goto_5

    .line 334
    :cond_b
    sget-object v3, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 335
    .line 336
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 337
    .line 338
    .line 339
    move-result-object v2

    .line 340
    move-object v9, v2

    .line 341
    check-cast v9, Landroid/app/PendingIntent;

    .line 342
    .line 343
    goto :goto_5

    .line 344
    :cond_c
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 345
    .line 346
    .line 347
    new-instance v0, Lr9;

    .line 348
    .line 349
    invoke-direct {v0, v9}, Lr9;-><init>(Landroid/app/PendingIntent;)V

    .line 350
    .line 351
    .line 352
    return-object v0

    .line 353
    :pswitch_15
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 354
    .line 355
    .line 356
    move-result v0

    .line 357
    const-string v2, ""

    .line 358
    .line 359
    move-object v3, v2

    .line 360
    :goto_6
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 361
    .line 362
    .line 363
    move-result v5

    .line 364
    if-ge v5, v0, :cond_10

    .line 365
    .line 366
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 367
    .line 368
    .line 369
    move-result v5

    .line 370
    int-to-char v6, v5

    .line 371
    if-eq v6, v4, :cond_f

    .line 372
    .line 373
    const/4 v7, 0x7

    .line 374
    if-eq v6, v7, :cond_e

    .line 375
    .line 376
    const/16 v7, 0x8

    .line 377
    .line 378
    if-eq v6, v7, :cond_d

    .line 379
    .line 380
    invoke-static {v5, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 381
    .line 382
    .line 383
    goto :goto_6

    .line 384
    :cond_d
    invoke-static {v5, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 385
    .line 386
    .line 387
    move-result-object v3

    .line 388
    goto :goto_6

    .line 389
    :cond_e
    sget-object v6, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 390
    .line 391
    invoke-static {v1, v5, v6}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 392
    .line 393
    .line 394
    move-result-object v5

    .line 395
    move-object v9, v5

    .line 396
    check-cast v9, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 397
    .line 398
    goto :goto_6

    .line 399
    :cond_f
    invoke-static {v5, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 400
    .line 401
    .line 402
    move-result-object v2

    .line 403
    goto :goto_6

    .line 404
    :cond_10
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 405
    .line 406
    .line 407
    new-instance v0, Lcom/google/android/gms/auth/api/signin/SignInAccount;

    .line 408
    .line 409
    invoke-direct {v0, v2, v9, v3}, Lcom/google/android/gms/auth/api/signin/SignInAccount;-><init>(Ljava/lang/String;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;Ljava/lang/String;)V

    .line 410
    .line 411
    .line 412
    return-object v0

    .line 413
    :pswitch_16
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 414
    .line 415
    .line 416
    move-result v0

    .line 417
    move v14, v8

    .line 418
    move v15, v14

    .line 419
    move/from16 v18, v15

    .line 420
    .line 421
    move-object v11, v9

    .line 422
    move-object v12, v11

    .line 423
    move-object v13, v12

    .line 424
    move-object/from16 v16, v13

    .line 425
    .line 426
    move-object/from16 v17, v16

    .line 427
    .line 428
    :goto_7
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 429
    .line 430
    .line 431
    move-result v2

    .line 432
    if-ge v2, v0, :cond_11

    .line 433
    .line 434
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 435
    .line 436
    .line 437
    move-result v2

    .line 438
    int-to-char v3, v2

    .line 439
    packed-switch v3, :pswitch_data_3

    .line 440
    .line 441
    .line 442
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 443
    .line 444
    .line 445
    goto :goto_7

    .line 446
    :pswitch_17
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 447
    .line 448
    .line 449
    move-result v18

    .line 450
    goto :goto_7

    .line 451
    :pswitch_18
    sget-object v3, Ln9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 452
    .line 453
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 454
    .line 455
    .line 456
    move-result-object v2

    .line 457
    move-object/from16 v17, v2

    .line 458
    .line 459
    check-cast v17, Ln9;

    .line 460
    .line 461
    goto :goto_7

    .line 462
    :pswitch_19
    sget-object v3, Lo9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 463
    .line 464
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 465
    .line 466
    .line 467
    move-result-object v2

    .line 468
    move-object/from16 v16, v2

    .line 469
    .line 470
    check-cast v16, Lo9;

    .line 471
    .line 472
    goto :goto_7

    .line 473
    :pswitch_1a
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 474
    .line 475
    .line 476
    move-result v15

    .line 477
    goto :goto_7

    .line 478
    :pswitch_1b
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 479
    .line 480
    .line 481
    move-result v14

    .line 482
    goto :goto_7

    .line 483
    :pswitch_1c
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 484
    .line 485
    .line 486
    move-result-object v13

    .line 487
    goto :goto_7

    .line 488
    :pswitch_1d
    sget-object v3, Lm9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 489
    .line 490
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 491
    .line 492
    .line 493
    move-result-object v2

    .line 494
    move-object v12, v2

    .line 495
    check-cast v12, Lm9;

    .line 496
    .line 497
    goto :goto_7

    .line 498
    :pswitch_1e
    sget-object v3, Lp9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 499
    .line 500
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 501
    .line 502
    .line 503
    move-result-object v2

    .line 504
    move-object v11, v2

    .line 505
    check-cast v11, Lp9;

    .line 506
    .line 507
    goto :goto_7

    .line 508
    :cond_11
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 509
    .line 510
    .line 511
    new-instance v10, Lq9;

    .line 512
    .line 513
    invoke-direct/range {v10 .. v18}, Lq9;-><init>(Lp9;Lm9;Ljava/lang/String;ZILo9;Ln9;Z)V

    .line 514
    .line 515
    .line 516
    return-object v10

    .line 517
    :pswitch_1f
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 518
    .line 519
    .line 520
    move-result v0

    .line 521
    move-object v2, v9

    .line 522
    move-object v3, v2

    .line 523
    move-object v4, v3

    .line 524
    move-object v5, v4

    .line 525
    move-object v6, v5

    .line 526
    move-object v7, v6

    .line 527
    move-object v8, v7

    .line 528
    :goto_8
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 529
    .line 530
    .line 531
    move-result v9

    .line 532
    if-ge v9, v0, :cond_12

    .line 533
    .line 534
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 535
    .line 536
    .line 537
    move-result v9

    .line 538
    int-to-char v10, v9

    .line 539
    packed-switch v10, :pswitch_data_4

    .line 540
    .line 541
    .line 542
    invoke-static {v9, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 543
    .line 544
    .line 545
    goto :goto_8

    .line 546
    :pswitch_20
    invoke-static {v9, v1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 547
    .line 548
    .line 549
    move-result-object v8

    .line 550
    goto :goto_8

    .line 551
    :pswitch_21
    sget-object v7, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 552
    .line 553
    invoke-static {v1, v9, v7}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 554
    .line 555
    .line 556
    move-result-object v7

    .line 557
    check-cast v7, Landroid/app/PendingIntent;

    .line 558
    .line 559
    goto :goto_8

    .line 560
    :pswitch_22
    sget-object v6, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 561
    .line 562
    invoke-static {v1, v9, v6}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 563
    .line 564
    .line 565
    move-result-object v6

    .line 566
    check-cast v6, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 567
    .line 568
    goto :goto_8

    .line 569
    :pswitch_23
    invoke-static {v9, v1}, Lwg2;->f(ILandroid/os/Parcel;)Ljava/util/ArrayList;

    .line 570
    .line 571
    .line 572
    move-result-object v5

    .line 573
    goto :goto_8

    .line 574
    :pswitch_24
    invoke-static {v9, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 575
    .line 576
    .line 577
    move-result-object v4

    .line 578
    goto :goto_8

    .line 579
    :pswitch_25
    invoke-static {v9, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 580
    .line 581
    .line 582
    move-result-object v3

    .line 583
    goto :goto_8

    .line 584
    :pswitch_26
    invoke-static {v9, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 585
    .line 586
    .line 587
    move-result-object v2

    .line 588
    goto :goto_8

    .line 589
    :cond_12
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 590
    .line 591
    .line 592
    new-instance v1, Lj6;

    .line 593
    .line 594
    invoke-direct/range {v1 .. v8}, Lj6;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;Landroid/app/PendingIntent;Landroid/os/Bundle;)V

    .line 595
    .line 596
    .line 597
    return-object v1

    .line 598
    :pswitch_27
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 599
    .line 600
    .line 601
    move-result v0

    .line 602
    move v13, v8

    .line 603
    move v14, v13

    .line 604
    move/from16 v18, v14

    .line 605
    .line 606
    move/from16 v20, v18

    .line 607
    .line 608
    move/from16 v21, v20

    .line 609
    .line 610
    move-object v11, v9

    .line 611
    move-object v12, v11

    .line 612
    move-object v15, v12

    .line 613
    move-object/from16 v16, v15

    .line 614
    .line 615
    move-object/from16 v17, v16

    .line 616
    .line 617
    move-object/from16 v19, v17

    .line 618
    .line 619
    :goto_9
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 620
    .line 621
    .line 622
    move-result v2

    .line 623
    if-ge v2, v0, :cond_13

    .line 624
    .line 625
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 626
    .line 627
    .line 628
    move-result v2

    .line 629
    int-to-char v3, v2

    .line 630
    packed-switch v3, :pswitch_data_5

    .line 631
    .line 632
    .line 633
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 634
    .line 635
    .line 636
    goto :goto_9

    .line 637
    :pswitch_28
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 638
    .line 639
    .line 640
    move-result v21

    .line 641
    goto :goto_9

    .line 642
    :pswitch_29
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 643
    .line 644
    .line 645
    move-result v20

    .line 646
    goto :goto_9

    .line 647
    :pswitch_2a
    invoke-static {v2, v1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 648
    .line 649
    .line 650
    move-result-object v19

    .line 651
    goto :goto_9

    .line 652
    :pswitch_2b
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 653
    .line 654
    .line 655
    move-result v18

    .line 656
    goto :goto_9

    .line 657
    :pswitch_2c
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 658
    .line 659
    .line 660
    move-result-object v17

    .line 661
    goto :goto_9

    .line 662
    :pswitch_2d
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 663
    .line 664
    .line 665
    move-result-object v16

    .line 666
    goto :goto_9

    .line 667
    :pswitch_2e
    sget-object v3, Landroid/accounts/Account;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 668
    .line 669
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 670
    .line 671
    .line 672
    move-result-object v2

    .line 673
    move-object v15, v2

    .line 674
    check-cast v15, Landroid/accounts/Account;

    .line 675
    .line 676
    goto :goto_9

    .line 677
    :pswitch_2f
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 678
    .line 679
    .line 680
    move-result v14

    .line 681
    goto :goto_9

    .line 682
    :pswitch_30
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 683
    .line 684
    .line 685
    move-result v13

    .line 686
    goto :goto_9

    .line 687
    :pswitch_31
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 688
    .line 689
    .line 690
    move-result-object v12

    .line 691
    goto :goto_9

    .line 692
    :pswitch_32
    sget-object v3, Lcom/google/android/gms/common/api/Scope;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 693
    .line 694
    invoke-static {v1, v2, v3}, Lwg2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 695
    .line 696
    .line 697
    move-result-object v11

    .line 698
    goto :goto_9

    .line 699
    :cond_13
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 700
    .line 701
    .line 702
    new-instance v10, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;

    .line 703
    .line 704
    invoke-direct/range {v10 .. v21}, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;-><init>(Ljava/util/List;Ljava/lang/String;ZZLandroid/accounts/Account;Ljava/lang/String;Ljava/lang/String;ZLandroid/os/Bundle;ZI)V

    .line 705
    .line 706
    .line 707
    return-object v10

    .line 708
    :pswitch_33
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 709
    .line 710
    .line 711
    move-result v0

    .line 712
    move v11, v8

    .line 713
    move v14, v11

    .line 714
    move v15, v14

    .line 715
    move-object v12, v9

    .line 716
    move-object v13, v12

    .line 717
    :goto_a
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 718
    .line 719
    .line 720
    move-result v2

    .line 721
    if-ge v2, v0, :cond_1a

    .line 722
    .line 723
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 724
    .line 725
    .line 726
    move-result v2

    .line 727
    int-to-char v3, v2

    .line 728
    if-eq v3, v7, :cond_19

    .line 729
    .line 730
    if-eq v3, v6, :cond_17

    .line 731
    .line 732
    if-eq v3, v5, :cond_16

    .line 733
    .line 734
    if-eq v3, v4, :cond_15

    .line 735
    .line 736
    const/4 v8, 0x5

    .line 737
    if-eq v3, v8, :cond_14

    .line 738
    .line 739
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 740
    .line 741
    .line 742
    goto :goto_a

    .line 743
    :cond_14
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 744
    .line 745
    .line 746
    move-result v15

    .line 747
    goto :goto_a

    .line 748
    :cond_15
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 749
    .line 750
    .line 751
    move-result v14

    .line 752
    goto :goto_a

    .line 753
    :cond_16
    sget-object v3, Lmo;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 754
    .line 755
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 756
    .line 757
    .line 758
    move-result-object v2

    .line 759
    move-object v13, v2

    .line 760
    check-cast v13, Lmo;

    .line 761
    .line 762
    goto :goto_a

    .line 763
    :cond_17
    invoke-static {v2, v1}, Lwg2;->n(ILandroid/os/Parcel;)I

    .line 764
    .line 765
    .line 766
    move-result v2

    .line 767
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 768
    .line 769
    .line 770
    move-result v3

    .line 771
    if-nez v2, :cond_18

    .line 772
    .line 773
    move-object v12, v9

    .line 774
    goto :goto_a

    .line 775
    :cond_18
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 776
    .line 777
    .line 778
    move-result-object v8

    .line 779
    add-int/2addr v3, v2

    .line 780
    invoke-virtual {v1, v3}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 781
    .line 782
    .line 783
    move-object v12, v8

    .line 784
    goto :goto_a

    .line 785
    :cond_19
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 786
    .line 787
    .line 788
    move-result v11

    .line 789
    goto :goto_a

    .line 790
    :cond_1a
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 791
    .line 792
    .line 793
    new-instance v10, Lkq1;

    .line 794
    .line 795
    invoke-direct/range {v10 .. v15}, Lkq1;-><init>(ILandroid/os/IBinder;Lmo;ZZ)V

    .line 796
    .line 797
    .line 798
    return-object v10

    .line 799
    :pswitch_34
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 800
    .line 801
    .line 802
    move-result v0

    .line 803
    move v2, v8

    .line 804
    move-object v3, v9

    .line 805
    :goto_b
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 806
    .line 807
    .line 808
    move-result v10

    .line 809
    if-ge v10, v0, :cond_1f

    .line 810
    .line 811
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 812
    .line 813
    .line 814
    move-result v10

    .line 815
    int-to-char v11, v10

    .line 816
    if-eq v11, v7, :cond_1e

    .line 817
    .line 818
    if-eq v11, v6, :cond_1d

    .line 819
    .line 820
    if-eq v11, v5, :cond_1c

    .line 821
    .line 822
    if-eq v11, v4, :cond_1b

    .line 823
    .line 824
    invoke-static {v10, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 825
    .line 826
    .line 827
    goto :goto_b

    .line 828
    :cond_1b
    sget-object v3, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 829
    .line 830
    invoke-static {v1, v10, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 831
    .line 832
    .line 833
    move-result-object v3

    .line 834
    check-cast v3, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 835
    .line 836
    goto :goto_b

    .line 837
    :cond_1c
    invoke-static {v10, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 838
    .line 839
    .line 840
    move-result v2

    .line 841
    goto :goto_b

    .line 842
    :cond_1d
    sget-object v9, Landroid/accounts/Account;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 843
    .line 844
    invoke-static {v1, v10, v9}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 845
    .line 846
    .line 847
    move-result-object v9

    .line 848
    check-cast v9, Landroid/accounts/Account;

    .line 849
    .line 850
    goto :goto_b

    .line 851
    :cond_1e
    invoke-static {v10, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 852
    .line 853
    .line 854
    move-result v8

    .line 855
    goto :goto_b

    .line 856
    :cond_1f
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 857
    .line 858
    .line 859
    new-instance v0, Liq1;

    .line 860
    .line 861
    invoke-direct {v0, v8, v9, v2, v3}, Liq1;-><init>(ILandroid/accounts/Account;ILcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V

    .line 862
    .line 863
    .line 864
    return-object v0

    .line 865
    :pswitch_35
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 866
    .line 867
    .line 868
    move-result v0

    .line 869
    const/4 v4, -0x1

    .line 870
    move-wide v14, v2

    .line 871
    move-wide/from16 v16, v14

    .line 872
    .line 873
    move/from16 v21, v4

    .line 874
    .line 875
    move v11, v8

    .line 876
    move v12, v11

    .line 877
    move v13, v12

    .line 878
    move/from16 v20, v13

    .line 879
    .line 880
    move-object/from16 v18, v9

    .line 881
    .line 882
    move-object/from16 v19, v18

    .line 883
    .line 884
    :goto_c
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 885
    .line 886
    .line 887
    move-result v2

    .line 888
    if-ge v2, v0, :cond_20

    .line 889
    .line 890
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 891
    .line 892
    .line 893
    move-result v2

    .line 894
    int-to-char v3, v2

    .line 895
    packed-switch v3, :pswitch_data_6

    .line 896
    .line 897
    .line 898
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 899
    .line 900
    .line 901
    goto :goto_c

    .line 902
    :pswitch_36
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 903
    .line 904
    .line 905
    move-result v2

    .line 906
    move/from16 v21, v2

    .line 907
    .line 908
    goto :goto_c

    .line 909
    :pswitch_37
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 910
    .line 911
    .line 912
    move-result v2

    .line 913
    move/from16 v20, v2

    .line 914
    .line 915
    goto :goto_c

    .line 916
    :pswitch_38
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 917
    .line 918
    .line 919
    move-result-object v2

    .line 920
    move-object/from16 v19, v2

    .line 921
    .line 922
    goto :goto_c

    .line 923
    :pswitch_39
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 924
    .line 925
    .line 926
    move-result-object v2

    .line 927
    move-object/from16 v18, v2

    .line 928
    .line 929
    goto :goto_c

    .line 930
    :pswitch_3a
    invoke-static {v2, v1}, Lwg2;->m(ILandroid/os/Parcel;)J

    .line 931
    .line 932
    .line 933
    move-result-wide v2

    .line 934
    move-wide/from16 v16, v2

    .line 935
    .line 936
    goto :goto_c

    .line 937
    :pswitch_3b
    invoke-static {v2, v1}, Lwg2;->m(ILandroid/os/Parcel;)J

    .line 938
    .line 939
    .line 940
    move-result-wide v2

    .line 941
    move-wide v14, v2

    .line 942
    goto :goto_c

    .line 943
    :pswitch_3c
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 944
    .line 945
    .line 946
    move-result v2

    .line 947
    move v13, v2

    .line 948
    goto :goto_c

    .line 949
    :pswitch_3d
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 950
    .line 951
    .line 952
    move-result v2

    .line 953
    move v12, v2

    .line 954
    goto :goto_c

    .line 955
    :pswitch_3e
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 956
    .line 957
    .line 958
    move-result v2

    .line 959
    move v11, v2

    .line 960
    goto :goto_c

    .line 961
    :cond_20
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 962
    .line 963
    .line 964
    new-instance v10, Lpq0;

    .line 965
    .line 966
    invoke-direct/range {v10 .. v21}, Lpq0;-><init>(IIIJJLjava/lang/String;Ljava/lang/String;II)V

    .line 967
    .line 968
    .line 969
    return-object v10

    .line 970
    :pswitch_3f
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 971
    .line 972
    .line 973
    move-result v0

    .line 974
    move-object v2, v9

    .line 975
    :goto_d
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 976
    .line 977
    .line 978
    move-result v3

    .line 979
    if-ge v3, v0, :cond_24

    .line 980
    .line 981
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 982
    .line 983
    .line 984
    move-result v3

    .line 985
    int-to-char v4, v3

    .line 986
    if-eq v4, v7, :cond_23

    .line 987
    .line 988
    if-eq v4, v6, :cond_22

    .line 989
    .line 990
    if-eq v4, v5, :cond_21

    .line 991
    .line 992
    invoke-static {v3, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 993
    .line 994
    .line 995
    goto :goto_d

    .line 996
    :cond_21
    sget-object v2, Lkq1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 997
    .line 998
    invoke-static {v1, v3, v2}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 999
    .line 1000
    .line 1001
    move-result-object v2

    .line 1002
    check-cast v2, Lkq1;

    .line 1003
    .line 1004
    goto :goto_d

    .line 1005
    :cond_22
    sget-object v4, Lmo;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1006
    .line 1007
    invoke-static {v1, v3, v4}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1008
    .line 1009
    .line 1010
    move-result-object v3

    .line 1011
    move-object v9, v3

    .line 1012
    check-cast v9, Lmo;

    .line 1013
    .line 1014
    goto :goto_d

    .line 1015
    :cond_23
    invoke-static {v3, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1016
    .line 1017
    .line 1018
    move-result v8

    .line 1019
    goto :goto_d

    .line 1020
    :cond_24
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1021
    .line 1022
    .line 1023
    new-instance v0, Leq1;

    .line 1024
    .line 1025
    invoke-direct {v0, v8, v9, v2}, Leq1;-><init>(ILmo;Lkq1;)V

    .line 1026
    .line 1027
    .line 1028
    return-object v0

    .line 1029
    :pswitch_40
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1030
    .line 1031
    .line 1032
    move-result v0

    .line 1033
    :goto_e
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1034
    .line 1035
    .line 1036
    move-result v2

    .line 1037
    if-ge v2, v0, :cond_27

    .line 1038
    .line 1039
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1040
    .line 1041
    .line 1042
    move-result v2

    .line 1043
    int-to-char v3, v2

    .line 1044
    if-eq v3, v7, :cond_26

    .line 1045
    .line 1046
    if-eq v3, v6, :cond_25

    .line 1047
    .line 1048
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1049
    .line 1050
    .line 1051
    goto :goto_e

    .line 1052
    :cond_25
    sget-object v3, Liq1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1053
    .line 1054
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1055
    .line 1056
    .line 1057
    move-result-object v2

    .line 1058
    move-object v9, v2

    .line 1059
    check-cast v9, Liq1;

    .line 1060
    .line 1061
    goto :goto_e

    .line 1062
    :cond_26
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1063
    .line 1064
    .line 1065
    move-result v8

    .line 1066
    goto :goto_e

    .line 1067
    :cond_27
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1068
    .line 1069
    .line 1070
    new-instance v0, Lcq1;

    .line 1071
    .line 1072
    invoke-direct {v0, v8, v9}, Lcq1;-><init>(ILiq1;)V

    .line 1073
    .line 1074
    .line 1075
    return-object v0

    .line 1076
    :pswitch_41
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1077
    .line 1078
    .line 1079
    move-result v0

    .line 1080
    move-object v2, v9

    .line 1081
    :goto_f
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1082
    .line 1083
    .line 1084
    move-result v3

    .line 1085
    if-ge v3, v0, :cond_2a

    .line 1086
    .line 1087
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1088
    .line 1089
    .line 1090
    move-result v3

    .line 1091
    int-to-char v4, v3

    .line 1092
    if-eq v4, v7, :cond_29

    .line 1093
    .line 1094
    if-eq v4, v6, :cond_28

    .line 1095
    .line 1096
    invoke-static {v3, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1097
    .line 1098
    .line 1099
    goto :goto_f

    .line 1100
    :cond_28
    invoke-static {v3, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1101
    .line 1102
    .line 1103
    move-result-object v2

    .line 1104
    goto :goto_f

    .line 1105
    :cond_29
    invoke-static {v3, v1}, Lwg2;->f(ILandroid/os/Parcel;)Ljava/util/ArrayList;

    .line 1106
    .line 1107
    .line 1108
    move-result-object v9

    .line 1109
    goto :goto_f

    .line 1110
    :cond_2a
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1111
    .line 1112
    .line 1113
    new-instance v0, Lyp1;

    .line 1114
    .line 1115
    invoke-direct {v0, v9, v2}, Lyp1;-><init>(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 1116
    .line 1117
    .line 1118
    return-object v0

    .line 1119
    :pswitch_42
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1120
    .line 1121
    .line 1122
    move-result v0

    .line 1123
    move v11, v8

    .line 1124
    move v14, v11

    .line 1125
    move v15, v14

    .line 1126
    move/from16 v16, v15

    .line 1127
    .line 1128
    move-object v12, v9

    .line 1129
    move-object v13, v12

    .line 1130
    move-object/from16 v17, v13

    .line 1131
    .line 1132
    move-object/from16 v18, v17

    .line 1133
    .line 1134
    move-object/from16 v20, v18

    .line 1135
    .line 1136
    :goto_10
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1137
    .line 1138
    .line 1139
    move-result v2

    .line 1140
    if-ge v2, v0, :cond_2b

    .line 1141
    .line 1142
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1143
    .line 1144
    .line 1145
    move-result v2

    .line 1146
    int-to-char v3, v2

    .line 1147
    packed-switch v3, :pswitch_data_7

    .line 1148
    .line 1149
    .line 1150
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1151
    .line 1152
    .line 1153
    goto :goto_10

    .line 1154
    :pswitch_43
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1155
    .line 1156
    .line 1157
    move-result-object v20

    .line 1158
    goto :goto_10

    .line 1159
    :pswitch_44
    sget-object v3, Lsc0;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1160
    .line 1161
    invoke-static {v1, v2, v3}, Lwg2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 1162
    .line 1163
    .line 1164
    move-result-object v9

    .line 1165
    goto :goto_10

    .line 1166
    :pswitch_45
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1167
    .line 1168
    .line 1169
    move-result-object v18

    .line 1170
    goto :goto_10

    .line 1171
    :pswitch_46
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1172
    .line 1173
    .line 1174
    move-result-object v17

    .line 1175
    goto :goto_10

    .line 1176
    :pswitch_47
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 1177
    .line 1178
    .line 1179
    move-result v16

    .line 1180
    goto :goto_10

    .line 1181
    :pswitch_48
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 1182
    .line 1183
    .line 1184
    move-result v15

    .line 1185
    goto :goto_10

    .line 1186
    :pswitch_49
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 1187
    .line 1188
    .line 1189
    move-result v14

    .line 1190
    goto :goto_10

    .line 1191
    :pswitch_4a
    sget-object v3, Landroid/accounts/Account;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1192
    .line 1193
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1194
    .line 1195
    .line 1196
    move-result-object v2

    .line 1197
    move-object v13, v2

    .line 1198
    check-cast v13, Landroid/accounts/Account;

    .line 1199
    .line 1200
    goto :goto_10

    .line 1201
    :pswitch_4b
    sget-object v3, Lcom/google/android/gms/common/api/Scope;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1202
    .line 1203
    invoke-static {v1, v2, v3}, Lwg2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 1204
    .line 1205
    .line 1206
    move-result-object v12

    .line 1207
    goto :goto_10

    .line 1208
    :pswitch_4c
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1209
    .line 1210
    .line 1211
    move-result v11

    .line 1212
    goto :goto_10

    .line 1213
    :cond_2b
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1214
    .line 1215
    .line 1216
    new-instance v10, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    .line 1217
    .line 1218
    invoke-static {v9}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;->c(Ljava/util/ArrayList;)Ljava/util/HashMap;

    .line 1219
    .line 1220
    .line 1221
    move-result-object v19

    .line 1222
    invoke-direct/range {v10 .. v20}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;-><init>(ILjava/util/ArrayList;Landroid/accounts/Account;ZZZLjava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Ljava/lang/String;)V

    .line 1223
    .line 1224
    .line 1225
    return-object v10

    .line 1226
    :pswitch_4d
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1227
    .line 1228
    .line 1229
    move-result v0

    .line 1230
    move v2, v8

    .line 1231
    :goto_11
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1232
    .line 1233
    .line 1234
    move-result v3

    .line 1235
    if-ge v3, v0, :cond_2e

    .line 1236
    .line 1237
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1238
    .line 1239
    .line 1240
    move-result v3

    .line 1241
    int-to-char v4, v3

    .line 1242
    if-eq v4, v7, :cond_2d

    .line 1243
    .line 1244
    if-eq v4, v6, :cond_2c

    .line 1245
    .line 1246
    invoke-static {v3, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1247
    .line 1248
    .line 1249
    goto :goto_11

    .line 1250
    :cond_2c
    invoke-static {v3, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 1251
    .line 1252
    .line 1253
    move-result v2

    .line 1254
    goto :goto_11

    .line 1255
    :cond_2d
    invoke-static {v3, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1256
    .line 1257
    .line 1258
    move-result v8

    .line 1259
    goto :goto_11

    .line 1260
    :cond_2e
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1261
    .line 1262
    .line 1263
    new-instance v0, Lrr0;

    .line 1264
    .line 1265
    invoke-direct {v0, v8, v2}, Lrr0;-><init>(IZ)V

    .line 1266
    .line 1267
    .line 1268
    return-object v0

    .line 1269
    :pswitch_4e
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1270
    .line 1271
    .line 1272
    move-result v0

    .line 1273
    move-object v2, v9

    .line 1274
    move-object v3, v2

    .line 1275
    :goto_12
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1276
    .line 1277
    .line 1278
    move-result v10

    .line 1279
    if-ge v10, v0, :cond_33

    .line 1280
    .line 1281
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1282
    .line 1283
    .line 1284
    move-result v10

    .line 1285
    int-to-char v11, v10

    .line 1286
    if-eq v11, v7, :cond_32

    .line 1287
    .line 1288
    if-eq v11, v6, :cond_31

    .line 1289
    .line 1290
    if-eq v11, v5, :cond_30

    .line 1291
    .line 1292
    if-eq v11, v4, :cond_2f

    .line 1293
    .line 1294
    invoke-static {v10, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1295
    .line 1296
    .line 1297
    goto :goto_12

    .line 1298
    :cond_2f
    invoke-static {v10, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1299
    .line 1300
    .line 1301
    move-result-object v3

    .line 1302
    goto :goto_12

    .line 1303
    :cond_30
    invoke-static {v10, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1304
    .line 1305
    .line 1306
    move-result-object v2

    .line 1307
    goto :goto_12

    .line 1308
    :cond_31
    invoke-static {v10, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 1309
    .line 1310
    .line 1311
    move-result v8

    .line 1312
    goto :goto_12

    .line 1313
    :cond_32
    sget-object v9, Ly10;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1314
    .line 1315
    invoke-static {v1, v10, v9}, Lwg2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 1316
    .line 1317
    .line 1318
    move-result-object v9

    .line 1319
    goto :goto_12

    .line 1320
    :cond_33
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1321
    .line 1322
    .line 1323
    new-instance v0, Lw3;

    .line 1324
    .line 1325
    invoke-direct {v0, v9, v8, v2, v3}, Lw3;-><init>(Ljava/util/ArrayList;ZLjava/lang/String;Ljava/lang/String;)V

    .line 1326
    .line 1327
    .line 1328
    return-object v0

    .line 1329
    :pswitch_4f
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1330
    .line 1331
    .line 1332
    move-result v0

    .line 1333
    move-wide/from16 v18, v2

    .line 1334
    .line 1335
    move v11, v8

    .line 1336
    move-object v12, v9

    .line 1337
    move-object v13, v12

    .line 1338
    move-object v14, v13

    .line 1339
    move-object v15, v14

    .line 1340
    move-object/from16 v16, v15

    .line 1341
    .line 1342
    move-object/from16 v17, v16

    .line 1343
    .line 1344
    move-object/from16 v20, v17

    .line 1345
    .line 1346
    move-object/from16 v21, v20

    .line 1347
    .line 1348
    move-object/from16 v22, v21

    .line 1349
    .line 1350
    move-object/from16 v23, v22

    .line 1351
    .line 1352
    :goto_13
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1353
    .line 1354
    .line 1355
    move-result v2

    .line 1356
    if-ge v2, v0, :cond_34

    .line 1357
    .line 1358
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1359
    .line 1360
    .line 1361
    move-result v2

    .line 1362
    int-to-char v3, v2

    .line 1363
    packed-switch v3, :pswitch_data_8

    .line 1364
    .line 1365
    .line 1366
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1367
    .line 1368
    .line 1369
    goto :goto_13

    .line 1370
    :pswitch_50
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1371
    .line 1372
    .line 1373
    move-result-object v2

    .line 1374
    move-object/from16 v23, v2

    .line 1375
    .line 1376
    goto :goto_13

    .line 1377
    :pswitch_51
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1378
    .line 1379
    .line 1380
    move-result-object v2

    .line 1381
    move-object/from16 v22, v2

    .line 1382
    .line 1383
    goto :goto_13

    .line 1384
    :pswitch_52
    sget-object v3, Lcom/google/android/gms/common/api/Scope;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1385
    .line 1386
    invoke-static {v1, v2, v3}, Lwg2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 1387
    .line 1388
    .line 1389
    move-result-object v2

    .line 1390
    move-object/from16 v21, v2

    .line 1391
    .line 1392
    goto :goto_13

    .line 1393
    :pswitch_53
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1394
    .line 1395
    .line 1396
    move-result-object v2

    .line 1397
    move-object/from16 v20, v2

    .line 1398
    .line 1399
    goto :goto_13

    .line 1400
    :pswitch_54
    invoke-static {v2, v1}, Lwg2;->m(ILandroid/os/Parcel;)J

    .line 1401
    .line 1402
    .line 1403
    move-result-wide v2

    .line 1404
    move-wide/from16 v18, v2

    .line 1405
    .line 1406
    goto :goto_13

    .line 1407
    :pswitch_55
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1408
    .line 1409
    .line 1410
    move-result-object v2

    .line 1411
    move-object/from16 v17, v2

    .line 1412
    .line 1413
    goto :goto_13

    .line 1414
    :pswitch_56
    sget-object v3, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1415
    .line 1416
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1417
    .line 1418
    .line 1419
    move-result-object v2

    .line 1420
    check-cast v2, Landroid/net/Uri;

    .line 1421
    .line 1422
    move-object/from16 v16, v2

    .line 1423
    .line 1424
    goto :goto_13

    .line 1425
    :pswitch_57
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1426
    .line 1427
    .line 1428
    move-result-object v2

    .line 1429
    move-object v15, v2

    .line 1430
    goto :goto_13

    .line 1431
    :pswitch_58
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1432
    .line 1433
    .line 1434
    move-result-object v2

    .line 1435
    move-object v14, v2

    .line 1436
    goto :goto_13

    .line 1437
    :pswitch_59
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1438
    .line 1439
    .line 1440
    move-result-object v2

    .line 1441
    move-object v13, v2

    .line 1442
    goto :goto_13

    .line 1443
    :pswitch_5a
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1444
    .line 1445
    .line 1446
    move-result-object v2

    .line 1447
    move-object v12, v2

    .line 1448
    goto :goto_13

    .line 1449
    :pswitch_5b
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1450
    .line 1451
    .line 1452
    move-result v2

    .line 1453
    move v11, v2

    .line 1454
    goto :goto_13

    .line 1455
    :cond_34
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1456
    .line 1457
    .line 1458
    new-instance v10, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 1459
    .line 1460
    invoke-direct/range {v10 .. v23}, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;JLjava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;)V

    .line 1461
    .line 1462
    .line 1463
    return-object v10

    .line 1464
    :pswitch_5c
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1465
    .line 1466
    .line 1467
    move-result v0

    .line 1468
    move v2, v8

    .line 1469
    :goto_14
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1470
    .line 1471
    .line 1472
    move-result v3

    .line 1473
    if-ge v3, v0, :cond_38

    .line 1474
    .line 1475
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1476
    .line 1477
    .line 1478
    move-result v3

    .line 1479
    int-to-char v4, v3

    .line 1480
    if-eq v4, v7, :cond_37

    .line 1481
    .line 1482
    if-eq v4, v6, :cond_36

    .line 1483
    .line 1484
    if-eq v4, v5, :cond_35

    .line 1485
    .line 1486
    invoke-static {v3, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1487
    .line 1488
    .line 1489
    goto :goto_14

    .line 1490
    :cond_35
    sget-object v4, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1491
    .line 1492
    invoke-static {v1, v3, v4}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1493
    .line 1494
    .line 1495
    move-result-object v3

    .line 1496
    move-object v9, v3

    .line 1497
    check-cast v9, Landroid/content/Intent;

    .line 1498
    .line 1499
    goto :goto_14

    .line 1500
    :cond_36
    invoke-static {v3, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1501
    .line 1502
    .line 1503
    move-result v2

    .line 1504
    goto :goto_14

    .line 1505
    :cond_37
    invoke-static {v3, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1506
    .line 1507
    .line 1508
    move-result v8

    .line 1509
    goto :goto_14

    .line 1510
    :cond_38
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1511
    .line 1512
    .line 1513
    new-instance v0, Lvo1;

    .line 1514
    .line 1515
    invoke-direct {v0, v8, v2, v9}, Lvo1;-><init>(IILandroid/content/Intent;)V

    .line 1516
    .line 1517
    .line 1518
    return-object v0

    .line 1519
    :pswitch_5d
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1520
    .line 1521
    .line 1522
    move-result v0

    .line 1523
    :goto_15
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1524
    .line 1525
    .line 1526
    move-result v2

    .line 1527
    if-ge v2, v0, :cond_3a

    .line 1528
    .line 1529
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1530
    .line 1531
    .line 1532
    move-result v2

    .line 1533
    int-to-char v3, v2

    .line 1534
    if-eq v3, v7, :cond_39

    .line 1535
    .line 1536
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1537
    .line 1538
    .line 1539
    goto :goto_15

    .line 1540
    :cond_39
    sget-object v3, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1541
    .line 1542
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1543
    .line 1544
    .line 1545
    move-result-object v2

    .line 1546
    move-object v9, v2

    .line 1547
    check-cast v9, Landroid/app/PendingIntent;

    .line 1548
    .line 1549
    goto :goto_15

    .line 1550
    :cond_3a
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1551
    .line 1552
    .line 1553
    new-instance v0, Lqr0;

    .line 1554
    .line 1555
    invoke-direct {v0, v9}, Lqr0;-><init>(Landroid/app/PendingIntent;)V

    .line 1556
    .line 1557
    .line 1558
    return-object v0

    .line 1559
    :pswitch_5e
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1560
    .line 1561
    .line 1562
    move-result v0

    .line 1563
    :goto_16
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1564
    .line 1565
    .line 1566
    move-result v2

    .line 1567
    if-ge v2, v0, :cond_3d

    .line 1568
    .line 1569
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1570
    .line 1571
    .line 1572
    move-result v2

    .line 1573
    int-to-char v3, v2

    .line 1574
    if-eq v3, v7, :cond_3c

    .line 1575
    .line 1576
    if-eq v3, v6, :cond_3b

    .line 1577
    .line 1578
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1579
    .line 1580
    .line 1581
    goto :goto_16

    .line 1582
    :cond_3b
    sget-object v3, Lpq0;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1583
    .line 1584
    invoke-static {v1, v2, v3}, Lwg2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 1585
    .line 1586
    .line 1587
    move-result-object v9

    .line 1588
    goto :goto_16

    .line 1589
    :cond_3c
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1590
    .line 1591
    .line 1592
    move-result v8

    .line 1593
    goto :goto_16

    .line 1594
    :cond_3d
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1595
    .line 1596
    .line 1597
    new-instance v0, Lqf1;

    .line 1598
    .line 1599
    invoke-direct {v0, v8, v9}, Lqf1;-><init>(ILjava/util/List;)V

    .line 1600
    .line 1601
    .line 1602
    return-object v0

    .line 1603
    :pswitch_5f
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1604
    .line 1605
    .line 1606
    move-result v0

    .line 1607
    move v2, v8

    .line 1608
    :goto_17
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1609
    .line 1610
    .line 1611
    move-result v3

    .line 1612
    if-ge v3, v0, :cond_40

    .line 1613
    .line 1614
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1615
    .line 1616
    .line 1617
    move-result v3

    .line 1618
    int-to-char v4, v3

    .line 1619
    if-eq v4, v7, :cond_3f

    .line 1620
    .line 1621
    if-eq v4, v6, :cond_3e

    .line 1622
    .line 1623
    invoke-static {v3, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1624
    .line 1625
    .line 1626
    goto :goto_17

    .line 1627
    :cond_3e
    invoke-static {v3, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1628
    .line 1629
    .line 1630
    move-result v2

    .line 1631
    goto :goto_17

    .line 1632
    :cond_3f
    invoke-static {v3, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 1633
    .line 1634
    .line 1635
    move-result v8

    .line 1636
    goto :goto_17

    .line 1637
    :cond_40
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1638
    .line 1639
    .line 1640
    new-instance v0, Lpr0;

    .line 1641
    .line 1642
    invoke-direct {v0, v2, v8}, Lpr0;-><init>(IZ)V

    .line 1643
    .line 1644
    .line 1645
    return-object v0

    .line 1646
    :pswitch_60
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1647
    .line 1648
    .line 1649
    move-result v0

    .line 1650
    move v2, v8

    .line 1651
    :goto_18
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1652
    .line 1653
    .line 1654
    move-result v3

    .line 1655
    if-ge v3, v0, :cond_44

    .line 1656
    .line 1657
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1658
    .line 1659
    .line 1660
    move-result v3

    .line 1661
    int-to-char v4, v3

    .line 1662
    if-eq v4, v7, :cond_43

    .line 1663
    .line 1664
    if-eq v4, v6, :cond_42

    .line 1665
    .line 1666
    if-eq v4, v5, :cond_41

    .line 1667
    .line 1668
    invoke-static {v3, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1669
    .line 1670
    .line 1671
    goto :goto_18

    .line 1672
    :cond_41
    invoke-static {v3, v1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 1673
    .line 1674
    .line 1675
    move-result-object v9

    .line 1676
    goto :goto_18

    .line 1677
    :cond_42
    invoke-static {v3, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1678
    .line 1679
    .line 1680
    move-result v2

    .line 1681
    goto :goto_18

    .line 1682
    :cond_43
    invoke-static {v3, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1683
    .line 1684
    .line 1685
    move-result v8

    .line 1686
    goto :goto_18

    .line 1687
    :cond_44
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1688
    .line 1689
    .line 1690
    new-instance v0, Lsc0;

    .line 1691
    .line 1692
    invoke-direct {v0, v8, v2, v9}, Lsc0;-><init>(IILandroid/os/Bundle;)V

    .line 1693
    .line 1694
    .line 1695
    return-object v0

    .line 1696
    :pswitch_61
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1697
    .line 1698
    .line 1699
    move-result v0

    .line 1700
    :goto_19
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1701
    .line 1702
    .line 1703
    move-result v2

    .line 1704
    if-ge v2, v0, :cond_45

    .line 1705
    .line 1706
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1707
    .line 1708
    .line 1709
    move-result v2

    .line 1710
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1711
    .line 1712
    .line 1713
    goto :goto_19

    .line 1714
    :cond_45
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1715
    .line 1716
    .line 1717
    new-instance v0, Ly91;

    .line 1718
    .line 1719
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1720
    .line 1721
    .line 1722
    return-object v0

    .line 1723
    :pswitch_62
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1724
    .line 1725
    .line 1726
    move-result v0

    .line 1727
    move-object v2, v9

    .line 1728
    move-object v3, v2

    .line 1729
    :goto_1a
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1730
    .line 1731
    .line 1732
    move-result v4

    .line 1733
    if-ge v4, v0, :cond_49

    .line 1734
    .line 1735
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1736
    .line 1737
    .line 1738
    move-result v4

    .line 1739
    int-to-char v8, v4

    .line 1740
    if-eq v8, v7, :cond_48

    .line 1741
    .line 1742
    if-eq v8, v6, :cond_47

    .line 1743
    .line 1744
    if-eq v8, v5, :cond_46

    .line 1745
    .line 1746
    invoke-static {v4, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1747
    .line 1748
    .line 1749
    goto :goto_1a

    .line 1750
    :cond_46
    invoke-static {v4, v1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 1751
    .line 1752
    .line 1753
    move-result-object v3

    .line 1754
    goto :goto_1a

    .line 1755
    :cond_47
    invoke-static {v4, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1756
    .line 1757
    .line 1758
    move-result-object v2

    .line 1759
    goto :goto_1a

    .line 1760
    :cond_48
    invoke-static {v4, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1761
    .line 1762
    .line 1763
    move-result-object v9

    .line 1764
    goto :goto_1a

    .line 1765
    :cond_49
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1766
    .line 1767
    .line 1768
    new-instance v0, Lw91;

    .line 1769
    .line 1770
    invoke-direct {v0, v9, v2, v3}, Lw91;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 1771
    .line 1772
    .line 1773
    return-object v0

    .line 1774
    :pswitch_63
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1775
    .line 1776
    .line 1777
    move-result v0

    .line 1778
    :goto_1b
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1779
    .line 1780
    .line 1781
    move-result v2

    .line 1782
    if-ge v2, v0, :cond_4a

    .line 1783
    .line 1784
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1785
    .line 1786
    .line 1787
    move-result v2

    .line 1788
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1789
    .line 1790
    .line 1791
    goto :goto_1b

    .line 1792
    :cond_4a
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1793
    .line 1794
    .line 1795
    new-instance v0, Ls01;

    .line 1796
    .line 1797
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1798
    .line 1799
    .line 1800
    return-object v0

    .line 1801
    :pswitch_64
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1802
    .line 1803
    .line 1804
    move-result v0

    .line 1805
    :goto_1c
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1806
    .line 1807
    .line 1808
    move-result v2

    .line 1809
    if-ge v2, v0, :cond_4b

    .line 1810
    .line 1811
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1812
    .line 1813
    .line 1814
    move-result v2

    .line 1815
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1816
    .line 1817
    .line 1818
    goto :goto_1c

    .line 1819
    :cond_4b
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1820
    .line 1821
    .line 1822
    new-instance v0, Lr01;

    .line 1823
    .line 1824
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1825
    .line 1826
    .line 1827
    return-object v0

    .line 1828
    :pswitch_65
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1829
    .line 1830
    .line 1831
    move-result v0

    .line 1832
    :goto_1d
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1833
    .line 1834
    .line 1835
    move-result v2

    .line 1836
    if-ge v2, v0, :cond_4c

    .line 1837
    .line 1838
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1839
    .line 1840
    .line 1841
    move-result v2

    .line 1842
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1843
    .line 1844
    .line 1845
    goto :goto_1d

    .line 1846
    :cond_4c
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1847
    .line 1848
    .line 1849
    new-instance v0, Lp01;

    .line 1850
    .line 1851
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1852
    .line 1853
    .line 1854
    return-object v0

    .line 1855
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_65
        :pswitch_64
        :pswitch_63
        :pswitch_62
        :pswitch_61
        :pswitch_60
        :pswitch_5f
        :pswitch_5e
        :pswitch_5d
        :pswitch_5c
        :pswitch_4f
        :pswitch_4e
        :pswitch_4d
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_27
        :pswitch_1f
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_a
        :pswitch_0
    .end packed-switch

    .line 1856
    .line 1857
    .line 1858
    .line 1859
    .line 1860
    .line 1861
    .line 1862
    .line 1863
    .line 1864
    .line 1865
    .line 1866
    .line 1867
    .line 1868
    .line 1869
    .line 1870
    .line 1871
    .line 1872
    .line 1873
    .line 1874
    .line 1875
    .line 1876
    .line 1877
    .line 1878
    .line 1879
    .line 1880
    .line 1881
    .line 1882
    .line 1883
    .line 1884
    .line 1885
    .line 1886
    .line 1887
    .line 1888
    .line 1889
    .line 1890
    .line 1891
    .line 1892
    .line 1893
    .line 1894
    .line 1895
    .line 1896
    .line 1897
    .line 1898
    .line 1899
    .line 1900
    .line 1901
    .line 1902
    .line 1903
    .line 1904
    .line 1905
    .line 1906
    .line 1907
    .line 1908
    .line 1909
    .line 1910
    .line 1911
    .line 1912
    .line 1913
    .line 1914
    .line 1915
    .line 1916
    .line 1917
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch

    .line 1918
    .line 1919
    .line 1920
    .line 1921
    .line 1922
    .line 1923
    .line 1924
    .line 1925
    .line 1926
    .line 1927
    .line 1928
    .line 1929
    .line 1930
    .line 1931
    .line 1932
    .line 1933
    .line 1934
    .line 1935
    .line 1936
    .line 1937
    .line 1938
    .line 1939
    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
    .end packed-switch

    .line 1940
    .line 1941
    .line 1942
    .line 1943
    .line 1944
    .line 1945
    .line 1946
    .line 1947
    .line 1948
    .line 1949
    .line 1950
    .line 1951
    .line 1952
    .line 1953
    .line 1954
    .line 1955
    .line 1956
    .line 1957
    :pswitch_data_3
    .packed-switch 0x1
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
    .end packed-switch

    .line 1958
    .line 1959
    .line 1960
    .line 1961
    .line 1962
    .line 1963
    .line 1964
    .line 1965
    .line 1966
    .line 1967
    .line 1968
    .line 1969
    .line 1970
    .line 1971
    .line 1972
    .line 1973
    .line 1974
    .line 1975
    .line 1976
    .line 1977
    :pswitch_data_4
    .packed-switch 0x1
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
    .end packed-switch

    .line 1978
    .line 1979
    .line 1980
    .line 1981
    .line 1982
    .line 1983
    .line 1984
    .line 1985
    .line 1986
    .line 1987
    .line 1988
    .line 1989
    .line 1990
    .line 1991
    .line 1992
    .line 1993
    .line 1994
    .line 1995
    :pswitch_data_5
    .packed-switch 0x1
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
    .end packed-switch

    .line 1996
    .line 1997
    .line 1998
    .line 1999
    .line 2000
    .line 2001
    .line 2002
    .line 2003
    .line 2004
    .line 2005
    .line 2006
    .line 2007
    .line 2008
    .line 2009
    .line 2010
    .line 2011
    .line 2012
    .line 2013
    .line 2014
    .line 2015
    .line 2016
    .line 2017
    .line 2018
    .line 2019
    .line 2020
    .line 2021
    :pswitch_data_6
    .packed-switch 0x1
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
    .end packed-switch

    .line 2022
    .line 2023
    .line 2024
    :pswitch_data_7
    .packed-switch 0x1
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
    .end packed-switch

    :pswitch_data_8
    .packed-switch 0x1
        :pswitch_5b
        :pswitch_5a
        :pswitch_59
        :pswitch_58
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
    .end packed-switch
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 1
    iget p0, p0, Lq01;->a:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-array p0, p1, [Ln9;

    .line 7
    .line 8
    return-object p0

    .line 9
    :pswitch_0
    new-array p0, p1, [Lm9;

    .line 10
    .line 11
    return-object p0

    .line 12
    :pswitch_1
    new-array p0, p1, [Lbc0;

    .line 13
    .line 14
    return-object p0

    .line 15
    :pswitch_2
    new-array p0, p1, [Lcom/google/android/gms/auth/api/identity/ClearTokenRequest;

    .line 16
    .line 17
    return-object p0

    .line 18
    :pswitch_3
    new-array p0, p1, [Ljr1;

    .line 19
    .line 20
    return-object p0

    .line 21
    :pswitch_4
    new-array p0, p1, [Lr9;

    .line 22
    .line 23
    return-object p0

    .line 24
    :pswitch_5
    new-array p0, p1, [Lcom/google/android/gms/auth/api/signin/SignInAccount;

    .line 25
    .line 26
    return-object p0

    .line 27
    :pswitch_6
    new-array p0, p1, [Lq9;

    .line 28
    .line 29
    return-object p0

    .line 30
    :pswitch_7
    new-array p0, p1, [Lj6;

    .line 31
    .line 32
    return-object p0

    .line 33
    :pswitch_8
    new-array p0, p1, [Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;

    .line 34
    .line 35
    return-object p0

    .line 36
    :pswitch_9
    new-array p0, p1, [Lkq1;

    .line 37
    .line 38
    return-object p0

    .line 39
    :pswitch_a
    new-array p0, p1, [Liq1;

    .line 40
    .line 41
    return-object p0

    .line 42
    :pswitch_b
    new-array p0, p1, [Lpq0;

    .line 43
    .line 44
    return-object p0

    .line 45
    :pswitch_c
    new-array p0, p1, [Leq1;

    .line 46
    .line 47
    return-object p0

    .line 48
    :pswitch_d
    new-array p0, p1, [Lcq1;

    .line 49
    .line 50
    return-object p0

    .line 51
    :pswitch_e
    new-array p0, p1, [Lyp1;

    .line 52
    .line 53
    return-object p0

    .line 54
    :pswitch_f
    new-array p0, p1, [Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    .line 55
    .line 56
    return-object p0

    .line 57
    :pswitch_10
    new-array p0, p1, [Lrr0;

    .line 58
    .line 59
    return-object p0

    .line 60
    :pswitch_11
    new-array p0, p1, [Lw3;

    .line 61
    .line 62
    return-object p0

    .line 63
    :pswitch_12
    new-array p0, p1, [Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 64
    .line 65
    return-object p0

    .line 66
    :pswitch_13
    new-array p0, p1, [Lvo1;

    .line 67
    .line 68
    return-object p0

    .line 69
    :pswitch_14
    new-array p0, p1, [Lqr0;

    .line 70
    .line 71
    return-object p0

    .line 72
    :pswitch_15
    new-array p0, p1, [Lqf1;

    .line 73
    .line 74
    return-object p0

    .line 75
    :pswitch_16
    new-array p0, p1, [Lpr0;

    .line 76
    .line 77
    return-object p0

    .line 78
    :pswitch_17
    new-array p0, p1, [Lsc0;

    .line 79
    .line 80
    return-object p0

    .line 81
    :pswitch_18
    new-array p0, p1, [Ly91;

    .line 82
    .line 83
    return-object p0

    .line 84
    :pswitch_19
    new-array p0, p1, [Lw91;

    .line 85
    .line 86
    return-object p0

    .line 87
    :pswitch_1a
    new-array p0, p1, [Ls01;

    .line 88
    .line 89
    return-object p0

    .line 90
    :pswitch_1b
    new-array p0, p1, [Lr01;

    .line 91
    .line 92
    return-object p0

    .line 93
    :pswitch_1c
    new-array p0, p1, [Lp01;

    .line 94
    .line 95
    return-object p0

    .line 96
    nop

    .line 97
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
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
