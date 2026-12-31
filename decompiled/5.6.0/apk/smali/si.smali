.class public final Lsi;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lek1;


# instance fields
.field public final b:Lfx;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    sget-object v0, Lfx;->g:Lmo2;

    .line 8
    .line 9
    invoke-virtual {v0, p1}, Lmo2;->i(Landroid/content/Context;)Lfx;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    iput-object v0, p0, Lsi;->b:Lfx;

    .line 14
    .line 15
    instance-of p0, p1, Landroid/app/Application;

    .line 16
    .line 17
    const-string v0, "CXCP"

    .line 18
    .line 19
    if-eqz p0, :cond_0

    .line 20
    .line 21
    invoke-static {}, Lnf2;->g()Z

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    if-eqz p0, :cond_0

    .line 26
    .line 27
    new-instance p0, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    const-string v1, "The provided context ("

    .line 30
    .line 31
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    const-string p1, ") is application scoped and will be used to infer the default display for computing the default preview size, orientation, and default aspect ratio for UseCase outputs."

    .line 38
    .line 39
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    .line 48
    .line 49
    :cond_0
    invoke-static {v0}, Lnf2;->e(Ljava/lang/String;)Z

    .line 50
    .line 51
    .line 52
    move-result p0

    .line 53
    if-eqz p0, :cond_1

    .line 54
    .line 55
    const-string p0, "Created UseCaseConfigurationMap"

    .line 56
    .line 57
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    .line 59
    .line 60
    :cond_1
    return-void
.end method


# virtual methods
.method public final a(Ldk1;I)Lio;
    .locals 31

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    const-string v1, "CXCP"

    .line 7
    .line 8
    invoke-static {v1}, Lnf2;->e(Ljava/lang/String;)Z

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    if-eqz v2, :cond_0

    .line 13
    .line 14
    new-instance v2, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    const-string v3, "Creating config for "

    .line 17
    .line 18
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    .line 30
    .line 31
    :cond_0
    invoke-static {}, Lzr0;->o()Lzr0;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    new-instance v2, Ljava/util/LinkedHashSet;

    .line 36
    .line 37
    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 38
    .line 39
    .line 40
    new-instance v3, Ljava/util/HashSet;

    .line 41
    .line 42
    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 43
    .line 44
    .line 45
    invoke-static {}, Lzr0;->o()Lzr0;

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    new-instance v5, Ljava/util/ArrayList;

    .line 50
    .line 51
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 52
    .line 53
    .line 54
    invoke-static {}, Lcs0;->a()Lcs0;

    .line 55
    .line 56
    .line 57
    move-result-object v6

    .line 58
    new-instance v7, Ljava/util/ArrayList;

    .line 59
    .line 60
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 61
    .line 62
    .line 63
    new-instance v8, Ljava/util/ArrayList;

    .line 64
    .line 65
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 66
    .line 67
    .line 68
    new-instance v9, Ljava/util/ArrayList;

    .line 69
    .line 70
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 71
    .line 72
    .line 73
    sget-object v10, Lqi;->a:[I

    .line 74
    .line 75
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    .line 76
    .line 77
    .line 78
    move-result v11

    .line 79
    aget v11, v10, v11

    .line 80
    .line 81
    const/4 v12, 0x0

    .line 82
    const-class v14, Landroidx/camera/camera2/compat/quirk/PreviewUnderExposureQuirk;

    .line 83
    .line 84
    packed-switch v11, :pswitch_data_0

    .line 85
    .line 86
    .line 87
    invoke-static {}, Lb5;->m()V

    .line 88
    .line 89
    .line 90
    return-object v12

    .line 91
    :pswitch_0
    invoke-static {}, Llw;->a()Lrz0;

    .line 92
    .line 93
    .line 94
    move-result-object v11

    .line 95
    invoke-virtual {v11, v14}, Lrz0;->b(Ljava/lang/Class;)Lnz0;

    .line 96
    .line 97
    .line 98
    move-result-object v11

    .line 99
    if-eqz v11, :cond_1

    .line 100
    .line 101
    const/4 v11, 0x1

    .line 102
    goto :goto_0

    .line 103
    :cond_1
    const/4 v11, 0x3

    .line 104
    :goto_0
    move/from16 v19, v11

    .line 105
    .line 106
    goto :goto_1

    .line 107
    :pswitch_1
    const/16 v19, 0x1

    .line 108
    .line 109
    :goto_1
    sget-object v11, Lbk1;->D:Lf7;

    .line 110
    .line 111
    new-instance v22, Lb61;

    .line 112
    .line 113
    move-object/from16 v30, v12

    .line 114
    .line 115
    new-instance v12, Ljava/util/ArrayList;

    .line 116
    .line 117
    invoke-direct {v12, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 118
    .line 119
    .line 120
    new-instance v2, Ljava/util/ArrayList;

    .line 121
    .line 122
    invoke-direct {v2, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 123
    .line 124
    .line 125
    new-instance v7, Ljava/util/ArrayList;

    .line 126
    .line 127
    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 128
    .line 129
    .line 130
    new-instance v8, Ljava/util/ArrayList;

    .line 131
    .line 132
    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 133
    .line 134
    .line 135
    new-instance v16, Lkj;

    .line 136
    .line 137
    new-instance v9, Ljava/util/ArrayList;

    .line 138
    .line 139
    invoke-direct {v9, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 140
    .line 141
    .line 142
    invoke-static {v4}, Lhu0;->a(Lio;)Lhu0;

    .line 143
    .line 144
    .line 145
    move-result-object v18

    .line 146
    new-instance v3, Ljava/util/ArrayList;

    .line 147
    .line 148
    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 149
    .line 150
    .line 151
    sget-object v4, Lgf1;->b:Lgf1;

    .line 152
    .line 153
    new-instance v4, Landroid/util/ArrayMap;

    .line 154
    .line 155
    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    .line 156
    .line 157
    .line 158
    iget-object v5, v6, Lgf1;->a:Landroid/util/ArrayMap;

    .line 159
    .line 160
    invoke-virtual {v5}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 161
    .line 162
    .line 163
    move-result-object v6

    .line 164
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 165
    .line 166
    .line 167
    move-result-object v6

    .line 168
    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 169
    .line 170
    .line 171
    move-result v17

    .line 172
    if-eqz v17, :cond_2

    .line 173
    .line 174
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 175
    .line 176
    .line 177
    move-result-object v17

    .line 178
    move-object/from16 v13, v17

    .line 179
    .line 180
    check-cast v13, Ljava/lang/String;

    .line 181
    .line 182
    invoke-virtual {v5, v13}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    .line 184
    .line 185
    move-result-object v15

    .line 186
    invoke-virtual {v4, v13, v15}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    .line 188
    .line 189
    goto :goto_2

    .line 190
    :cond_2
    new-instance v5, Lgf1;

    .line 191
    .line 192
    invoke-direct {v5, v4}, Lgf1;-><init>(Landroid/util/ArrayMap;)V

    .line 193
    .line 194
    .line 195
    move-object/from16 v20, v3

    .line 196
    .line 197
    move-object/from16 v21, v5

    .line 198
    .line 199
    move-object/from16 v17, v9

    .line 200
    .line 201
    invoke-direct/range {v16 .. v21}, Lkj;-><init>(Ljava/util/ArrayList;Lhu0;ILjava/util/ArrayList;Lgf1;)V

    .line 202
    .line 203
    .line 204
    const/16 v26, 0x0

    .line 205
    .line 206
    const/16 v27, 0x0

    .line 207
    .line 208
    const/16 v28, 0x0

    .line 209
    .line 210
    const/16 v29, 0x0

    .line 211
    .line 212
    move-object/from16 v23, v7

    .line 213
    .line 214
    move-object/from16 v24, v8

    .line 215
    .line 216
    move-object/from16 v21, v12

    .line 217
    .line 218
    move-object/from16 v25, v16

    .line 219
    .line 220
    move-object/from16 v20, v22

    .line 221
    .line 222
    move-object/from16 v22, v2

    .line 223
    .line 224
    invoke-direct/range {v20 .. v29}, Lb61;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Lkj;Lx51;Landroid/hardware/camera2/params/InputConfiguration;ILf8;)V

    .line 225
    .line 226
    .line 227
    move-object/from16 v2, v20

    .line 228
    .line 229
    invoke-virtual {v1, v11, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 230
    .line 231
    .line 232
    new-instance v2, Ljava/util/HashSet;

    .line 233
    .line 234
    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 235
    .line 236
    .line 237
    invoke-static {}, Lzr0;->o()Lzr0;

    .line 238
    .line 239
    .line 240
    move-result-object v3

    .line 241
    new-instance v4, Ljava/util/ArrayList;

    .line 242
    .line 243
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 244
    .line 245
    .line 246
    invoke-static {}, Lcs0;->a()Lcs0;

    .line 247
    .line 248
    .line 249
    move-result-object v5

    .line 250
    iget-object v5, v5, Lgf1;->a:Landroid/util/ArrayMap;

    .line 251
    .line 252
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    .line 253
    .line 254
    .line 255
    move-result v6

    .line 256
    aget v6, v10, v6

    .line 257
    .line 258
    packed-switch v6, :pswitch_data_1

    .line 259
    .line 260
    .line 261
    invoke-static {}, Lb5;->m()V

    .line 262
    .line 263
    .line 264
    return-object v30

    .line 265
    :pswitch_2
    invoke-static {}, Llw;->a()Lrz0;

    .line 266
    .line 267
    .line 268
    move-result-object v6

    .line 269
    invoke-virtual {v6, v14}, Lrz0;->b(Ljava/lang/Class;)Lnz0;

    .line 270
    .line 271
    .line 272
    move-result-object v6

    .line 273
    if-eqz v6, :cond_3

    .line 274
    .line 275
    const/4 v13, 0x1

    .line 276
    goto :goto_3

    .line 277
    :cond_3
    const/4 v13, 0x3

    .line 278
    :goto_3
    move v9, v13

    .line 279
    goto :goto_4

    .line 280
    :pswitch_3
    const/4 v9, 0x1

    .line 281
    goto :goto_4

    .line 282
    :pswitch_4
    const/4 v6, 0x2

    .line 283
    move/from16 v7, p2

    .line 284
    .line 285
    if-ne v7, v6, :cond_4

    .line 286
    .line 287
    const/4 v6, 0x5

    .line 288
    :cond_4
    move v13, v6

    .line 289
    goto :goto_3

    .line 290
    :goto_4
    sget-object v12, Lbk1;->E:Lf7;

    .line 291
    .line 292
    new-instance v6, Lkj;

    .line 293
    .line 294
    new-instance v7, Ljava/util/ArrayList;

    .line 295
    .line 296
    invoke-direct {v7, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 297
    .line 298
    .line 299
    invoke-static {v3}, Lhu0;->a(Lio;)Lhu0;

    .line 300
    .line 301
    .line 302
    move-result-object v8

    .line 303
    new-instance v10, Ljava/util/ArrayList;

    .line 304
    .line 305
    invoke-direct {v10, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 306
    .line 307
    .line 308
    sget-object v2, Lgf1;->b:Lgf1;

    .line 309
    .line 310
    new-instance v2, Landroid/util/ArrayMap;

    .line 311
    .line 312
    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    .line 313
    .line 314
    .line 315
    invoke-virtual {v5}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 316
    .line 317
    .line 318
    move-result-object v3

    .line 319
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 320
    .line 321
    .line 322
    move-result-object v3

    .line 323
    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 324
    .line 325
    .line 326
    move-result v4

    .line 327
    if-eqz v4, :cond_5

    .line 328
    .line 329
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 330
    .line 331
    .line 332
    move-result-object v4

    .line 333
    check-cast v4, Ljava/lang/String;

    .line 334
    .line 335
    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 336
    .line 337
    .line 338
    move-result-object v11

    .line 339
    invoke-virtual {v2, v4, v11}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    .line 341
    .line 342
    goto :goto_5

    .line 343
    :cond_5
    new-instance v11, Lgf1;

    .line 344
    .line 345
    invoke-direct {v11, v2}, Lgf1;-><init>(Landroid/util/ArrayMap;)V

    .line 346
    .line 347
    .line 348
    invoke-direct/range {v6 .. v11}, Lkj;-><init>(Ljava/util/ArrayList;Lhu0;ILjava/util/ArrayList;Lgf1;)V

    .line 349
    .line 350
    .line 351
    invoke-virtual {v1, v12, v6}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 352
    .line 353
    .line 354
    sget-object v2, Lbk1;->G:Lf7;

    .line 355
    .line 356
    sget-object v3, Ldk1;->IMAGE_CAPTURE:Ldk1;

    .line 357
    .line 358
    if-ne v0, v3, :cond_6

    .line 359
    .line 360
    sget-object v3, Lpi;->b:Lpi;

    .line 361
    .line 362
    goto :goto_6

    .line 363
    :cond_6
    sget-object v3, Lni;->a:Lni;

    .line 364
    .line 365
    :goto_6
    invoke-virtual {v1, v2, v3}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 366
    .line 367
    .line 368
    sget-object v2, Lbk1;->F:Lf7;

    .line 369
    .line 370
    sget-object v3, Loi;->a:Loi;

    .line 371
    .line 372
    invoke-virtual {v1, v2, v3}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 373
    .line 374
    .line 375
    sget-object v2, Ldk1;->PREVIEW:Ldk1;

    .line 376
    .line 377
    move-object/from16 v3, p0

    .line 378
    .line 379
    iget-object v3, v3, Lsi;->b:Lfx;

    .line 380
    .line 381
    if-ne v0, v2, :cond_7

    .line 382
    .line 383
    invoke-virtual {v3}, Lfx;->c()Landroid/util/Size;

    .line 384
    .line 385
    .line 386
    move-result-object v0

    .line 387
    sget-object v2, Ltf0;->u:Lf7;

    .line 388
    .line 389
    invoke-virtual {v1, v2, v0}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 390
    .line 391
    .line 392
    :cond_7
    sget-object v0, Ltf0;->p:Lf7;

    .line 393
    .line 394
    sget-object v2, Lfx;->g:Lmo2;

    .line 395
    .line 396
    const/4 v2, 0x1

    .line 397
    invoke-virtual {v3, v2}, Lfx;->b(Z)Landroid/view/Display;

    .line 398
    .line 399
    .line 400
    move-result-object v2

    .line 401
    invoke-virtual {v2}, Landroid/view/Display;->getRotation()I

    .line 402
    .line 403
    .line 404
    move-result v2

    .line 405
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 406
    .line 407
    .line 408
    move-result-object v2

    .line 409
    invoke-virtual {v1, v0, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 410
    .line 411
    .line 412
    invoke-static {v1}, Lhu0;->a(Lio;)Lhu0;

    .line 413
    .line 414
    .line 415
    move-result-object v0

    .line 416
    return-object v0

    .line 417
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch

    .line 418
    .line 419
    .line 420
    .line 421
    .line 422
    .line 423
    .line 424
    .line 425
    .line 426
    .line 427
    .line 428
    .line 429
    .line 430
    .line 431
    .line 432
    .line 433
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method
