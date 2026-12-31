.class public final Lv51;
.super Lu51;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static d(Lbk1;Landroid/util/Size;)Lv51;
    .locals 11

    .line 1
    sget-object v0, Lbk1;->F:Lf7;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-interface {p0, v0, v1}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Loi;

    .line 9
    .line 10
    if-eqz v0, :cond_11

    .line 11
    .line 12
    new-instance v0, Lv51;

    .line 13
    .line 14
    invoke-direct {v0}, Lu51;-><init>()V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    sget-object v2, Lbk1;->D:Lf7;

    .line 21
    .line 22
    invoke-interface {p0, v2, v1}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    check-cast v2, Lb61;

    .line 27
    .line 28
    sget-object v3, Lhu0;->X:Lhu0;

    .line 29
    .line 30
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 31
    .line 32
    .line 33
    invoke-static {}, Lb61;->a()Lb61;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    iget-object v4, v4, Lb61;->g:Lkj;

    .line 38
    .line 39
    iget v4, v4, Lkj;->c:I

    .line 40
    .line 41
    iget-object v5, v0, Lu51;->d:Ljava/util/ArrayList;

    .line 42
    .line 43
    iget-object v6, v0, Lu51;->c:Ljava/util/ArrayList;

    .line 44
    .line 45
    iget-object v7, v0, Lu51;->b:Ljj;

    .line 46
    .line 47
    if-eqz v2, :cond_4

    .line 48
    .line 49
    iget-object v3, v2, Lb61;->g:Lkj;

    .line 50
    .line 51
    iget v4, v3, Lkj;->c:I

    .line 52
    .line 53
    iget-object v8, v2, Lb61;->c:Ljava/util/List;

    .line 54
    .line 55
    invoke-interface {v8}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 56
    .line 57
    .line 58
    move-result-object v8

    .line 59
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    .line 60
    .line 61
    .line 62
    move-result v9

    .line 63
    if-eqz v9, :cond_1

    .line 64
    .line 65
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v9

    .line 69
    check-cast v9, Landroid/hardware/camera2/CameraDevice$StateCallback;

    .line 70
    .line 71
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    move-result v10

    .line 75
    if-eqz v10, :cond_0

    .line 76
    .line 77
    goto :goto_0

    .line 78
    :cond_0
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    goto :goto_0

    .line 82
    :cond_1
    iget-object v2, v2, Lb61;->d:Ljava/util/List;

    .line 83
    .line 84
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 85
    .line 86
    .line 87
    move-result-object v2

    .line 88
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 89
    .line 90
    .line 91
    move-result v8

    .line 92
    if-eqz v8, :cond_3

    .line 93
    .line 94
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v8

    .line 98
    check-cast v8, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    .line 99
    .line 100
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    move-result v9

    .line 104
    if-eqz v9, :cond_2

    .line 105
    .line 106
    goto :goto_1

    .line 107
    :cond_2
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    .line 109
    .line 110
    goto :goto_1

    .line 111
    :cond_3
    iget-object v2, v3, Lkj;->d:Ljava/util/List;

    .line 112
    .line 113
    invoke-virtual {v7, v2}, Ljj;->c(Ljava/util/Collection;)V

    .line 114
    .line 115
    .line 116
    iget-object v3, v3, Lkj;->b:Lhu0;

    .line 117
    .line 118
    :cond_4
    invoke-static {v3}, Lzr0;->q(Lio;)Lzr0;

    .line 119
    .line 120
    .line 121
    move-result-object v2

    .line 122
    iput-object v2, v7, Ljj;->Y:Ljava/lang/Object;

    .line 123
    .line 124
    instance-of v2, p0, Lkx0;

    .line 125
    .line 126
    const/4 v3, 0x5

    .line 127
    if-eqz v2, :cond_7

    .line 128
    .line 129
    sget-object v2, Llx0;->a:Landroid/util/Rational;

    .line 130
    .line 131
    const-class v2, Landroidx/camera/camera2/compat/quirk/PreviewPixelHDRnetQuirk;

    .line 132
    .line 133
    invoke-static {}, Llw;->a()Lrz0;

    .line 134
    .line 135
    .line 136
    move-result-object v8

    .line 137
    invoke-virtual {v8, v2}, Lrz0;->b(Ljava/lang/Class;)Lnz0;

    .line 138
    .line 139
    .line 140
    move-result-object v2

    .line 141
    check-cast v2, Landroidx/camera/camera2/compat/quirk/PreviewPixelHDRnetQuirk;

    .line 142
    .line 143
    if-nez v2, :cond_5

    .line 144
    .line 145
    goto :goto_2

    .line 146
    :cond_5
    sget-object v2, Llx0;->a:Landroid/util/Rational;

    .line 147
    .line 148
    new-instance v8, Landroid/util/Rational;

    .line 149
    .line 150
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    .line 151
    .line 152
    .line 153
    move-result v9

    .line 154
    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    .line 155
    .line 156
    .line 157
    move-result p1

    .line 158
    invoke-direct {v8, v9, p1}, Landroid/util/Rational;-><init>(II)V

    .line 159
    .line 160
    .line 161
    invoke-static {v2, v8}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 162
    .line 163
    .line 164
    move-result p1

    .line 165
    if-eqz p1, :cond_6

    .line 166
    .line 167
    goto :goto_2

    .line 168
    :cond_6
    invoke-static {}, Lzr0;->o()Lzr0;

    .line 169
    .line 170
    .line 171
    move-result-object p1

    .line 172
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->TONEMAP_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 173
    .line 174
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 175
    .line 176
    .line 177
    const/4 v8, 0x2

    .line 178
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 179
    .line 180
    .line 181
    move-result-object v8

    .line 182
    invoke-static {v2}, Lvw1;->a(Landroid/hardware/camera2/CaptureRequest$Key;)Lf7;

    .line 183
    .line 184
    .line 185
    move-result-object v2

    .line 186
    invoke-virtual {p1, v2, v8}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 187
    .line 188
    .line 189
    new-instance v2, Lzc;

    .line 190
    .line 191
    invoke-static {p1}, Lhu0;->a(Lio;)Lhu0;

    .line 192
    .line 193
    .line 194
    move-result-object p1

    .line 195
    invoke-direct {v2, v3, p1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 196
    .line 197
    .line 198
    invoke-virtual {v7, v2}, Ljj;->e(Lio;)V

    .line 199
    .line 200
    .line 201
    :cond_7
    :goto_2
    new-instance p1, Lzc;

    .line 202
    .line 203
    sget-object p1, Lzc;->Z:Lf7;

    .line 204
    .line 205
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 206
    .line 207
    .line 208
    move-result-object v2

    .line 209
    invoke-interface {p0, p1, v2}, Lio;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    .line 211
    .line 212
    move-result-object p1

    .line 213
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 214
    .line 215
    .line 216
    check-cast p1, Ljava/lang/Number;

    .line 217
    .line 218
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    .line 219
    .line 220
    .line 221
    move-result p1

    .line 222
    iput p1, v7, Ljj;->X:I

    .line 223
    .line 224
    sget-object p1, Lzc;->a0:Lf7;

    .line 225
    .line 226
    invoke-interface {p0, p1, v1}, Lio;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    .line 228
    .line 229
    move-result-object p1

    .line 230
    check-cast p1, Landroid/hardware/camera2/CameraDevice$StateCallback;

    .line 231
    .line 232
    if-eqz p1, :cond_9

    .line 233
    .line 234
    invoke-virtual {v6, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 235
    .line 236
    .line 237
    move-result v2

    .line 238
    if-eqz v2, :cond_8

    .line 239
    .line 240
    goto :goto_3

    .line 241
    :cond_8
    invoke-virtual {v6, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 242
    .line 243
    .line 244
    :cond_9
    :goto_3
    sget-object p1, Lzc;->b0:Lf7;

    .line 245
    .line 246
    invoke-interface {p0, p1, v1}, Lio;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    .line 248
    .line 249
    move-result-object p1

    .line 250
    check-cast p1, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    .line 251
    .line 252
    if-eqz p1, :cond_b

    .line 253
    .line 254
    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 255
    .line 256
    .line 257
    move-result v2

    .line 258
    if-eqz v2, :cond_a

    .line 259
    .line 260
    goto :goto_4

    .line 261
    :cond_a
    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 262
    .line 263
    .line 264
    :cond_b
    :goto_4
    sget-object p1, Lzc;->c0:Lf7;

    .line 265
    .line 266
    invoke-interface {p0, p1, v1}, Lio;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    .line 268
    .line 269
    move-result-object p1

    .line 270
    check-cast p1, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    .line 271
    .line 272
    if-eqz p1, :cond_c

    .line 273
    .line 274
    new-instance v2, Lli;

    .line 275
    .line 276
    invoke-direct {v2, p1}, Lli;-><init>(Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)V

    .line 277
    .line 278
    .line 279
    invoke-virtual {v7, v2}, Ljj;->d(Lqd;)V

    .line 280
    .line 281
    .line 282
    iget-object p1, v0, Lu51;->e:Ljava/util/ArrayList;

    .line 283
    .line 284
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 285
    .line 286
    .line 287
    move-result v4

    .line 288
    if-nez v4, :cond_c

    .line 289
    .line 290
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 291
    .line 292
    .line 293
    :cond_c
    invoke-interface {p0}, Lbk1;->u()I

    .line 294
    .line 295
    .line 296
    move-result p1

    .line 297
    if-eqz p1, :cond_d

    .line 298
    .line 299
    if-eqz p1, :cond_d

    .line 300
    .line 301
    sget-object v2, Lbk1;->P:Lf7;

    .line 302
    .line 303
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 304
    .line 305
    .line 306
    move-result-object p1

    .line 307
    iget-object v4, v7, Ljj;->Y:Ljava/lang/Object;

    .line 308
    .line 309
    check-cast v4, Lzr0;

    .line 310
    .line 311
    invoke-virtual {v4, v2, p1}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 312
    .line 313
    .line 314
    :cond_d
    invoke-interface {p0}, Lbk1;->l()I

    .line 315
    .line 316
    .line 317
    move-result p1

    .line 318
    if-eqz p1, :cond_e

    .line 319
    .line 320
    if-eqz p1, :cond_e

    .line 321
    .line 322
    sget-object v2, Lbk1;->Q:Lf7;

    .line 323
    .line 324
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 325
    .line 326
    .line 327
    move-result-object p1

    .line 328
    iget-object v4, v7, Ljj;->Y:Ljava/lang/Object;

    .line 329
    .line 330
    check-cast v4, Lzr0;

    .line 331
    .line 332
    invoke-virtual {v4, v2, p1}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 333
    .line 334
    .line 335
    :cond_e
    invoke-static {}, Lzr0;->o()Lzr0;

    .line 336
    .line 337
    .line 338
    move-result-object p1

    .line 339
    sget-object v2, Lzc;->f0:Lf7;

    .line 340
    .line 341
    invoke-interface {p0, v2, v1}, Lio;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 342
    .line 343
    .line 344
    move-result-object v4

    .line 345
    check-cast v4, Ljava/lang/String;

    .line 346
    .line 347
    if-eqz v4, :cond_f

    .line 348
    .line 349
    invoke-virtual {p1, v2, v4}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 350
    .line 351
    .line 352
    :cond_f
    sget-object v2, Lzc;->d0:Lf7;

    .line 353
    .line 354
    invoke-interface {p0, v2, v1}, Lio;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 355
    .line 356
    .line 357
    move-result-object v1

    .line 358
    check-cast v1, Ljava/lang/Long;

    .line 359
    .line 360
    if-eqz v1, :cond_10

    .line 361
    .line 362
    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    .line 363
    .line 364
    .line 365
    move-result-wide v4

    .line 366
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 367
    .line 368
    .line 369
    move-result-object v1

    .line 370
    invoke-virtual {p1, v2, v1}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 371
    .line 372
    .line 373
    :cond_10
    invoke-virtual {v7, p1}, Ljj;->e(Lio;)V

    .line 374
    .line 375
    .line 376
    new-instance p1, Lyc0;

    .line 377
    .line 378
    invoke-direct {p1, v3}, Lyc0;-><init>(I)V

    .line 379
    .line 380
    .line 381
    new-instance v1, Lwj;

    .line 382
    .line 383
    const/4 v2, 0x0

    .line 384
    invoke-direct {v1, v2, p1, p0}, Lwj;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 385
    .line 386
    .line 387
    invoke-interface {p0, v1}, Lio;->i(Lwj;)V

    .line 388
    .line 389
    .line 390
    new-instance p0, Lmr1;

    .line 391
    .line 392
    iget-object p1, p1, Lyc0;->W:Ljava/lang/Object;

    .line 393
    .line 394
    check-cast p1, Lzr0;

    .line 395
    .line 396
    invoke-static {p1}, Lhu0;->a(Lio;)Lhu0;

    .line 397
    .line 398
    .line 399
    move-result-object p1

    .line 400
    invoke-direct {p0, v3, p1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 401
    .line 402
    .line 403
    invoke-virtual {v7, p0}, Ljj;->e(Lio;)V

    .line 404
    .line 405
    .line 406
    return-object v0

    .line 407
    :cond_11
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 408
    .line 409
    .line 410
    move-result-object p1

    .line 411
    sget-object v0, Ljf1;->A:Lf7;

    .line 412
    .line 413
    invoke-interface {p0, v0, p1}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 414
    .line 415
    .line 416
    move-result-object p0

    .line 417
    check-cast p0, Ljava/lang/String;

    .line 418
    .line 419
    const-string p1, "Implementation is missing option unpacker for "

    .line 420
    .line 421
    invoke-static {p1, p0}, Lb5;->x(Ljava/lang/String;Ljava/lang/Object;)V

    .line 422
    .line 423
    .line 424
    return-object v1
.end method


# virtual methods
.method public final a(Lio;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lu51;->b:Ljj;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Ljj;->e(Lio;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final b(Lnv;Lay;I)V
    .locals 1

    .line 1
    invoke-static {p1}, Lf8;->a(Lnv;)Le8;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz p2, :cond_0

    .line 6
    .line 7
    iput-object p2, v0, Le8;->Z:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object p2

    .line 13
    iput-object p2, v0, Le8;->X:Ljava/lang/Object;

    .line 14
    .line 15
    invoke-virtual {v0}, Le8;->b()Lf8;

    .line 16
    .line 17
    .line 18
    move-result-object p2

    .line 19
    iget-object p3, p0, Lu51;->a:Ljava/util/LinkedHashSet;

    .line 20
    .line 21
    invoke-interface {p3, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    iget-object p0, p0, Lu51;->b:Ljj;

    .line 25
    .line 26
    iget-object p0, p0, Ljj;->W:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast p0, Ljava/util/HashSet;

    .line 29
    .line 30
    invoke-virtual {p0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    return-void

    .line 34
    :cond_0
    const-string p0, "Null dynamicRange"

    .line 35
    .line 36
    invoke-static {p0}, Lox0;->e(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    return-void
.end method

.method public final c()Lb61;
    .locals 10

    .line 1
    new-instance v0, Lb61;

    .line 2
    .line 3
    new-instance v1, Ljava/util/ArrayList;

    .line 4
    .line 5
    iget-object v2, p0, Lu51;->a:Ljava/util/LinkedHashSet;

    .line 6
    .line 7
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 8
    .line 9
    .line 10
    new-instance v2, Ljava/util/ArrayList;

    .line 11
    .line 12
    iget-object v3, p0, Lu51;->c:Ljava/util/ArrayList;

    .line 13
    .line 14
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 15
    .line 16
    .line 17
    new-instance v3, Ljava/util/ArrayList;

    .line 18
    .line 19
    iget-object v4, p0, Lu51;->d:Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 22
    .line 23
    .line 24
    new-instance v4, Ljava/util/ArrayList;

    .line 25
    .line 26
    iget-object v5, p0, Lu51;->e:Ljava/util/ArrayList;

    .line 27
    .line 28
    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 29
    .line 30
    .line 31
    iget-object v5, p0, Lu51;->b:Ljj;

    .line 32
    .line 33
    invoke-virtual {v5}, Ljj;->f()Lkj;

    .line 34
    .line 35
    .line 36
    move-result-object v5

    .line 37
    iget-object v6, p0, Lu51;->f:Lw51;

    .line 38
    .line 39
    iget-object v7, p0, Lu51;->g:Landroid/hardware/camera2/params/InputConfiguration;

    .line 40
    .line 41
    iget v8, p0, Lu51;->h:I

    .line 42
    .line 43
    iget-object v9, p0, Lu51;->i:Lf8;

    .line 44
    .line 45
    invoke-direct/range {v0 .. v9}, Lb61;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Lkj;Lx51;Landroid/hardware/camera2/params/InputConfiguration;ILf8;)V

    .line 46
    .line 47
    .line 48
    return-object v0
.end method
