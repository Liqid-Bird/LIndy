.class public final synthetic Lnj;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lpo;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lnj;->a:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public synthetic constructor <init>(Lo4;I)V
    .locals 0

    .line 7
    iput p2, p0, Lnj;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 14

    .line 1
    iget p0, p0, Lnj;->a:I

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    const-string v1, "DeviceQuirks"

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    const/4 v3, 0x1

    .line 8
    const-string v4, "Samsung"

    .line 9
    .line 10
    const-string v5, "Vivo"

    .line 11
    .line 12
    packed-switch p0, :pswitch_data_0

    .line 13
    .line 14
    .line 15
    check-cast p1, Ljava/util/Set;

    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_0
    check-cast p1, Loz0;

    .line 19
    .line 20
    new-instance p0, Lrz0;

    .line 21
    .line 22
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    new-instance v0, Ljava/util/ArrayList;

    .line 26
    .line 27
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 28
    .line 29
    .line 30
    sget v6, Landroidx/camera/camera2/compat/quirk/PixelJpegRSupportedQuirk;->b:I

    .line 31
    .line 32
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 33
    .line 34
    const/16 v7, 0x22

    .line 35
    .line 36
    if-lt v6, v7, :cond_5

    .line 37
    .line 38
    new-instance v8, Landroidx/camera/camera2/compat/quirk/PixelJpegRSupportedQuirk;

    .line 39
    .line 40
    sget-object v8, Landroidx/camera/core/internal/compat/quirk/BackportedFixQuirk;->a:Lcf1;

    .line 41
    .line 42
    invoke-virtual {v8}, Lcf1;->getValue()Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v8

    .line 46
    check-cast v8, Lz8;

    .line 47
    .line 48
    sget-object v9, Llk0;->a:Lkk0;

    .line 49
    .line 50
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 51
    .line 52
    .line 53
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    iget-object v10, v9, Lkk0;->c:Lt1;

    .line 57
    .line 58
    invoke-virtual {v10}, Lt1;->a()Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object v10

    .line 62
    check-cast v10, Ljava/lang/Boolean;

    .line 63
    .line 64
    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    .line 65
    .line 66
    .line 67
    move-result v10

    .line 68
    if-eqz v10, :cond_2

    .line 69
    .line 70
    iget-object v9, v9, Lkk0;->b:Ljava/util/Set;

    .line 71
    .line 72
    sget-object v10, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    .line 73
    .line 74
    invoke-interface {v9, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    move-result v9

    .line 78
    if-eqz v9, :cond_0

    .line 79
    .line 80
    sget-object v8, Lwb1;->Fixed:Lwb1;

    .line 81
    .line 82
    goto :goto_0

    .line 83
    :cond_0
    iget-object v8, v8, Lz8;->a:Ld50;

    .line 84
    .line 85
    iget-object v8, v8, Ld50;->W:Ljava/lang/Object;

    .line 86
    .line 87
    check-cast v8, Lcf1;

    .line 88
    .line 89
    invoke-virtual {v8}, Lcf1;->getValue()Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object v8

    .line 93
    check-cast v8, Ljava/util/Set;

    .line 94
    .line 95
    const/4 v9, 0x5

    .line 96
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 97
    .line 98
    .line 99
    move-result-object v9

    .line 100
    invoke-interface {v8, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    move-result v8

    .line 104
    if-eqz v8, :cond_1

    .line 105
    .line 106
    sget-object v8, Lwb1;->Fixed:Lwb1;

    .line 107
    .line 108
    goto :goto_0

    .line 109
    :cond_1
    sget-object v8, Lwb1;->NotFixed:Lwb1;

    .line 110
    .line 111
    goto :goto_0

    .line 112
    :cond_2
    sget-object v8, Lwb1;->NotApplicable:Lwb1;

    .line 113
    .line 114
    :goto_0
    sget-object v9, Ly8;->a:[I

    .line 115
    .line 116
    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    .line 117
    .line 118
    .line 119
    move-result v8

    .line 120
    aget v8, v9, v8

    .line 121
    .line 122
    if-eq v8, v3, :cond_4

    .line 123
    .line 124
    const/4 v9, 0x2

    .line 125
    if-eq v8, v9, :cond_5

    .line 126
    .line 127
    const/4 v9, 0x3

    .line 128
    if-eq v8, v9, :cond_5

    .line 129
    .line 130
    const/4 v9, 0x4

    .line 131
    if-ne v8, v9, :cond_3

    .line 132
    .line 133
    goto :goto_1

    .line 134
    :cond_3
    invoke-static {}, Lb5;->m()V

    .line 135
    .line 136
    .line 137
    goto/16 :goto_1c

    .line 138
    .line 139
    :cond_4
    :goto_1
    move v8, v3

    .line 140
    goto :goto_2

    .line 141
    :cond_5
    move v8, v2

    .line 142
    :goto_2
    const-class v9, Landroidx/camera/camera2/compat/quirk/PixelJpegRSupportedQuirk;

    .line 143
    .line 144
    invoke-virtual {p1, v9, v8}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 145
    .line 146
    .line 147
    move-result v8

    .line 148
    if-eqz v8, :cond_6

    .line 149
    .line 150
    new-instance v8, Landroidx/camera/camera2/compat/quirk/PixelJpegRSupportedQuirk;

    .line 151
    .line 152
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 153
    .line 154
    .line 155
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 156
    .line 157
    .line 158
    :cond_6
    sget-boolean v8, Landroidx/camera/camera2/compat/quirk/CloseCameraDeviceOnCameraGraphCloseQuirk;->a:Z

    .line 159
    .line 160
    if-nez v8, :cond_8

    .line 161
    .line 162
    sget-boolean v8, Landroidx/camera/camera2/compat/quirk/CloseCameraDeviceOnCameraGraphCloseQuirk;->b:Z

    .line 163
    .line 164
    if-eqz v8, :cond_7

    .line 165
    .line 166
    goto :goto_3

    .line 167
    :cond_7
    const/16 v8, 0x1e

    .line 168
    .line 169
    if-gt v8, v6, :cond_9

    .line 170
    .line 171
    if-ge v6, v7, :cond_9

    .line 172
    .line 173
    const-string v7, "Oppo"

    .line 174
    .line 175
    invoke-static {v7}, Lqa2;->a(Ljava/lang/String;)Z

    .line 176
    .line 177
    .line 178
    move-result v7

    .line 179
    if-nez v7, :cond_8

    .line 180
    .line 181
    const-string v7, "OnePlus"

    .line 182
    .line 183
    invoke-static {v7}, Lqa2;->a(Ljava/lang/String;)Z

    .line 184
    .line 185
    .line 186
    move-result v7

    .line 187
    if-nez v7, :cond_8

    .line 188
    .line 189
    const-string v7, "Realme"

    .line 190
    .line 191
    invoke-static {v7}, Lqa2;->a(Ljava/lang/String;)Z

    .line 192
    .line 193
    .line 194
    move-result v7

    .line 195
    if-eqz v7, :cond_9

    .line 196
    .line 197
    :cond_8
    :goto_3
    move v7, v3

    .line 198
    goto :goto_4

    .line 199
    :cond_9
    sget-object v7, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 200
    .line 201
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 202
    .line 203
    .line 204
    invoke-virtual {v7, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 205
    .line 206
    .line 207
    move-result v7

    .line 208
    if-nez v7, :cond_8

    .line 209
    .line 210
    sget-object v7, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 211
    .line 212
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 213
    .line 214
    .line 215
    invoke-virtual {v7, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 216
    .line 217
    .line 218
    move-result v7

    .line 219
    if-eqz v7, :cond_a

    .line 220
    .line 221
    goto :goto_3

    .line 222
    :cond_a
    sget-boolean v7, Landroidx/camera/camera2/compat/quirk/CloseCameraDeviceOnCameraGraphCloseQuirk;->c:Z

    .line 223
    .line 224
    if-eqz v7, :cond_b

    .line 225
    .line 226
    goto :goto_3

    .line 227
    :cond_b
    sget-boolean v7, Landroidx/camera/camera2/compat/quirk/CloseCameraDeviceOnCameraGraphCloseQuirk;->e:Z

    .line 228
    .line 229
    if-eqz v7, :cond_c

    .line 230
    .line 231
    goto :goto_3

    .line 232
    :cond_c
    sget-boolean v7, Landroidx/camera/camera2/compat/quirk/CloseCameraDeviceOnCameraGraphCloseQuirk;->d:Z

    .line 233
    .line 234
    if-eqz v7, :cond_d

    .line 235
    .line 236
    goto :goto_3

    .line 237
    :cond_d
    move v7, v2

    .line 238
    :goto_4
    const-class v8, Landroidx/camera/camera2/compat/quirk/CloseCameraDeviceOnCameraGraphCloseQuirk;

    .line 239
    .line 240
    invoke-virtual {p1, v8, v7}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 241
    .line 242
    .line 243
    move-result v7

    .line 244
    if-eqz v7, :cond_e

    .line 245
    .line 246
    new-instance v7, Landroidx/camera/camera2/compat/quirk/CloseCameraDeviceOnCameraGraphCloseQuirk;

    .line 247
    .line 248
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 249
    .line 250
    .line 251
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 252
    .line 253
    .line 254
    :cond_e
    sget-object v7, Landroidx/camera/camera2/compat/quirk/CrashWhenTakingPhotoWithAutoFlashAEModeQuirk;->a:Ljava/util/List;

    .line 255
    .line 256
    sget-object v8, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 257
    .line 258
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 259
    .line 260
    .line 261
    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 262
    .line 263
    invoke-virtual {v8, v9}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 264
    .line 265
    .line 266
    move-result-object v10

    .line 267
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 268
    .line 269
    .line 270
    invoke-interface {v7, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 271
    .line 272
    .line 273
    move-result v7

    .line 274
    const-class v10, Landroidx/camera/camera2/compat/quirk/CrashWhenTakingPhotoWithAutoFlashAEModeQuirk;

    .line 275
    .line 276
    invoke-virtual {p1, v10, v7}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 277
    .line 278
    .line 279
    move-result v7

    .line 280
    if-eqz v7, :cond_f

    .line 281
    .line 282
    new-instance v7, Landroidx/camera/camera2/compat/quirk/CrashWhenTakingPhotoWithAutoFlashAEModeQuirk;

    .line 283
    .line 284
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 285
    .line 286
    .line 287
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 288
    .line 289
    .line 290
    :cond_f
    sget-object v7, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 291
    .line 292
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 293
    .line 294
    .line 295
    const-string v10, "Jio"

    .line 296
    .line 297
    invoke-virtual {v7, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 298
    .line 299
    .line 300
    move-result v11

    .line 301
    if-nez v11, :cond_10

    .line 302
    .line 303
    sget-object v11, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 304
    .line 305
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 306
    .line 307
    .line 308
    invoke-virtual {v11, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 309
    .line 310
    .line 311
    move-result v10

    .line 312
    if-eqz v10, :cond_11

    .line 313
    .line 314
    :cond_10
    const-string v10, "LS1542QW"

    .line 315
    .line 316
    invoke-static {v8, v10, v3}, Lgd1;->o(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 317
    .line 318
    .line 319
    move-result v10

    .line 320
    if-eqz v10, :cond_11

    .line 321
    .line 322
    goto :goto_5

    .line 323
    :cond_11
    invoke-virtual {v7, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 324
    .line 325
    .line 326
    move-result v10

    .line 327
    if-nez v10, :cond_12

    .line 328
    .line 329
    sget-object v10, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 330
    .line 331
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 332
    .line 333
    .line 334
    invoke-virtual {v10, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 335
    .line 336
    .line 337
    move-result v10

    .line 338
    if-eqz v10, :cond_13

    .line 339
    .line 340
    :cond_12
    const-string v10, "SM-A025"

    .line 341
    .line 342
    invoke-static {v8, v10, v3}, Lgd1;->o(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 343
    .line 344
    .line 345
    move-result v10

    .line 346
    if-nez v10, :cond_16

    .line 347
    .line 348
    const-string v10, "SM-S124DL"

    .line 349
    .line 350
    invoke-virtual {v8, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 351
    .line 352
    .line 353
    move-result v10

    .line 354
    if-eqz v10, :cond_13

    .line 355
    .line 356
    goto :goto_5

    .line 357
    :cond_13
    invoke-virtual {v7, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 358
    .line 359
    .line 360
    move-result v10

    .line 361
    if-nez v10, :cond_14

    .line 362
    .line 363
    sget-object v10, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 364
    .line 365
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 366
    .line 367
    .line 368
    invoke-virtual {v10, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 369
    .line 370
    .line 371
    move-result v5

    .line 372
    if-eqz v5, :cond_15

    .line 373
    .line 374
    :cond_14
    const-string v5, "VIVO 2039"

    .line 375
    .line 376
    invoke-virtual {v8, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 377
    .line 378
    .line 379
    move-result v5

    .line 380
    if-eqz v5, :cond_15

    .line 381
    .line 382
    goto :goto_5

    .line 383
    :cond_15
    move v5, v2

    .line 384
    goto :goto_6

    .line 385
    :cond_16
    :goto_5
    move v5, v3

    .line 386
    :goto_6
    const-class v10, Landroidx/camera/camera2/compat/quirk/ControlZoomRatioRangeAssertionErrorQuirk;

    .line 387
    .line 388
    invoke-virtual {p1, v10, v5}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 389
    .line 390
    .line 391
    move-result v5

    .line 392
    if-eqz v5, :cond_17

    .line 393
    .line 394
    new-instance v5, Landroidx/camera/camera2/compat/quirk/ControlZoomRatioRangeAssertionErrorQuirk;

    .line 395
    .line 396
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 397
    .line 398
    .line 399
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 400
    .line 401
    .line 402
    :cond_17
    sget-boolean v5, Landroidx/camera/camera2/compat/quirk/DisableAbortCapturesOnStopQuirk;->a:Z

    .line 403
    .line 404
    const-string v5, "Tecno"

    .line 405
    .line 406
    invoke-virtual {v7, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 407
    .line 408
    .line 409
    move-result v10

    .line 410
    if-nez v10, :cond_1b

    .line 411
    .line 412
    sget-object v10, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 413
    .line 414
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 415
    .line 416
    .line 417
    invoke-virtual {v10, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 418
    .line 419
    .line 420
    move-result v5

    .line 421
    if-eqz v5, :cond_18

    .line 422
    .line 423
    goto :goto_7

    .line 424
    :cond_18
    const-string v5, "Tecno-mobile"

    .line 425
    .line 426
    invoke-virtual {v7, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 427
    .line 428
    .line 429
    move-result v11

    .line 430
    if-nez v11, :cond_1b

    .line 431
    .line 432
    invoke-virtual {v10, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 433
    .line 434
    .line 435
    move-result v5

    .line 436
    if-eqz v5, :cond_19

    .line 437
    .line 438
    goto :goto_7

    .line 439
    :cond_19
    sget-boolean v5, Landroidx/camera/camera2/compat/quirk/DisableAbortCapturesOnStopQuirk;->a:Z

    .line 440
    .line 441
    if-nez v5, :cond_1b

    .line 442
    .line 443
    sget-boolean v5, Landroidx/camera/camera2/compat/quirk/DisableAbortCapturesOnStopQuirk;->b:Z

    .line 444
    .line 445
    if-eqz v5, :cond_1a

    .line 446
    .line 447
    goto :goto_7

    .line 448
    :cond_1a
    move v5, v2

    .line 449
    goto :goto_8

    .line 450
    :cond_1b
    :goto_7
    move v5, v3

    .line 451
    :goto_8
    const-class v10, Landroidx/camera/camera2/compat/quirk/DisableAbortCapturesOnStopQuirk;

    .line 452
    .line 453
    invoke-virtual {p1, v10, v5}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 454
    .line 455
    .line 456
    move-result v5

    .line 457
    if-eqz v5, :cond_1c

    .line 458
    .line 459
    new-instance v5, Landroidx/camera/camera2/compat/quirk/DisableAbortCapturesOnStopQuirk;

    .line 460
    .line 461
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 462
    .line 463
    .line 464
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 465
    .line 466
    .line 467
    :cond_1c
    invoke-virtual {v7, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 468
    .line 469
    .line 470
    move-result v5

    .line 471
    const-string v10, "Xiaomi"

    .line 472
    .line 473
    if-nez v5, :cond_1f

    .line 474
    .line 475
    sget-object v5, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 476
    .line 477
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 478
    .line 479
    .line 480
    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 481
    .line 482
    .line 483
    move-result v11

    .line 484
    if-eqz v11, :cond_1d

    .line 485
    .line 486
    goto :goto_9

    .line 487
    :cond_1d
    invoke-virtual {v7, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 488
    .line 489
    .line 490
    move-result v11

    .line 491
    if-nez v11, :cond_1f

    .line 492
    .line 493
    invoke-virtual {v5, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 494
    .line 495
    .line 496
    move-result v5

    .line 497
    if-eqz v5, :cond_1e

    .line 498
    .line 499
    goto :goto_9

    .line 500
    :cond_1e
    move v5, v2

    .line 501
    goto :goto_a

    .line 502
    :cond_1f
    :goto_9
    move v5, v3

    .line 503
    :goto_a
    const-class v11, Landroidx/camera/camera2/compat/quirk/DisableAbortCapturesOnStopWithSessionProcessorQuirk;

    .line 504
    .line 505
    invoke-virtual {p1, v11, v5}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 506
    .line 507
    .line 508
    move-result v5

    .line 509
    if-eqz v5, :cond_20

    .line 510
    .line 511
    new-instance v5, Landroidx/camera/camera2/compat/quirk/DisableAbortCapturesOnStopWithSessionProcessorQuirk;

    .line 512
    .line 513
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 514
    .line 515
    .line 516
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 517
    .line 518
    .line 519
    :cond_20
    sget-object v5, Landroidx/camera/camera2/compat/quirk/FlashAvailabilityBufferUnderflowQuirk;->a:Ljava/util/Set;

    .line 520
    .line 521
    new-instance v11, Lm30;

    .line 522
    .line 523
    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 524
    .line 525
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 526
    .line 527
    .line 528
    invoke-virtual {v7, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 529
    .line 530
    .line 531
    move-result-object v13

    .line 532
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 533
    .line 534
    .line 535
    invoke-virtual {v8, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 536
    .line 537
    .line 538
    move-result-object v12

    .line 539
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 540
    .line 541
    .line 542
    invoke-direct {v11, v13, v12}, Lm30;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    .line 544
    .line 545
    invoke-interface {v5, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 546
    .line 547
    .line 548
    move-result v5

    .line 549
    const-class v11, Landroidx/camera/camera2/compat/quirk/FlashAvailabilityBufferUnderflowQuirk;

    .line 550
    .line 551
    invoke-virtual {p1, v11, v5}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 552
    .line 553
    .line 554
    move-result v5

    .line 555
    if-eqz v5, :cond_21

    .line 556
    .line 557
    new-instance v5, Landroidx/camera/camera2/compat/quirk/FlashAvailabilityBufferUnderflowQuirk;

    .line 558
    .line 559
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 560
    .line 561
    .line 562
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 563
    .line 564
    .line 565
    :cond_21
    sget-object v5, Landroidx/camera/camera2/compat/quirk/ImageCapturePixelHDRPlusQuirk;->a:Ljava/util/List;

    .line 566
    .line 567
    invoke-interface {v5, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 568
    .line 569
    .line 570
    move-result v5

    .line 571
    const-string v11, "Google"

    .line 572
    .line 573
    if-eqz v5, :cond_23

    .line 574
    .line 575
    invoke-virtual {v7, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 576
    .line 577
    .line 578
    move-result v5

    .line 579
    if-nez v5, :cond_22

    .line 580
    .line 581
    sget-object v5, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 582
    .line 583
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 584
    .line 585
    .line 586
    invoke-virtual {v5, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 587
    .line 588
    .line 589
    move-result v5

    .line 590
    if-eqz v5, :cond_23

    .line 591
    .line 592
    :cond_22
    const/16 v5, 0x1a

    .line 593
    .line 594
    if-lt v6, v5, :cond_23

    .line 595
    .line 596
    move v5, v3

    .line 597
    goto :goto_b

    .line 598
    :cond_23
    move v5, v2

    .line 599
    :goto_b
    const-class v12, Landroidx/camera/camera2/compat/quirk/ImageCapturePixelHDRPlusQuirk;

    .line 600
    .line 601
    invoke-virtual {p1, v12, v5}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 602
    .line 603
    .line 604
    move-result v5

    .line 605
    if-eqz v5, :cond_24

    .line 606
    .line 607
    new-instance v5, Landroidx/camera/camera2/compat/quirk/ImageCapturePixelHDRPlusQuirk;

    .line 608
    .line 609
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 610
    .line 611
    .line 612
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 613
    .line 614
    .line 615
    :cond_24
    sget-object v5, Landroidx/camera/camera2/compat/quirk/InvalidVideoProfilesQuirk;->a:Ljava/util/List;

    .line 616
    .line 617
    invoke-virtual {v7, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 618
    .line 619
    .line 620
    move-result v5

    .line 621
    const-string v12, "TP1A"

    .line 622
    .line 623
    if-nez v5, :cond_25

    .line 624
    .line 625
    sget-object v5, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 626
    .line 627
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 628
    .line 629
    .line 630
    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 631
    .line 632
    .line 633
    move-result v5

    .line 634
    if-eqz v5, :cond_26

    .line 635
    .line 636
    :cond_25
    sget-object v5, Landroid/os/Build;->ID:Ljava/lang/String;

    .line 637
    .line 638
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 639
    .line 640
    .line 641
    invoke-static {v5, v12, v3}, Lgd1;->o(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 642
    .line 643
    .line 644
    move-result v5

    .line 645
    if-eqz v5, :cond_26

    .line 646
    .line 647
    goto/16 :goto_10

    .line 648
    .line 649
    :cond_26
    sget-object v5, Landroidx/camera/camera2/compat/quirk/InvalidVideoProfilesQuirk;->a:Ljava/util/List;

    .line 650
    .line 651
    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 652
    .line 653
    .line 654
    move-result-object v13

    .line 655
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 656
    .line 657
    .line 658
    invoke-interface {v5, v13}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 659
    .line 660
    .line 661
    move-result v5

    .line 662
    if-eqz v5, :cond_27

    .line 663
    .line 664
    sget-object v5, Landroid/os/Build;->ID:Ljava/lang/String;

    .line 665
    .line 666
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 667
    .line 668
    .line 669
    invoke-static {v5, v12, v3}, Lgd1;->o(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 670
    .line 671
    .line 672
    move-result v13

    .line 673
    if-nez v13, :cond_2e

    .line 674
    .line 675
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 676
    .line 677
    .line 678
    const-string v13, "TD1A"

    .line 679
    .line 680
    invoke-static {v5, v13, v3}, Lgd1;->o(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 681
    .line 682
    .line 683
    move-result v5

    .line 684
    if-eqz v5, :cond_27

    .line 685
    .line 686
    goto/16 :goto_10

    .line 687
    .line 688
    :cond_27
    const-string v5, "Redmi"

    .line 689
    .line 690
    invoke-virtual {v7, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 691
    .line 692
    .line 693
    move-result v13

    .line 694
    if-nez v13, :cond_29

    .line 695
    .line 696
    sget-object v13, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 697
    .line 698
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 699
    .line 700
    .line 701
    invoke-virtual {v13, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 702
    .line 703
    .line 704
    move-result v5

    .line 705
    if-eqz v5, :cond_28

    .line 706
    .line 707
    goto :goto_c

    .line 708
    :cond_28
    move v5, v2

    .line 709
    goto :goto_d

    .line 710
    :cond_29
    :goto_c
    move v5, v3

    .line 711
    :goto_d
    invoke-virtual {v7, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 712
    .line 713
    .line 714
    move-result v13

    .line 715
    if-nez v13, :cond_2b

    .line 716
    .line 717
    sget-object v13, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 718
    .line 719
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 720
    .line 721
    .line 722
    invoke-virtual {v13, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 723
    .line 724
    .line 725
    move-result v13

    .line 726
    if-eqz v13, :cond_2a

    .line 727
    .line 728
    goto :goto_e

    .line 729
    :cond_2a
    move v13, v2

    .line 730
    goto :goto_f

    .line 731
    :cond_2b
    :goto_e
    move v13, v3

    .line 732
    :goto_f
    or-int/2addr v5, v13

    .line 733
    if-eqz v5, :cond_2c

    .line 734
    .line 735
    sget-object v5, Landroid/os/Build;->ID:Ljava/lang/String;

    .line 736
    .line 737
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 738
    .line 739
    .line 740
    const-string v13, "TKQ1"

    .line 741
    .line 742
    invoke-static {v5, v13, v3}, Lgd1;->o(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 743
    .line 744
    .line 745
    move-result v13

    .line 746
    if-nez v13, :cond_2e

    .line 747
    .line 748
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 749
    .line 750
    .line 751
    invoke-static {v5, v12, v3}, Lgd1;->o(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 752
    .line 753
    .line 754
    move-result v5

    .line 755
    if-eqz v5, :cond_2c

    .line 756
    .line 757
    goto :goto_10

    .line 758
    :cond_2c
    sget-object v5, Landroidx/camera/camera2/compat/quirk/InvalidVideoProfilesQuirk;->c:Ljava/util/List;

    .line 759
    .line 760
    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 761
    .line 762
    .line 763
    move-result-object v12

    .line 764
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 765
    .line 766
    .line 767
    invoke-interface {v5, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 768
    .line 769
    .line 770
    move-result v5

    .line 771
    const/16 v12, 0x21

    .line 772
    .line 773
    if-eqz v5, :cond_2d

    .line 774
    .line 775
    if-ne v6, v12, :cond_2d

    .line 776
    .line 777
    goto :goto_10

    .line 778
    :cond_2d
    sget-object v5, Landroidx/camera/camera2/compat/quirk/InvalidVideoProfilesQuirk;->b:Ljava/util/List;

    .line 779
    .line 780
    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 781
    .line 782
    .line 783
    move-result-object v13

    .line 784
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 785
    .line 786
    .line 787
    invoke-interface {v5, v13}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 788
    .line 789
    .line 790
    move-result v5

    .line 791
    if-eqz v5, :cond_2f

    .line 792
    .line 793
    if-ne v6, v12, :cond_2f

    .line 794
    .line 795
    :cond_2e
    :goto_10
    move v5, v3

    .line 796
    goto :goto_11

    .line 797
    :cond_2f
    move v5, v2

    .line 798
    :goto_11
    const-class v6, Landroidx/camera/camera2/compat/quirk/InvalidVideoProfilesQuirk;

    .line 799
    .line 800
    invoke-virtual {p1, v6, v5}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 801
    .line 802
    .line 803
    move-result v5

    .line 804
    if-eqz v5, :cond_30

    .line 805
    .line 806
    new-instance v5, Landroidx/camera/camera2/compat/quirk/InvalidVideoProfilesQuirk;

    .line 807
    .line 808
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 809
    .line 810
    .line 811
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 812
    .line 813
    .line 814
    :cond_30
    invoke-static {}, Lwb2;->c()Z

    .line 815
    .line 816
    .line 817
    move-result v5

    .line 818
    if-nez v5, :cond_32

    .line 819
    .line 820
    invoke-static {}, Lwb2;->d()Z

    .line 821
    .line 822
    .line 823
    move-result v5

    .line 824
    if-nez v5, :cond_32

    .line 825
    .line 826
    invoke-static {}, Lwb2;->a()Z

    .line 827
    .line 828
    .line 829
    move-result v5

    .line 830
    if-nez v5, :cond_32

    .line 831
    .line 832
    invoke-static {}, Lwb2;->h()Z

    .line 833
    .line 834
    .line 835
    move-result v5

    .line 836
    if-nez v5, :cond_32

    .line 837
    .line 838
    invoke-static {}, Lwb2;->g()Z

    .line 839
    .line 840
    .line 841
    move-result v5

    .line 842
    if-nez v5, :cond_32

    .line 843
    .line 844
    invoke-static {}, Lwb2;->e()Z

    .line 845
    .line 846
    .line 847
    move-result v5

    .line 848
    if-nez v5, :cond_32

    .line 849
    .line 850
    invoke-static {}, Lwb2;->f()Z

    .line 851
    .line 852
    .line 853
    move-result v5

    .line 854
    if-nez v5, :cond_32

    .line 855
    .line 856
    invoke-static {}, Lwb2;->b()Z

    .line 857
    .line 858
    .line 859
    move-result v5

    .line 860
    if-nez v5, :cond_32

    .line 861
    .line 862
    invoke-static {}, Lwb2;->i()Z

    .line 863
    .line 864
    .line 865
    move-result v5

    .line 866
    if-eqz v5, :cond_31

    .line 867
    .line 868
    goto :goto_12

    .line 869
    :cond_31
    move v5, v2

    .line 870
    goto :goto_13

    .line 871
    :cond_32
    :goto_12
    move v5, v3

    .line 872
    :goto_13
    const-class v6, Landroidx/camera/camera2/compat/quirk/ExcludedSupportedSizesQuirk;

    .line 873
    .line 874
    invoke-virtual {p1, v6, v5}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 875
    .line 876
    .line 877
    move-result v5

    .line 878
    if-eqz v5, :cond_33

    .line 879
    .line 880
    new-instance v5, Landroidx/camera/camera2/compat/quirk/ExcludedSupportedSizesQuirk;

    .line 881
    .line 882
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 883
    .line 884
    .line 885
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 886
    .line 887
    .line 888
    :cond_33
    sget-object v5, Landroidx/camera/camera2/compat/quirk/ExtraCroppingQuirk;->a:Ljava/util/LinkedHashMap;

    .line 889
    .line 890
    invoke-static {}, Lic2;->a()Z

    .line 891
    .line 892
    .line 893
    move-result v5

    .line 894
    const-class v6, Landroidx/camera/camera2/compat/quirk/ExtraCroppingQuirk;

    .line 895
    .line 896
    invoke-virtual {p1, v6, v5}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 897
    .line 898
    .line 899
    move-result v5

    .line 900
    if-eqz v5, :cond_34

    .line 901
    .line 902
    new-instance v5, Landroidx/camera/camera2/compat/quirk/ExtraCroppingQuirk;

    .line 903
    .line 904
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 905
    .line 906
    .line 907
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 908
    .line 909
    .line 910
    :cond_34
    const-string v5, "Motorola"

    .line 911
    .line 912
    invoke-virtual {v7, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 913
    .line 914
    .line 915
    move-result v6

    .line 916
    if-nez v6, :cond_35

    .line 917
    .line 918
    sget-object v6, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 919
    .line 920
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 921
    .line 922
    .line 923
    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 924
    .line 925
    .line 926
    move-result v5

    .line 927
    if-eqz v5, :cond_36

    .line 928
    .line 929
    :cond_35
    const-string v5, "moto e5 play"

    .line 930
    .line 931
    invoke-virtual {v5, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 932
    .line 933
    .line 934
    move-result v5

    .line 935
    if-eqz v5, :cond_36

    .line 936
    .line 937
    move v5, v3

    .line 938
    goto :goto_14

    .line 939
    :cond_36
    move v5, v2

    .line 940
    :goto_14
    const-class v6, Landroidx/camera/camera2/compat/quirk/ExtraSupportedOutputSizeQuirk;

    .line 941
    .line 942
    invoke-virtual {p1, v6, v5}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 943
    .line 944
    .line 945
    move-result v5

    .line 946
    if-eqz v5, :cond_37

    .line 947
    .line 948
    new-instance v5, Landroidx/camera/camera2/compat/quirk/ExtraSupportedOutputSizeQuirk;

    .line 949
    .line 950
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 951
    .line 952
    .line 953
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 954
    .line 955
    .line 956
    :cond_37
    sget-object v5, Landroidx/camera/camera2/compat/quirk/ExtraSupportedSurfaceCombinationsQuirk;->a:Lyd1;

    .line 957
    .line 958
    sget-object v5, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    .line 959
    .line 960
    const-string v6, "heroqltevzw"

    .line 961
    .line 962
    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 963
    .line 964
    .line 965
    move-result v6

    .line 966
    if-nez v6, :cond_3a

    .line 967
    .line 968
    const-string v6, "heroqltetmo"

    .line 969
    .line 970
    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 971
    .line 972
    .line 973
    move-result v6

    .line 974
    if-eqz v6, :cond_38

    .line 975
    .line 976
    goto :goto_15

    .line 977
    :cond_38
    invoke-static {}, Lkc2;->a()Z

    .line 978
    .line 979
    .line 980
    move-result v6

    .line 981
    if-nez v6, :cond_3a

    .line 982
    .line 983
    invoke-static {}, Lkc2;->b()Z

    .line 984
    .line 985
    .line 986
    move-result v6

    .line 987
    if-eqz v6, :cond_39

    .line 988
    .line 989
    goto :goto_15

    .line 990
    :cond_39
    move v6, v2

    .line 991
    goto :goto_16

    .line 992
    :cond_3a
    :goto_15
    move v6, v3

    .line 993
    :goto_16
    const-class v12, Landroidx/camera/camera2/compat/quirk/ExtraSupportedSurfaceCombinationsQuirk;

    .line 994
    .line 995
    invoke-virtual {p1, v12, v6}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 996
    .line 997
    .line 998
    move-result v6

    .line 999
    if-eqz v6, :cond_3b

    .line 1000
    .line 1001
    new-instance v6, Landroidx/camera/camera2/compat/quirk/ExtraSupportedSurfaceCombinationsQuirk;

    .line 1002
    .line 1003
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 1004
    .line 1005
    .line 1006
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1007
    .line 1008
    .line 1009
    :cond_3b
    sget v6, Landroidx/camera/camera2/compat/quirk/Nexus4AndroidLTargetAspectRatioQuirk;->a:I

    .line 1010
    .line 1011
    invoke-virtual {v7, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1012
    .line 1013
    .line 1014
    move-result v6

    .line 1015
    if-nez v6, :cond_3c

    .line 1016
    .line 1017
    sget-object v6, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1018
    .line 1019
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1020
    .line 1021
    .line 1022
    invoke-virtual {v6, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1023
    .line 1024
    .line 1025
    :cond_3c
    const-class v6, Landroidx/camera/camera2/compat/quirk/Nexus4AndroidLTargetAspectRatioQuirk;

    .line 1026
    .line 1027
    invoke-virtual {p1, v6, v2}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1028
    .line 1029
    .line 1030
    move-result v6

    .line 1031
    if-eqz v6, :cond_3d

    .line 1032
    .line 1033
    new-instance v6, Landroidx/camera/camera2/compat/quirk/Nexus4AndroidLTargetAspectRatioQuirk;

    .line 1034
    .line 1035
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 1036
    .line 1037
    .line 1038
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1039
    .line 1040
    .line 1041
    :cond_3d
    sget-object v6, Landroidx/camera/camera2/compat/quirk/PreviewPixelHDRnetQuirk;->a:Ljava/util/List;

    .line 1042
    .line 1043
    invoke-virtual {v7, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1044
    .line 1045
    .line 1046
    move-result v6

    .line 1047
    if-nez v6, :cond_3e

    .line 1048
    .line 1049
    sget-object v6, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1050
    .line 1051
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1052
    .line 1053
    .line 1054
    invoke-virtual {v6, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1055
    .line 1056
    .line 1057
    move-result v6

    .line 1058
    if-eqz v6, :cond_3f

    .line 1059
    .line 1060
    :cond_3e
    sget-object v6, Landroidx/camera/camera2/compat/quirk/PreviewPixelHDRnetQuirk;->a:Ljava/util/List;

    .line 1061
    .line 1062
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1063
    .line 1064
    .line 1065
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 1066
    .line 1067
    .line 1068
    move-result-object v11

    .line 1069
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1070
    .line 1071
    .line 1072
    invoke-virtual {v5, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 1073
    .line 1074
    .line 1075
    move-result-object v5

    .line 1076
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1077
    .line 1078
    .line 1079
    invoke-interface {v6, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 1080
    .line 1081
    .line 1082
    move-result v5

    .line 1083
    if-eqz v5, :cond_3f

    .line 1084
    .line 1085
    move v5, v3

    .line 1086
    goto :goto_17

    .line 1087
    :cond_3f
    move v5, v2

    .line 1088
    :goto_17
    const-class v6, Landroidx/camera/camera2/compat/quirk/PreviewPixelHDRnetQuirk;

    .line 1089
    .line 1090
    invoke-virtual {p1, v6, v5}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1091
    .line 1092
    .line 1093
    move-result v5

    .line 1094
    if-eqz v5, :cond_40

    .line 1095
    .line 1096
    new-instance v5, Landroidx/camera/camera2/compat/quirk/PreviewPixelHDRnetQuirk;

    .line 1097
    .line 1098
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 1099
    .line 1100
    .line 1101
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1102
    .line 1103
    .line 1104
    :cond_40
    const-string v5, "Huawei"

    .line 1105
    .line 1106
    invoke-virtual {v7, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1107
    .line 1108
    .line 1109
    move-result v6

    .line 1110
    if-nez v6, :cond_41

    .line 1111
    .line 1112
    sget-object v6, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1113
    .line 1114
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1115
    .line 1116
    .line 1117
    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1118
    .line 1119
    .line 1120
    move-result v5

    .line 1121
    if-eqz v5, :cond_42

    .line 1122
    .line 1123
    :cond_41
    const-string v5, "mha-l29"

    .line 1124
    .line 1125
    invoke-virtual {v5, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1126
    .line 1127
    .line 1128
    move-result v5

    .line 1129
    if-eqz v5, :cond_42

    .line 1130
    .line 1131
    move v5, v3

    .line 1132
    goto :goto_18

    .line 1133
    :cond_42
    move v5, v2

    .line 1134
    :goto_18
    const-class v6, Landroidx/camera/camera2/compat/quirk/RepeatingStreamConstraintForVideoRecordingQuirk;

    .line 1135
    .line 1136
    invoke-virtual {p1, v6, v5}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1137
    .line 1138
    .line 1139
    move-result v5

    .line 1140
    if-eqz v5, :cond_43

    .line 1141
    .line 1142
    new-instance v5, Landroidx/camera/camera2/compat/quirk/RepeatingStreamConstraintForVideoRecordingQuirk;

    .line 1143
    .line 1144
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 1145
    .line 1146
    .line 1147
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1148
    .line 1149
    .line 1150
    :cond_43
    invoke-virtual {v7, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1151
    .line 1152
    .line 1153
    move-result v5

    .line 1154
    if-nez v5, :cond_44

    .line 1155
    .line 1156
    sget-object v5, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1157
    .line 1158
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1159
    .line 1160
    .line 1161
    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1162
    .line 1163
    .line 1164
    move-result v5

    .line 1165
    if-eqz v5, :cond_45

    .line 1166
    .line 1167
    :cond_44
    invoke-virtual {v8, v9}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 1168
    .line 1169
    .line 1170
    move-result-object v5

    .line 1171
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1172
    .line 1173
    .line 1174
    const-string v6, "SM-A716"

    .line 1175
    .line 1176
    invoke-static {v5, v6, v2}, Lgd1;->o(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 1177
    .line 1178
    .line 1179
    move-result v5

    .line 1180
    if-eqz v5, :cond_45

    .line 1181
    .line 1182
    move v5, v3

    .line 1183
    goto :goto_19

    .line 1184
    :cond_45
    move v5, v2

    .line 1185
    :goto_19
    const-class v6, Landroidx/camera/camera2/compat/quirk/StillCaptureFlashStopRepeatingQuirk;

    .line 1186
    .line 1187
    invoke-virtual {p1, v6, v5}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1188
    .line 1189
    .line 1190
    move-result v5

    .line 1191
    if-eqz v5, :cond_46

    .line 1192
    .line 1193
    new-instance v5, Landroidx/camera/camera2/compat/quirk/StillCaptureFlashStopRepeatingQuirk;

    .line 1194
    .line 1195
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 1196
    .line 1197
    .line 1198
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1199
    .line 1200
    .line 1201
    :cond_46
    sget-object v5, Landroidx/camera/camera2/compat/quirk/TorchIsClosedAfterImageCapturingQuirk;->a:Ljava/util/List;

    .line 1202
    .line 1203
    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 1204
    .line 1205
    .line 1206
    move-result-object v6

    .line 1207
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1208
    .line 1209
    .line 1210
    invoke-interface {v5, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 1211
    .line 1212
    .line 1213
    move-result v5

    .line 1214
    const-class v6, Landroidx/camera/camera2/compat/quirk/TorchIsClosedAfterImageCapturingQuirk;

    .line 1215
    .line 1216
    invoke-virtual {p1, v6, v5}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1217
    .line 1218
    .line 1219
    move-result v5

    .line 1220
    if-eqz v5, :cond_47

    .line 1221
    .line 1222
    new-instance v5, Landroidx/camera/camera2/compat/quirk/TorchIsClosedAfterImageCapturingQuirk;

    .line 1223
    .line 1224
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 1225
    .line 1226
    .line 1227
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1228
    .line 1229
    .line 1230
    :cond_47
    sget-object v5, Landroidx/camera/camera2/compat/quirk/SurfaceOrderQuirk;->a:Ljava/util/List;

    .line 1231
    .line 1232
    invoke-virtual {v7, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1233
    .line 1234
    .line 1235
    move-result v5

    .line 1236
    if-nez v5, :cond_48

    .line 1237
    .line 1238
    sget-object v5, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1239
    .line 1240
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1241
    .line 1242
    .line 1243
    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1244
    .line 1245
    .line 1246
    move-result v5

    .line 1247
    if-eqz v5, :cond_49

    .line 1248
    .line 1249
    :cond_48
    sget-object v5, Landroidx/camera/camera2/compat/quirk/SurfaceOrderQuirk;->a:Ljava/util/List;

    .line 1250
    .line 1251
    sget-object v6, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    .line 1252
    .line 1253
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1254
    .line 1255
    .line 1256
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 1257
    .line 1258
    .line 1259
    move-result-object v11

    .line 1260
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1261
    .line 1262
    .line 1263
    invoke-virtual {v6, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 1264
    .line 1265
    .line 1266
    move-result-object v6

    .line 1267
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1268
    .line 1269
    .line 1270
    invoke-interface {v5, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 1271
    .line 1272
    .line 1273
    move-result v5

    .line 1274
    if-eqz v5, :cond_49

    .line 1275
    .line 1276
    move v5, v3

    .line 1277
    goto :goto_1a

    .line 1278
    :cond_49
    move v5, v2

    .line 1279
    :goto_1a
    const-class v6, Landroidx/camera/camera2/compat/quirk/SurfaceOrderQuirk;

    .line 1280
    .line 1281
    invoke-virtual {p1, v6, v5}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1282
    .line 1283
    .line 1284
    move-result v5

    .line 1285
    if-eqz v5, :cond_4a

    .line 1286
    .line 1287
    new-instance v5, Landroidx/camera/camera2/compat/quirk/SurfaceOrderQuirk;

    .line 1288
    .line 1289
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 1290
    .line 1291
    .line 1292
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1293
    .line 1294
    .line 1295
    :cond_4a
    const-class v5, Landroidx/camera/camera2/compat/quirk/CaptureSessionOnClosedNotCalledQuirk;

    .line 1296
    .line 1297
    invoke-virtual {p1, v5, v2}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1298
    .line 1299
    .line 1300
    move-result v5

    .line 1301
    if-eqz v5, :cond_4b

    .line 1302
    .line 1303
    new-instance v5, Landroidx/camera/camera2/compat/quirk/CaptureSessionOnClosedNotCalledQuirk;

    .line 1304
    .line 1305
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 1306
    .line 1307
    .line 1308
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1309
    .line 1310
    .line 1311
    :cond_4b
    sget-object v5, Landroidx/camera/camera2/compat/quirk/ZslDisablerQuirk;->a:Ljava/util/List;

    .line 1312
    .line 1313
    invoke-virtual {v7, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1314
    .line 1315
    .line 1316
    move-result v5

    .line 1317
    if-nez v5, :cond_4c

    .line 1318
    .line 1319
    sget-object v5, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1320
    .line 1321
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1322
    .line 1323
    .line 1324
    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1325
    .line 1326
    .line 1327
    move-result v4

    .line 1328
    if-eqz v4, :cond_4d

    .line 1329
    .line 1330
    :cond_4c
    sget-object v4, Landroidx/camera/camera2/compat/quirk/ZslDisablerQuirk;->a:Ljava/util/List;

    .line 1331
    .line 1332
    invoke-static {v4}, Lri2;->a(Ljava/util/List;)Z

    .line 1333
    .line 1334
    .line 1335
    move-result v4

    .line 1336
    if-eqz v4, :cond_4d

    .line 1337
    .line 1338
    goto :goto_1b

    .line 1339
    :cond_4d
    invoke-virtual {v7, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1340
    .line 1341
    .line 1342
    move-result v4

    .line 1343
    if-nez v4, :cond_4e

    .line 1344
    .line 1345
    sget-object v4, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1346
    .line 1347
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1348
    .line 1349
    .line 1350
    invoke-virtual {v4, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1351
    .line 1352
    .line 1353
    move-result v4

    .line 1354
    if-eqz v4, :cond_4f

    .line 1355
    .line 1356
    :cond_4e
    sget-object v4, Landroidx/camera/camera2/compat/quirk/ZslDisablerQuirk;->b:Ljava/util/List;

    .line 1357
    .line 1358
    invoke-static {v4}, Lri2;->a(Ljava/util/List;)Z

    .line 1359
    .line 1360
    .line 1361
    move-result v4

    .line 1362
    if-eqz v4, :cond_4f

    .line 1363
    .line 1364
    :goto_1b
    move v2, v3

    .line 1365
    :cond_4f
    const-class v3, Landroidx/camera/camera2/compat/quirk/ZslDisablerQuirk;

    .line 1366
    .line 1367
    invoke-virtual {p1, v3, v2}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1368
    .line 1369
    .line 1370
    move-result v2

    .line 1371
    if-eqz v2, :cond_50

    .line 1372
    .line 1373
    new-instance v2, Landroidx/camera/camera2/compat/quirk/ZslDisablerQuirk;

    .line 1374
    .line 1375
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 1376
    .line 1377
    .line 1378
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1379
    .line 1380
    .line 1381
    :cond_50
    sget-object v2, Landroidx/camera/camera2/compat/quirk/SmallDisplaySizeQuirk;->a:Ljava/util/Map;

    .line 1382
    .line 1383
    invoke-virtual {v8, v9}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 1384
    .line 1385
    .line 1386
    move-result-object v3

    .line 1387
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1388
    .line 1389
    .line 1390
    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 1391
    .line 1392
    .line 1393
    move-result v2

    .line 1394
    const-class v3, Landroidx/camera/camera2/compat/quirk/SmallDisplaySizeQuirk;

    .line 1395
    .line 1396
    invoke-virtual {p1, v3, v2}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1397
    .line 1398
    .line 1399
    move-result v2

    .line 1400
    if-eqz v2, :cond_51

    .line 1401
    .line 1402
    new-instance v2, Landroidx/camera/camera2/compat/quirk/SmallDisplaySizeQuirk;

    .line 1403
    .line 1404
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 1405
    .line 1406
    .line 1407
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1408
    .line 1409
    .line 1410
    :cond_51
    const-class v2, Landroidx/camera/camera2/compat/quirk/PreviewUnderExposureQuirk;

    .line 1411
    .line 1412
    sget-boolean v3, Landroidx/camera/camera2/compat/quirk/PreviewUnderExposureQuirk;->b:Z

    .line 1413
    .line 1414
    invoke-virtual {p1, v2, v3}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1415
    .line 1416
    .line 1417
    move-result p1

    .line 1418
    if-eqz p1, :cond_52

    .line 1419
    .line 1420
    sget-object p1, Landroidx/camera/camera2/compat/quirk/PreviewUnderExposureQuirk;->a:Landroidx/camera/camera2/compat/quirk/PreviewUnderExposureQuirk;

    .line 1421
    .line 1422
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1423
    .line 1424
    .line 1425
    :cond_52
    invoke-direct {p0, v0}, Lrz0;-><init>(Ljava/util/ArrayList;)V

    .line 1426
    .line 1427
    .line 1428
    sput-object p0, Llw;->a:Lrz0;

    .line 1429
    .line 1430
    invoke-static {}, Llw;->a()Lrz0;

    .line 1431
    .line 1432
    .line 1433
    move-result-object p0

    .line 1434
    invoke-static {p0}, Lrz0;->d(Lrz0;)Ljava/lang/String;

    .line 1435
    .line 1436
    .line 1437
    move-result-object p0

    .line 1438
    const-string p1, "camera2 DeviceQuirks = "

    .line 1439
    .line 1440
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1441
    .line 1442
    .line 1443
    move-result-object p0

    .line 1444
    invoke-static {v1, p0}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 1445
    .line 1446
    .line 1447
    :goto_1c
    return-void

    .line 1448
    :pswitch_1
    check-cast p1, Loz0;

    .line 1449
    .line 1450
    new-instance p0, Lrz0;

    .line 1451
    .line 1452
    new-instance v0, Ljava/util/ArrayList;

    .line 1453
    .line 1454
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1455
    .line 1456
    .line 1457
    sget-object v6, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1458
    .line 1459
    const-string v7, "HUAWEI"

    .line 1460
    .line 1461
    invoke-virtual {v7, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1462
    .line 1463
    .line 1464
    move-result v7

    .line 1465
    if-eqz v7, :cond_53

    .line 1466
    .line 1467
    const-string v7, "SNE-LX1"

    .line 1468
    .line 1469
    sget-object v8, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1470
    .line 1471
    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1472
    .line 1473
    .line 1474
    move-result v7

    .line 1475
    if-eqz v7, :cond_53

    .line 1476
    .line 1477
    goto :goto_1d

    .line 1478
    :cond_53
    const-string v7, "HONOR"

    .line 1479
    .line 1480
    invoke-virtual {v7, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1481
    .line 1482
    .line 1483
    move-result v7

    .line 1484
    if-eqz v7, :cond_54

    .line 1485
    .line 1486
    const-string v7, "STK-LX1"

    .line 1487
    .line 1488
    sget-object v8, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1489
    .line 1490
    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1491
    .line 1492
    .line 1493
    move-result v7

    .line 1494
    if-eqz v7, :cond_54

    .line 1495
    .line 1496
    :goto_1d
    move v7, v3

    .line 1497
    goto :goto_1e

    .line 1498
    :cond_54
    move v7, v2

    .line 1499
    :goto_1e
    const-class v8, Landroidx/camera/core/internal/compat/quirk/ImageCaptureRotationOptionQuirk;

    .line 1500
    .line 1501
    invoke-virtual {p1, v8, v7}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1502
    .line 1503
    .line 1504
    move-result v7

    .line 1505
    if-eqz v7, :cond_55

    .line 1506
    .line 1507
    new-instance v7, Landroidx/camera/core/internal/compat/quirk/ImageCaptureRotationOptionQuirk;

    .line 1508
    .line 1509
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 1510
    .line 1511
    .line 1512
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1513
    .line 1514
    .line 1515
    :cond_55
    const-class v7, Landroidx/camera/core/internal/compat/quirk/SurfaceOrderQuirk;

    .line 1516
    .line 1517
    invoke-virtual {p1, v7, v3}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1518
    .line 1519
    .line 1520
    move-result v7

    .line 1521
    if-eqz v7, :cond_56

    .line 1522
    .line 1523
    new-instance v7, Landroidx/camera/core/internal/compat/quirk/SurfaceOrderQuirk;

    .line 1524
    .line 1525
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 1526
    .line 1527
    .line 1528
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1529
    .line 1530
    .line 1531
    :cond_56
    sget-object v7, Landroidx/camera/core/internal/compat/quirk/CaptureFailedRetryQuirk;->a:Ljava/util/HashSet;

    .line 1532
    .line 1533
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 1534
    .line 1535
    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 1536
    .line 1537
    .line 1538
    move-result-object v8

    .line 1539
    sget-object v9, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1540
    .line 1541
    invoke-virtual {v9, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 1542
    .line 1543
    .line 1544
    move-result-object v10

    .line 1545
    sget-object v11, Landroidx/camera/core/internal/compat/quirk/CaptureFailedRetryQuirk;->a:Ljava/util/HashSet;

    .line 1546
    .line 1547
    invoke-static {v8, v10}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 1548
    .line 1549
    .line 1550
    move-result-object v8

    .line 1551
    invoke-virtual {v11, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 1552
    .line 1553
    .line 1554
    move-result v8

    .line 1555
    const-class v10, Landroidx/camera/core/internal/compat/quirk/CaptureFailedRetryQuirk;

    .line 1556
    .line 1557
    invoke-virtual {p1, v10, v8}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1558
    .line 1559
    .line 1560
    move-result v8

    .line 1561
    if-eqz v8, :cond_57

    .line 1562
    .line 1563
    new-instance v8, Landroidx/camera/core/internal/compat/quirk/CaptureFailedRetryQuirk;

    .line 1564
    .line 1565
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 1566
    .line 1567
    .line 1568
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1569
    .line 1570
    .line 1571
    :cond_57
    sget-object v8, Landroidx/camera/core/internal/compat/quirk/LowMemoryQuirk;->a:Ljava/util/HashSet;

    .line 1572
    .line 1573
    invoke-virtual {v9, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 1574
    .line 1575
    .line 1576
    move-result-object v10

    .line 1577
    invoke-virtual {v8, v10}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 1578
    .line 1579
    .line 1580
    move-result v8

    .line 1581
    const-class v10, Landroidx/camera/core/internal/compat/quirk/LowMemoryQuirk;

    .line 1582
    .line 1583
    invoke-virtual {p1, v10, v8}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1584
    .line 1585
    .line 1586
    move-result v8

    .line 1587
    if-eqz v8, :cond_58

    .line 1588
    .line 1589
    new-instance v8, Landroidx/camera/core/internal/compat/quirk/LowMemoryQuirk;

    .line 1590
    .line 1591
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 1592
    .line 1593
    .line 1594
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1595
    .line 1596
    .line 1597
    :cond_58
    sget-object v8, Landroidx/camera/core/internal/compat/quirk/LargeJpegImageQuirk;->a:Ljava/util/HashSet;

    .line 1598
    .line 1599
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1600
    .line 1601
    .line 1602
    move-result v8

    .line 1603
    if-nez v8, :cond_5a

    .line 1604
    .line 1605
    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1606
    .line 1607
    .line 1608
    move-result v5

    .line 1609
    if-eqz v5, :cond_59

    .line 1610
    .line 1611
    sget-object v5, Landroidx/camera/core/internal/compat/quirk/LargeJpegImageQuirk;->a:Ljava/util/HashSet;

    .line 1612
    .line 1613
    invoke-virtual {v9, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 1614
    .line 1615
    .line 1616
    move-result-object v8

    .line 1617
    invoke-virtual {v5, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 1618
    .line 1619
    .line 1620
    move-result v5

    .line 1621
    if-eqz v5, :cond_59

    .line 1622
    .line 1623
    goto :goto_1f

    .line 1624
    :cond_59
    move v5, v2

    .line 1625
    goto :goto_20

    .line 1626
    :cond_5a
    :goto_1f
    move v5, v3

    .line 1627
    :goto_20
    const-class v8, Landroidx/camera/core/internal/compat/quirk/LargeJpegImageQuirk;

    .line 1628
    .line 1629
    invoke-virtual {p1, v8, v5}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1630
    .line 1631
    .line 1632
    move-result v5

    .line 1633
    if-eqz v5, :cond_5b

    .line 1634
    .line 1635
    new-instance v5, Landroidx/camera/core/internal/compat/quirk/LargeJpegImageQuirk;

    .line 1636
    .line 1637
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 1638
    .line 1639
    .line 1640
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1641
    .line 1642
    .line 1643
    :cond_5b
    sget-object v5, Landroidx/camera/core/internal/compat/quirk/IncorrectJpegMetadataQuirk;->a:Ljava/util/HashSet;

    .line 1644
    .line 1645
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1646
    .line 1647
    .line 1648
    move-result v4

    .line 1649
    if-eqz v4, :cond_5c

    .line 1650
    .line 1651
    sget-object v4, Landroidx/camera/core/internal/compat/quirk/IncorrectJpegMetadataQuirk;->a:Ljava/util/HashSet;

    .line 1652
    .line 1653
    sget-object v5, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    .line 1654
    .line 1655
    invoke-virtual {v5, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 1656
    .line 1657
    .line 1658
    move-result-object v5

    .line 1659
    invoke-virtual {v4, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 1660
    .line 1661
    .line 1662
    move-result v4

    .line 1663
    if-eqz v4, :cond_5c

    .line 1664
    .line 1665
    move v4, v3

    .line 1666
    goto :goto_21

    .line 1667
    :cond_5c
    move v4, v2

    .line 1668
    :goto_21
    const-class v5, Landroidx/camera/core/internal/compat/quirk/IncorrectJpegMetadataQuirk;

    .line 1669
    .line 1670
    invoke-virtual {p1, v5, v4}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1671
    .line 1672
    .line 1673
    move-result v4

    .line 1674
    if-eqz v4, :cond_5d

    .line 1675
    .line 1676
    new-instance v4, Landroidx/camera/core/internal/compat/quirk/IncorrectJpegMetadataQuirk;

    .line 1677
    .line 1678
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 1679
    .line 1680
    .line 1681
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1682
    .line 1683
    .line 1684
    :cond_5d
    sget-object v4, Landroidx/camera/core/internal/compat/quirk/ImageCaptureFailedForSpecificCombinationQuirk;->a:Ljava/util/HashSet;

    .line 1685
    .line 1686
    const-string v4, "oneplus"

    .line 1687
    .line 1688
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1689
    .line 1690
    .line 1691
    move-result v4

    .line 1692
    if-eqz v4, :cond_5e

    .line 1693
    .line 1694
    const-string v4, "cph2583"

    .line 1695
    .line 1696
    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1697
    .line 1698
    .line 1699
    move-result v4

    .line 1700
    if-eqz v4, :cond_5e

    .line 1701
    .line 1702
    goto :goto_22

    .line 1703
    :cond_5e
    const-string v4, "google"

    .line 1704
    .line 1705
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1706
    .line 1707
    .line 1708
    move-result v4

    .line 1709
    if-eqz v4, :cond_5f

    .line 1710
    .line 1711
    sget-object v4, Landroidx/camera/core/internal/compat/quirk/ImageCaptureFailedForSpecificCombinationQuirk;->a:Ljava/util/HashSet;

    .line 1712
    .line 1713
    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 1714
    .line 1715
    .line 1716
    move-result-object v5

    .line 1717
    invoke-virtual {v4, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 1718
    .line 1719
    .line 1720
    move-result v4

    .line 1721
    if-eqz v4, :cond_5f

    .line 1722
    .line 1723
    :goto_22
    move v4, v3

    .line 1724
    goto :goto_23

    .line 1725
    :cond_5f
    move v4, v2

    .line 1726
    :goto_23
    const-class v5, Landroidx/camera/core/internal/compat/quirk/ImageCaptureFailedForSpecificCombinationQuirk;

    .line 1727
    .line 1728
    invoke-virtual {p1, v5, v4}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1729
    .line 1730
    .line 1731
    move-result v4

    .line 1732
    if-eqz v4, :cond_60

    .line 1733
    .line 1734
    new-instance v4, Landroidx/camera/core/internal/compat/quirk/ImageCaptureFailedForSpecificCombinationQuirk;

    .line 1735
    .line 1736
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 1737
    .line 1738
    .line 1739
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1740
    .line 1741
    .line 1742
    :cond_60
    sget-object v4, Landroidx/camera/core/internal/compat/quirk/PreviewGreenTintQuirk;->a:Landroidx/camera/core/internal/compat/quirk/PreviewGreenTintQuirk;

    .line 1743
    .line 1744
    const-string v5, "motorola"

    .line 1745
    .line 1746
    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1747
    .line 1748
    .line 1749
    move-result v5

    .line 1750
    if-eqz v5, :cond_61

    .line 1751
    .line 1752
    const-string v5, "moto e20"

    .line 1753
    .line 1754
    invoke-virtual {v5, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1755
    .line 1756
    .line 1757
    move-result v5

    .line 1758
    if-eqz v5, :cond_61

    .line 1759
    .line 1760
    move v2, v3

    .line 1761
    :cond_61
    const-class v3, Landroidx/camera/core/internal/compat/quirk/PreviewGreenTintQuirk;

    .line 1762
    .line 1763
    invoke-virtual {p1, v3, v2}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1764
    .line 1765
    .line 1766
    move-result p1

    .line 1767
    if-eqz p1, :cond_62

    .line 1768
    .line 1769
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1770
    .line 1771
    .line 1772
    :cond_62
    invoke-direct {p0, v0}, Lrz0;-><init>(Ljava/util/ArrayList;)V

    .line 1773
    .line 1774
    .line 1775
    sput-object p0, Lkw;->a:Lrz0;

    .line 1776
    .line 1777
    sget-object p0, Lkw;->a:Lrz0;

    .line 1778
    .line 1779
    invoke-static {p0}, Lrz0;->d(Lrz0;)Ljava/lang/String;

    .line 1780
    .line 1781
    .line 1782
    move-result-object p0

    .line 1783
    const-string p1, "core DeviceQuirks = "

    .line 1784
    .line 1785
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1786
    .line 1787
    .line 1788
    move-result-object p0

    .line 1789
    invoke-static {v1, p0}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 1790
    .line 1791
    .line 1792
    return-void

    .line 1793
    :pswitch_2
    check-cast p1, Ln8;

    .line 1794
    .line 1795
    invoke-static {}, Lnh2;->a()V

    .line 1796
    .line 1797
    .line 1798
    return-void

    .line 1799
    :pswitch_3
    if-nez p1, :cond_63

    .line 1800
    .line 1801
    invoke-static {}, Lnh2;->a()V

    .line 1802
    .line 1803
    .line 1804
    throw v0

    .line 1805
    :cond_63
    new-instance p0, Ljava/lang/ClassCastException;

    .line 1806
    .line 1807
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 1808
    .line 1809
    .line 1810
    throw p0

    .line 1811
    :pswitch_4
    if-nez p1, :cond_64

    .line 1812
    .line 1813
    invoke-static {}, Lnh2;->a()V

    .line 1814
    .line 1815
    .line 1816
    throw v0

    .line 1817
    :cond_64
    new-instance p0, Ljava/lang/ClassCastException;

    .line 1818
    .line 1819
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 1820
    .line 1821
    .line 1822
    throw p0

    .line 1823
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
