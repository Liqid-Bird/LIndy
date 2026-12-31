.class public abstract Lls0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public a:Lx0;

.field public b:Z


# virtual methods
.method public final a()V
    .locals 15

    .line 1
    iget-object v0, p0, Lls0;->a:Lx0;

    .line 2
    .line 3
    if-eqz v0, :cond_16

    .line 4
    .line 5
    iget-boolean v1, p0, Lls0;->b:Z

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_0

    .line 9
    .line 10
    invoke-virtual {v0, p0, v2}, Lx0;->l(Lls0;Ljs0;)V

    .line 11
    .line 12
    .line 13
    :cond_0
    iget-object v1, v0, Lx0;->X:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v1, Lms0;

    .line 16
    .line 17
    iget-object v0, v0, Lx0;->W:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v0, Lrt0;

    .line 20
    .line 21
    iget-object v3, v1, Lms0;->h:Lls0;

    .line 22
    .line 23
    invoke-virtual {p0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v3

    .line 27
    const/4 v4, 0x0

    .line 28
    if-eqz v3, :cond_15

    .line 29
    .line 30
    iget v3, v1, Lms0;->g:I

    .line 31
    .line 32
    const/4 v5, -0x1

    .line 33
    if-eq v5, v3, :cond_1

    .line 34
    .line 35
    goto/16 :goto_7

    .line 36
    .line 37
    :cond_1
    iget-object v3, v1, Lms0;->f:Lot0;

    .line 38
    .line 39
    if-nez v3, :cond_2

    .line 40
    .line 41
    invoke-virtual {v1, v5}, Lms0;->c(I)Lot0;

    .line 42
    .line 43
    .line 44
    move-result-object v3

    .line 45
    :cond_2
    iput-object v2, v1, Lms0;->f:Lot0;

    .line 46
    .line 47
    iput v4, v1, Lms0;->g:I

    .line 48
    .line 49
    iput-object v2, v1, Lms0;->h:Lls0;

    .line 50
    .line 51
    if-nez v3, :cond_3

    .line 52
    .line 53
    iget-object v0, v0, Lrt0;->V:Ljava/lang/Object;

    .line 54
    .line 55
    check-cast v0, Lut0;

    .line 56
    .line 57
    iget-object v0, v0, Lut0;->a:Ljava/lang/Runnable;

    .line 58
    .line 59
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 60
    .line 61
    .line 62
    goto/16 :goto_6

    .line 63
    .line 64
    :cond_3
    iget-object v0, v3, Lot0;->d:Lc80;

    .line 65
    .line 66
    iget-object v0, v0, Lc80;->d:Ljava/lang/Object;

    .line 67
    .line 68
    check-cast v0, Lk80;

    .line 69
    .line 70
    const/4 v3, 0x3

    .line 71
    invoke-static {v3}, Lk80;->I(I)Z

    .line 72
    .line 73
    .line 74
    move-result v5

    .line 75
    const-string v6, "FragmentManager"

    .line 76
    .line 77
    if-eqz v5, :cond_4

    .line 78
    .line 79
    new-instance v5, Ljava/lang/StringBuilder;

    .line 80
    .line 81
    const-string v7, "handleOnBackPressed. PREDICTIVE_BACK = true fragment manager "

    .line 82
    .line 83
    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v5

    .line 93
    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    .line 95
    .line 96
    :cond_4
    iget-object v5, v0, Lk80;->i:Lc80;

    .line 97
    .line 98
    iget-object v7, v0, Lk80;->m:Ljava/util/ArrayList;

    .line 99
    .line 100
    const/4 v8, 0x1

    .line 101
    invoke-virtual {v0, v8}, Lk80;->z(Z)Z

    .line 102
    .line 103
    .line 104
    iget-object v9, v0, Lk80;->h:Lt8;

    .line 105
    .line 106
    if-eqz v9, :cond_10

    .line 107
    .line 108
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    .line 109
    .line 110
    .line 111
    move-result v9

    .line 112
    if-nez v9, :cond_7

    .line 113
    .line 114
    new-instance v9, Ljava/util/LinkedHashSet;

    .line 115
    .line 116
    iget-object v10, v0, Lk80;->h:Lt8;

    .line 117
    .line 118
    invoke-static {v10}, Lk80;->D(Lt8;)Ljava/util/HashSet;

    .line 119
    .line 120
    .line 121
    move-result-object v10

    .line 122
    invoke-direct {v9, v10}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 126
    .line 127
    .line 128
    move-result v10

    .line 129
    move v11, v4

    .line 130
    :goto_0
    if-ge v11, v10, :cond_7

    .line 131
    .line 132
    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object v12

    .line 136
    add-int/lit8 v11, v11, 0x1

    .line 137
    .line 138
    if-nez v12, :cond_6

    .line 139
    .line 140
    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 141
    .line 142
    .line 143
    move-result-object v12

    .line 144
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    .line 145
    .line 146
    .line 147
    move-result v13

    .line 148
    if-nez v13, :cond_5

    .line 149
    .line 150
    goto :goto_0

    .line 151
    :cond_5
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 152
    .line 153
    .line 154
    move-result-object p0

    .line 155
    check-cast p0, Lw70;

    .line 156
    .line 157
    throw v2

    .line 158
    :cond_6
    invoke-static {}, Lox0;->a()V

    .line 159
    .line 160
    .line 161
    return-void

    .line 162
    :cond_7
    iget-object v7, v0, Lk80;->h:Lt8;

    .line 163
    .line 164
    iget-object v7, v7, Lt8;->a:Ljava/util/ArrayList;

    .line 165
    .line 166
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 167
    .line 168
    .line 169
    move-result v9

    .line 170
    move v10, v4

    .line 171
    :cond_8
    :goto_1
    if-ge v10, v9, :cond_9

    .line 172
    .line 173
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-result-object v11

    .line 177
    add-int/lit8 v10, v10, 0x1

    .line 178
    .line 179
    check-cast v11, Lv80;

    .line 180
    .line 181
    iget-object v11, v11, Lv80;->b:Lw70;

    .line 182
    .line 183
    if-eqz v11, :cond_8

    .line 184
    .line 185
    iput-boolean v4, v11, Lw70;->h0:Z

    .line 186
    .line 187
    goto :goto_1

    .line 188
    :cond_9
    new-instance v7, Ljava/util/ArrayList;

    .line 189
    .line 190
    iget-object v9, v0, Lk80;->h:Lt8;

    .line 191
    .line 192
    invoke-static {v9}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 193
    .line 194
    .line 195
    move-result-object v9

    .line 196
    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 197
    .line 198
    .line 199
    invoke-virtual {v0, v7, v4, v8}, Lk80;->f(Ljava/util/ArrayList;II)Ljava/util/HashSet;

    .line 200
    .line 201
    .line 202
    move-result-object v7

    .line 203
    invoke-virtual {v7}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 204
    .line 205
    .line 206
    move-result-object v7

    .line 207
    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 208
    .line 209
    .line 210
    move-result v8

    .line 211
    if-eqz v8, :cond_f

    .line 212
    .line 213
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 214
    .line 215
    .line 216
    move-result-object v8

    .line 217
    check-cast v8, Lgv;

    .line 218
    .line 219
    iget-object v9, v8, Lgv;->c:Ljava/util/ArrayList;

    .line 220
    .line 221
    invoke-static {v3}, Lk80;->I(I)Z

    .line 222
    .line 223
    .line 224
    move-result v10

    .line 225
    if-eqz v10, :cond_a

    .line 226
    .line 227
    const-string v10, "SpecialEffectsController: Completing Back "

    .line 228
    .line 229
    invoke-static {v6, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    .line 231
    .line 232
    :cond_a
    invoke-virtual {v8, v9}, Lgv;->e(Ljava/util/ArrayList;)V

    .line 233
    .line 234
    .line 235
    new-instance v10, Ljava/util/ArrayList;

    .line 236
    .line 237
    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 238
    .line 239
    .line 240
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 241
    .line 242
    .line 243
    move-result v11

    .line 244
    move v12, v4

    .line 245
    :goto_3
    if-ge v12, v11, :cond_b

    .line 246
    .line 247
    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 248
    .line 249
    .line 250
    move-result-object v13

    .line 251
    add-int/lit8 v12, v12, 0x1

    .line 252
    .line 253
    check-cast v13, Leb1;

    .line 254
    .line 255
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 256
    .line 257
    .line 258
    invoke-static {v2, v10}, Llm;->h(Ljava/lang/Iterable;Ljava/util/AbstractCollection;)V

    .line 259
    .line 260
    .line 261
    goto :goto_3

    .line 262
    :cond_b
    invoke-static {v10}, Lfm;->E(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 263
    .line 264
    .line 265
    move-result-object v10

    .line 266
    invoke-static {v10}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 267
    .line 268
    .line 269
    move-result-object v10

    .line 270
    invoke-interface {v10}, Ljava/util/List;->size()I

    .line 271
    .line 272
    .line 273
    move-result v11

    .line 274
    move v12, v4

    .line 275
    :goto_4
    if-ge v12, v11, :cond_c

    .line 276
    .line 277
    invoke-interface {v10, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 278
    .line 279
    .line 280
    move-result-object v13

    .line 281
    check-cast v13, Lcb1;

    .line 282
    .line 283
    iget-object v14, v8, Lgv;->a:Landroid/view/ViewGroup;

    .line 284
    .line 285
    invoke-virtual {v13, v14}, Lcb1;->a(Landroid/view/ViewGroup;)V

    .line 286
    .line 287
    .line 288
    add-int/lit8 v12, v12, 0x1

    .line 289
    .line 290
    goto :goto_4

    .line 291
    :cond_c
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 292
    .line 293
    .line 294
    move-result v8

    .line 295
    move v10, v4

    .line 296
    :goto_5
    if-ge v10, v8, :cond_d

    .line 297
    .line 298
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 299
    .line 300
    .line 301
    move-result-object v11

    .line 302
    check-cast v11, Leb1;

    .line 303
    .line 304
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 305
    .line 306
    .line 307
    add-int/lit8 v10, v10, 0x1

    .line 308
    .line 309
    goto :goto_5

    .line 310
    :cond_d
    invoke-static {v9}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 311
    .line 312
    .line 313
    move-result-object v8

    .line 314
    invoke-interface {v8}, Ljava/util/List;->size()I

    .line 315
    .line 316
    .line 317
    move-result v9

    .line 318
    if-gtz v9, :cond_e

    .line 319
    .line 320
    goto :goto_2

    .line 321
    :cond_e
    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 322
    .line 323
    .line 324
    move-result-object p0

    .line 325
    check-cast p0, Leb1;

    .line 326
    .line 327
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 328
    .line 329
    .line 330
    throw v2

    .line 331
    :cond_f
    iput-object v2, v0, Lk80;->h:Lt8;

    .line 332
    .line 333
    invoke-virtual {v0}, Lk80;->d0()V

    .line 334
    .line 335
    .line 336
    invoke-static {v3}, Lk80;->I(I)Z

    .line 337
    .line 338
    .line 339
    move-result v3

    .line 340
    if-eqz v3, :cond_14

    .line 341
    .line 342
    const-string v3, "Op is being set to null"

    .line 343
    .line 344
    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    .line 346
    .line 347
    new-instance v3, Ljava/lang/StringBuilder;

    .line 348
    .line 349
    const-string v7, "OnBackPressedCallback enabled="

    .line 350
    .line 351
    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 352
    .line 353
    .line 354
    iget-boolean v5, v5, Lc80;->a:Z

    .line 355
    .line 356
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 357
    .line 358
    .line 359
    const-string v5, " for  FragmentManager "

    .line 360
    .line 361
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 362
    .line 363
    .line 364
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 365
    .line 366
    .line 367
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 368
    .line 369
    .line 370
    move-result-object v0

    .line 371
    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    .line 373
    .line 374
    goto :goto_6

    .line 375
    :cond_10
    iget-boolean v5, v5, Lc80;->a:Z

    .line 376
    .line 377
    if-eqz v5, :cond_12

    .line 378
    .line 379
    invoke-static {v3}, Lk80;->I(I)Z

    .line 380
    .line 381
    .line 382
    move-result v3

    .line 383
    if-eqz v3, :cond_11

    .line 384
    .line 385
    const-string v3, "Calling popBackStackImmediate via onBackPressed callback"

    .line 386
    .line 387
    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 388
    .line 389
    .line 390
    :cond_11
    invoke-virtual {v0}, Lk80;->P()Z

    .line 391
    .line 392
    .line 393
    goto :goto_6

    .line 394
    :cond_12
    invoke-static {v3}, Lk80;->I(I)Z

    .line 395
    .line 396
    .line 397
    move-result v3

    .line 398
    if-eqz v3, :cond_13

    .line 399
    .line 400
    const-string v3, "Calling onBackPressed via onBackPressed callback"

    .line 401
    .line 402
    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    .line 404
    .line 405
    :cond_13
    iget-object v0, v0, Lk80;->g:Lut0;

    .line 406
    .line 407
    invoke-virtual {v0}, Lut0;->a()Lst0;

    .line 408
    .line 409
    .line 410
    move-result-object v0

    .line 411
    invoke-virtual {v0}, Lls0;->a()V

    .line 412
    .line 413
    .line 414
    :cond_14
    :goto_6
    iget-object v0, v1, Lms0;->a:Ltb1;

    .line 415
    .line 416
    sget-object v1, Lns0;->a:Lns0;

    .line 417
    .line 418
    invoke-virtual {v0, v2, v1}, Ltb1;->k(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 419
    .line 420
    .line 421
    :cond_15
    :goto_7
    iput-boolean v4, p0, Lls0;->b:Z

    .line 422
    .line 423
    return-void

    .line 424
    :cond_16
    const-string p0, "This input is not added to any dispatcher."

    .line 425
    .line 426
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 427
    .line 428
    .line 429
    return-void
.end method

.method public b(Z)V
    .locals 0

    .line 1
    return-void
.end method
