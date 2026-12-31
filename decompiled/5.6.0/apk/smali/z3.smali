.class public abstract Lz3;
.super Landroid/widget/AutoCompleteTextView;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final b0:[I


# instance fields
.field public final V:La4;

.field public final W:Lj4;

.field public final a0:Lmr1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const v0, 0x1010176

    .line 2
    .line 3
    .line 4
    filled-new-array {v0}, [I

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    sput-object v0, Lz3;->b0:[I

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 27

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p2

    .line 4
    .line 5
    sget-object v6, Lwz0;->b:[I

    .line 6
    .line 7
    sget-object v1, Lvg1;->a:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    instance-of v1, v1, Lwg1;

    .line 14
    .line 15
    if-nez v1, :cond_0

    .line 16
    .line 17
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 18
    .line 19
    .line 20
    sget v1, Ldl1;->a:I

    .line 21
    .line 22
    :cond_0
    const v5, 0x7f040035

    .line 23
    .line 24
    .line 25
    move-object/from16 v1, p1

    .line 26
    .line 27
    invoke-direct {v0, v1, v3, v5}, Landroid/widget/AutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    sget-object v2, Lig1;->a:Ljava/lang/ThreadLocal;

    .line 35
    .line 36
    const-string v2, "View "

    .line 37
    .line 38
    sget-object v4, Lwz0;->c:[I

    .line 39
    .line 40
    invoke-virtual {v1, v4}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    const/16 v4, 0x75

    .line 45
    .line 46
    :try_start_0
    invoke-virtual {v1, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 47
    .line 48
    .line 49
    move-result v4

    .line 50
    if-nez v4, :cond_1

    .line 51
    .line 52
    const-string v4, "ThemeUtils"

    .line 53
    .line 54
    new-instance v7, Ljava/lang/StringBuilder;

    .line 55
    .line 56
    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    const-string v2, " is an AppCompat widget that can only be used with a Theme.AppCompat theme (or descendant)."

    .line 67
    .line 68
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v2

    .line 75
    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    .line 77
    .line 78
    goto :goto_0

    .line 79
    :catchall_0
    move-exception v0

    .line 80
    goto/16 :goto_3b

    .line 81
    .line 82
    :cond_1
    :goto_0
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 83
    .line 84
    .line 85
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    sget-object v2, Lz3;->b0:[I

    .line 90
    .line 91
    const/4 v7, 0x0

    .line 92
    invoke-virtual {v1, v3, v2, v5, v7}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 93
    .line 94
    .line 95
    move-result-object v2

    .line 96
    invoke-virtual {v2, v7}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 97
    .line 98
    .line 99
    move-result v4

    .line 100
    if-eqz v4, :cond_3

    .line 101
    .line 102
    invoke-virtual {v2, v7}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 103
    .line 104
    .line 105
    move-result v4

    .line 106
    if-eqz v4, :cond_2

    .line 107
    .line 108
    invoke-virtual {v2, v7, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 109
    .line 110
    .line 111
    move-result v4

    .line 112
    if-eqz v4, :cond_2

    .line 113
    .line 114
    invoke-static {}, Ly11;->c()Ly11;

    .line 115
    .line 116
    .line 117
    move-result-object v8

    .line 118
    invoke-virtual {v8, v1, v4}, Ly11;->d(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 119
    .line 120
    .line 121
    move-result-object v1

    .line 122
    goto :goto_1

    .line 123
    :cond_2
    invoke-virtual {v2, v7}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    .line 124
    .line 125
    .line 126
    move-result-object v1

    .line 127
    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/AutoCompleteTextView;->setDropDownBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 128
    .line 129
    .line 130
    :cond_3
    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    .line 131
    .line 132
    .line 133
    new-instance v8, La4;

    .line 134
    .line 135
    invoke-direct {v8, v0}, La4;-><init>(Lz3;)V

    .line 136
    .line 137
    .line 138
    iput-object v8, v0, Lz3;->V:La4;

    .line 139
    .line 140
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 141
    .line 142
    .line 143
    move-result-object v9

    .line 144
    sget-object v2, Lwz0;->g:[I

    .line 145
    .line 146
    invoke-virtual {v9, v3, v2, v5, v7}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 147
    .line 148
    .line 149
    move-result-object v4

    .line 150
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 151
    .line 152
    .line 153
    move-result-object v1

    .line 154
    invoke-static/range {v0 .. v5}, Lul1;->b(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;I)V

    .line 155
    .line 156
    .line 157
    :try_start_1
    invoke-virtual {v4, v7}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 158
    .line 159
    .line 160
    move-result v1

    .line 161
    const/4 v10, -0x1

    .line 162
    if-eqz v1, :cond_4

    .line 163
    .line 164
    invoke-virtual {v4, v7, v10}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 165
    .line 166
    .line 167
    move-result v1

    .line 168
    iput v1, v8, La4;->c:I

    .line 169
    .line 170
    iget-object v1, v8, La4;->b:Lc4;

    .line 171
    .line 172
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 173
    .line 174
    .line 175
    move-result-object v2

    .line 176
    iget v11, v8, La4;->c:I

    .line 177
    .line 178
    monitor-enter v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 179
    :try_start_2
    iget-object v12, v1, Lc4;->a:Ly11;

    .line 180
    .line 181
    invoke-virtual {v12, v2, v11}, Ly11;->g(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    .line 182
    .line 183
    .line 184
    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 185
    :try_start_3
    monitor-exit v1

    .line 186
    if-eqz v2, :cond_4

    .line 187
    .line 188
    invoke-virtual {v8, v2}, La4;->b(Landroid/content/res/ColorStateList;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 189
    .line 190
    .line 191
    goto :goto_2

    .line 192
    :catchall_1
    move-exception v0

    .line 193
    goto/16 :goto_3a

    .line 194
    .line 195
    :catchall_2
    move-exception v0

    .line 196
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 197
    :try_start_5
    throw v0

    .line 198
    :cond_4
    :goto_2
    const/4 v8, 0x1

    .line 199
    invoke-virtual {v4, v8}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 200
    .line 201
    .line 202
    move-result v1

    .line 203
    if-eqz v1, :cond_6

    .line 204
    .line 205
    invoke-virtual {v4, v8}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 206
    .line 207
    .line 208
    move-result v1

    .line 209
    if-eqz v1, :cond_5

    .line 210
    .line 211
    invoke-virtual {v4, v8, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 212
    .line 213
    .line 214
    move-result v1

    .line 215
    if-eqz v1, :cond_5

    .line 216
    .line 217
    invoke-static {v9, v1}, Lzu1;->b(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    .line 218
    .line 219
    .line 220
    move-result-object v1

    .line 221
    if-eqz v1, :cond_5

    .line 222
    .line 223
    goto :goto_3

    .line 224
    :cond_5
    invoke-virtual {v4, v8}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    .line 225
    .line 226
    .line 227
    move-result-object v1

    .line 228
    :goto_3
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 229
    .line 230
    .line 231
    :cond_6
    const/4 v9, 0x2

    .line 232
    invoke-virtual {v4, v9}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 233
    .line 234
    .line 235
    move-result v1

    .line 236
    if-eqz v1, :cond_7

    .line 237
    .line 238
    invoke-virtual {v4, v9, v10}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 239
    .line 240
    .line 241
    move-result v1

    .line 242
    invoke-static {v1}, Lsx;->a(I)Landroid/graphics/PorterDuff$Mode;

    .line 243
    .line 244
    .line 245
    move-result-object v1

    .line 246
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundTintMode(Landroid/graphics/PorterDuff$Mode;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 247
    .line 248
    .line 249
    :cond_7
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V

    .line 250
    .line 251
    .line 252
    new-instance v11, Lj4;

    .line 253
    .line 254
    invoke-direct {v11, v0}, Lj4;-><init>(Lz3;)V

    .line 255
    .line 256
    .line 257
    iput-object v11, v0, Lz3;->W:Lj4;

    .line 258
    .line 259
    sget-object v12, Lwz0;->f:[I

    .line 260
    .line 261
    iget-object v13, v11, Lj4;->i:Ln4;

    .line 262
    .line 263
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 264
    .line 265
    .line 266
    move-result-object v14

    .line 267
    const-class v1, Lc4;

    .line 268
    .line 269
    monitor-enter v1

    .line 270
    :try_start_6
    sget-object v2, Lc4;->c:Lc4;

    .line 271
    .line 272
    if-nez v2, :cond_8

    .line 273
    .line 274
    invoke-static {}, Lc4;->b()V

    .line 275
    .line 276
    .line 277
    goto :goto_4

    .line 278
    :catchall_3
    move-exception v0

    .line 279
    goto/16 :goto_39

    .line 280
    .line 281
    :cond_8
    :goto_4
    sget-object v15, Lc4;->c:Lc4;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 282
    .line 283
    monitor-exit v1

    .line 284
    sget-object v2, Lwz0;->a:[I

    .line 285
    .line 286
    invoke-virtual {v14, v3, v2, v5, v7}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 287
    .line 288
    .line 289
    move-result-object v4

    .line 290
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 291
    .line 292
    .line 293
    move-result-object v1

    .line 294
    invoke-static/range {v0 .. v5}, Lul1;->b(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;I)V

    .line 295
    .line 296
    .line 297
    invoke-virtual {v4, v7, v10}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 298
    .line 299
    .line 300
    move-result v1

    .line 301
    const/4 v2, 0x3

    .line 302
    invoke-virtual {v4, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 303
    .line 304
    .line 305
    move-result v16

    .line 306
    if-eqz v16, :cond_9

    .line 307
    .line 308
    invoke-virtual {v4, v2, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 309
    .line 310
    .line 311
    move-result v5

    .line 312
    invoke-static {v14, v15, v5}, Lj4;->c(Landroid/content/Context;Lc4;I)Ll9;

    .line 313
    .line 314
    .line 315
    move-result-object v5

    .line 316
    iput-object v5, v11, Lj4;->b:Ll9;

    .line 317
    .line 318
    :cond_9
    invoke-virtual {v4, v8}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 319
    .line 320
    .line 321
    move-result v5

    .line 322
    if-eqz v5, :cond_a

    .line 323
    .line 324
    invoke-virtual {v4, v8, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 325
    .line 326
    .line 327
    move-result v5

    .line 328
    invoke-static {v14, v15, v5}, Lj4;->c(Landroid/content/Context;Lc4;I)Ll9;

    .line 329
    .line 330
    .line 331
    move-result-object v5

    .line 332
    iput-object v5, v11, Lj4;->c:Ll9;

    .line 333
    .line 334
    :cond_a
    const/4 v5, 0x4

    .line 335
    invoke-virtual {v4, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 336
    .line 337
    .line 338
    move-result v17

    .line 339
    if-eqz v17, :cond_b

    .line 340
    .line 341
    invoke-virtual {v4, v5, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 342
    .line 343
    .line 344
    move-result v2

    .line 345
    invoke-static {v14, v15, v2}, Lj4;->c(Landroid/content/Context;Lc4;I)Ll9;

    .line 346
    .line 347
    .line 348
    move-result-object v2

    .line 349
    iput-object v2, v11, Lj4;->d:Ll9;

    .line 350
    .line 351
    :cond_b
    invoke-virtual {v4, v9}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 352
    .line 353
    .line 354
    move-result v2

    .line 355
    if-eqz v2, :cond_c

    .line 356
    .line 357
    invoke-virtual {v4, v9, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 358
    .line 359
    .line 360
    move-result v2

    .line 361
    invoke-static {v14, v15, v2}, Lj4;->c(Landroid/content/Context;Lc4;I)Ll9;

    .line 362
    .line 363
    .line 364
    move-result-object v2

    .line 365
    iput-object v2, v11, Lj4;->e:Ll9;

    .line 366
    .line 367
    :cond_c
    const/4 v2, 0x5

    .line 368
    invoke-virtual {v4, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 369
    .line 370
    .line 371
    move-result v17

    .line 372
    if-eqz v17, :cond_d

    .line 373
    .line 374
    invoke-virtual {v4, v2, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 375
    .line 376
    .line 377
    move-result v5

    .line 378
    invoke-static {v14, v15, v5}, Lj4;->c(Landroid/content/Context;Lc4;I)Ll9;

    .line 379
    .line 380
    .line 381
    move-result-object v5

    .line 382
    iput-object v5, v11, Lj4;->f:Ll9;

    .line 383
    .line 384
    :cond_d
    const/4 v5, 0x6

    .line 385
    invoke-virtual {v4, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 386
    .line 387
    .line 388
    move-result v18

    .line 389
    if-eqz v18, :cond_e

    .line 390
    .line 391
    invoke-virtual {v4, v5, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 392
    .line 393
    .line 394
    move-result v2

    .line 395
    invoke-static {v14, v15, v2}, Lj4;->c(Landroid/content/Context;Lc4;I)Ll9;

    .line 396
    .line 397
    .line 398
    move-result-object v2

    .line 399
    iput-object v2, v11, Lj4;->g:Ll9;

    .line 400
    .line 401
    :cond_e
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V

    .line 402
    .line 403
    .line 404
    invoke-virtual {v0}, Landroid/widget/TextView;->getTransformationMethod()Landroid/text/method/TransformationMethod;

    .line 405
    .line 406
    .line 407
    move-result-object v2

    .line 408
    instance-of v2, v2, Landroid/text/method/PasswordTransformationMethod;

    .line 409
    .line 410
    const/16 v4, 0xe

    .line 411
    .line 412
    const/16 v5, 0x1a

    .line 413
    .line 414
    const/16 v20, 0x0

    .line 415
    .line 416
    const/16 v8, 0xd

    .line 417
    .line 418
    const/16 v9, 0xf

    .line 419
    .line 420
    if-eq v1, v10, :cond_12

    .line 421
    .line 422
    new-instance v10, Le31;

    .line 423
    .line 424
    invoke-virtual {v14, v1, v12}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    .line 425
    .line 426
    .line 427
    move-result-object v1

    .line 428
    invoke-direct {v10, v14, v1}, Le31;-><init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V

    .line 429
    .line 430
    .line 431
    if-nez v2, :cond_f

    .line 432
    .line 433
    invoke-virtual {v1, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 434
    .line 435
    .line 436
    move-result v22

    .line 437
    if-eqz v22, :cond_f

    .line 438
    .line 439
    invoke-virtual {v1, v4, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 440
    .line 441
    .line 442
    move-result v22

    .line 443
    move/from16 v23, v22

    .line 444
    .line 445
    const/16 v22, 0x1

    .line 446
    .line 447
    goto :goto_5

    .line 448
    :cond_f
    move/from16 v22, v7

    .line 449
    .line 450
    move/from16 v23, v22

    .line 451
    .line 452
    :goto_5
    invoke-virtual {v11, v14, v10}, Lj4;->d(Landroid/content/Context;Le31;)V

    .line 453
    .line 454
    .line 455
    invoke-virtual {v1, v9}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 456
    .line 457
    .line 458
    move-result v24

    .line 459
    if-eqz v24, :cond_10

    .line 460
    .line 461
    invoke-virtual {v1, v9}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 462
    .line 463
    .line 464
    move-result-object v24

    .line 465
    goto :goto_6

    .line 466
    :cond_10
    move-object/from16 v24, v20

    .line 467
    .line 468
    :goto_6
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 469
    .line 470
    if-lt v9, v5, :cond_11

    .line 471
    .line 472
    invoke-virtual {v1, v8}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 473
    .line 474
    .line 475
    move-result v9

    .line 476
    if-eqz v9, :cond_11

    .line 477
    .line 478
    invoke-virtual {v1, v8}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 479
    .line 480
    .line 481
    move-result-object v1

    .line 482
    goto :goto_7

    .line 483
    :cond_11
    move-object/from16 v1, v20

    .line 484
    .line 485
    :goto_7
    invoke-virtual {v10}, Le31;->p()V

    .line 486
    .line 487
    .line 488
    goto :goto_8

    .line 489
    :cond_12
    move/from16 v22, v7

    .line 490
    .line 491
    move/from16 v23, v22

    .line 492
    .line 493
    move-object/from16 v1, v20

    .line 494
    .line 495
    move-object/from16 v24, v1

    .line 496
    .line 497
    :goto_8
    new-instance v9, Le31;

    .line 498
    .line 499
    const v10, 0x7f040035

    .line 500
    .line 501
    .line 502
    invoke-virtual {v14, v3, v12, v10, v7}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 503
    .line 504
    .line 505
    move-result-object v12

    .line 506
    invoke-direct {v9, v14, v12}, Le31;-><init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V

    .line 507
    .line 508
    .line 509
    if-nez v2, :cond_13

    .line 510
    .line 511
    invoke-virtual {v12, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 512
    .line 513
    .line 514
    move-result v10

    .line 515
    if-eqz v10, :cond_13

    .line 516
    .line 517
    invoke-virtual {v12, v4, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 518
    .line 519
    .line 520
    move-result v23

    .line 521
    const/16 v22, 0x1

    .line 522
    .line 523
    :cond_13
    move/from16 v10, v23

    .line 524
    .line 525
    const/16 v4, 0xf

    .line 526
    .line 527
    invoke-virtual {v12, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 528
    .line 529
    .line 530
    move-result v25

    .line 531
    if-eqz v25, :cond_14

    .line 532
    .line 533
    invoke-virtual {v12, v4}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 534
    .line 535
    .line 536
    move-result-object v24

    .line 537
    :cond_14
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 538
    .line 539
    if-lt v4, v5, :cond_15

    .line 540
    .line 541
    invoke-virtual {v12, v8}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 542
    .line 543
    .line 544
    move-result v5

    .line 545
    if-eqz v5, :cond_15

    .line 546
    .line 547
    invoke-virtual {v12, v8}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 548
    .line 549
    .line 550
    move-result-object v1

    .line 551
    :cond_15
    const/4 v5, 0x0

    .line 552
    const/16 v8, 0x1c

    .line 553
    .line 554
    if-lt v4, v8, :cond_16

    .line 555
    .line 556
    invoke-virtual {v12, v7}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 557
    .line 558
    .line 559
    move-result v4

    .line 560
    if-eqz v4, :cond_16

    .line 561
    .line 562
    const/4 v4, -0x1

    .line 563
    invoke-virtual {v12, v7, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 564
    .line 565
    .line 566
    move-result v12

    .line 567
    if-nez v12, :cond_16

    .line 568
    .line 569
    invoke-virtual {v0, v7, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 570
    .line 571
    .line 572
    :cond_16
    invoke-virtual {v11, v14, v9}, Lj4;->d(Landroid/content/Context;Le31;)V

    .line 573
    .line 574
    .line 575
    invoke-virtual {v9}, Le31;->p()V

    .line 576
    .line 577
    .line 578
    if-nez v2, :cond_17

    .line 579
    .line 580
    if-eqz v22, :cond_17

    .line 581
    .line 582
    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 583
    .line 584
    .line 585
    :cond_17
    iget-object v2, v11, Lj4;->l:Landroid/graphics/Typeface;

    .line 586
    .line 587
    if-eqz v2, :cond_19

    .line 588
    .line 589
    iget v4, v11, Lj4;->k:I

    .line 590
    .line 591
    const/4 v9, -0x1

    .line 592
    if-ne v4, v9, :cond_18

    .line 593
    .line 594
    iget v4, v11, Lj4;->j:I

    .line 595
    .line 596
    invoke-virtual {v0, v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 597
    .line 598
    .line 599
    goto :goto_9

    .line 600
    :cond_18
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 601
    .line 602
    .line 603
    :cond_19
    :goto_9
    if-eqz v1, :cond_1a

    .line 604
    .line 605
    invoke-static {v0, v1}, Lh4;->d(Landroid/widget/TextView;Ljava/lang/String;)Z

    .line 606
    .line 607
    .line 608
    :cond_1a
    if-eqz v24, :cond_1b

    .line 609
    .line 610
    invoke-static/range {v24 .. v24}, Lg4;->a(Ljava/lang/String;)Landroid/os/LocaleList;

    .line 611
    .line 612
    .line 613
    move-result-object v1

    .line 614
    invoke-static {v0, v1}, Lg4;->b(Landroid/widget/TextView;Landroid/os/LocaleList;)V

    .line 615
    .line 616
    .line 617
    :cond_1b
    iget-object v9, v13, Ln4;->h:Landroid/content/Context;

    .line 618
    .line 619
    const v10, 0x7f040035

    .line 620
    .line 621
    .line 622
    invoke-virtual {v9, v3, v6, v10, v7}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 623
    .line 624
    .line 625
    move-result-object v4

    .line 626
    iget-object v0, v13, Ln4;->g:Lz3;

    .line 627
    .line 628
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 629
    .line 630
    .line 631
    move-result-object v1

    .line 632
    move/from16 p1, v5

    .line 633
    .line 634
    move-object v2, v6

    .line 635
    move v5, v10

    .line 636
    const/4 v8, 0x4

    .line 637
    const/4 v10, 0x3

    .line 638
    const/4 v11, 0x5

    .line 639
    const/4 v12, 0x6

    .line 640
    move-object/from16 v6, p0

    .line 641
    .line 642
    invoke-static/range {v0 .. v5}, Lul1;->b(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;I)V

    .line 643
    .line 644
    .line 645
    invoke-virtual {v4, v11}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 646
    .line 647
    .line 648
    move-result v0

    .line 649
    if-eqz v0, :cond_1c

    .line 650
    .line 651
    invoke-virtual {v4, v11, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 652
    .line 653
    .line 654
    move-result v0

    .line 655
    iput v0, v13, Ln4;->a:I

    .line 656
    .line 657
    :cond_1c
    invoke-virtual {v4, v8}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 658
    .line 659
    .line 660
    move-result v0

    .line 661
    const/high16 v1, -0x40800000    # -1.0f

    .line 662
    .line 663
    if-eqz v0, :cond_1d

    .line 664
    .line 665
    invoke-virtual {v4, v8, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    .line 666
    .line 667
    .line 668
    move-result v0

    .line 669
    :goto_a
    const/4 v8, 0x2

    .line 670
    goto :goto_b

    .line 671
    :cond_1d
    move v0, v1

    .line 672
    goto :goto_a

    .line 673
    :goto_b
    invoke-virtual {v4, v8}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 674
    .line 675
    .line 676
    move-result v11

    .line 677
    if-eqz v11, :cond_1e

    .line 678
    .line 679
    invoke-virtual {v4, v8, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    .line 680
    .line 681
    .line 682
    move-result v11

    .line 683
    :goto_c
    const/4 v8, 0x1

    .line 684
    goto :goto_d

    .line 685
    :cond_1e
    move v11, v1

    .line 686
    goto :goto_c

    .line 687
    :goto_d
    invoke-virtual {v4, v8}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 688
    .line 689
    .line 690
    move-result v17

    .line 691
    if-eqz v17, :cond_1f

    .line 692
    .line 693
    invoke-virtual {v4, v8, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    .line 694
    .line 695
    .line 696
    move-result v17

    .line 697
    goto :goto_e

    .line 698
    :cond_1f
    move/from16 v17, v1

    .line 699
    .line 700
    :goto_e
    invoke-virtual {v4, v10}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 701
    .line 702
    .line 703
    move-result v8

    .line 704
    if-eqz v8, :cond_24

    .line 705
    .line 706
    invoke-virtual {v4, v10, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 707
    .line 708
    .line 709
    move-result v8

    .line 710
    if-lez v8, :cond_24

    .line 711
    .line 712
    move/from16 v18, v10

    .line 713
    .line 714
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    .line 715
    .line 716
    .line 717
    move-result-object v10

    .line 718
    invoke-virtual {v10, v8}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    .line 719
    .line 720
    .line 721
    move-result-object v8

    .line 722
    invoke-virtual {v8}, Landroid/content/res/TypedArray;->length()I

    .line 723
    .line 724
    .line 725
    move-result v10

    .line 726
    new-array v5, v10, [I

    .line 727
    .line 728
    if-lez v10, :cond_22

    .line 729
    .line 730
    move v12, v7

    .line 731
    :goto_f
    if-ge v12, v10, :cond_20

    .line 732
    .line 733
    move/from16 v24, v7

    .line 734
    .line 735
    const/4 v7, -0x1

    .line 736
    invoke-virtual {v8, v12, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 737
    .line 738
    .line 739
    move-result v26

    .line 740
    aput v26, v5, v12

    .line 741
    .line 742
    add-int/lit8 v12, v12, 0x1

    .line 743
    .line 744
    move/from16 v7, v24

    .line 745
    .line 746
    goto :goto_f

    .line 747
    :cond_20
    move/from16 v24, v7

    .line 748
    .line 749
    invoke-static {v5}, Ln4;->a([I)[I

    .line 750
    .line 751
    .line 752
    move-result-object v5

    .line 753
    iput-object v5, v13, Ln4;->e:[I

    .line 754
    .line 755
    array-length v7, v5

    .line 756
    if-lez v7, :cond_21

    .line 757
    .line 758
    const/4 v10, 0x1

    .line 759
    goto :goto_10

    .line 760
    :cond_21
    move/from16 v10, v24

    .line 761
    .line 762
    :goto_10
    iput-boolean v10, v13, Ln4;->f:Z

    .line 763
    .line 764
    if-eqz v10, :cond_23

    .line 765
    .line 766
    const/4 v10, 0x1

    .line 767
    iput v10, v13, Ln4;->a:I

    .line 768
    .line 769
    aget v12, v5, v24

    .line 770
    .line 771
    int-to-float v12, v12

    .line 772
    iput v12, v13, Ln4;->c:F

    .line 773
    .line 774
    sub-int/2addr v7, v10

    .line 775
    aget v5, v5, v7

    .line 776
    .line 777
    int-to-float v5, v5

    .line 778
    iput v5, v13, Ln4;->d:F

    .line 779
    .line 780
    iput v1, v13, Ln4;->b:F

    .line 781
    .line 782
    goto :goto_11

    .line 783
    :cond_22
    move/from16 v24, v7

    .line 784
    .line 785
    :cond_23
    :goto_11
    invoke-virtual {v8}, Landroid/content/res/TypedArray;->recycle()V

    .line 786
    .line 787
    .line 788
    goto :goto_12

    .line 789
    :cond_24
    move/from16 v24, v7

    .line 790
    .line 791
    move/from16 v18, v10

    .line 792
    .line 793
    :goto_12
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V

    .line 794
    .line 795
    .line 796
    iget v4, v13, Ln4;->a:I

    .line 797
    .line 798
    const/high16 v5, 0x3f800000    # 1.0f

    .line 799
    .line 800
    const/4 v8, 0x1

    .line 801
    if-ne v4, v8, :cond_2e

    .line 802
    .line 803
    iget-boolean v7, v13, Ln4;->f:Z

    .line 804
    .line 805
    if-nez v7, :cond_28

    .line 806
    .line 807
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 808
    .line 809
    .line 810
    move-result-object v4

    .line 811
    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 812
    .line 813
    .line 814
    move-result-object v4

    .line 815
    cmpl-float v7, v11, v1

    .line 816
    .line 817
    if-nez v7, :cond_25

    .line 818
    .line 819
    const/high16 v7, 0x41400000    # 12.0f

    .line 820
    .line 821
    const/4 v8, 0x2

    .line 822
    invoke-static {v8, v7, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 823
    .line 824
    .line 825
    move-result v11

    .line 826
    goto :goto_13

    .line 827
    :cond_25
    const/4 v8, 0x2

    .line 828
    :goto_13
    cmpl-float v7, v17, v1

    .line 829
    .line 830
    if-nez v7, :cond_26

    .line 831
    .line 832
    const/high16 v7, 0x42e00000    # 112.0f

    .line 833
    .line 834
    invoke-static {v8, v7, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 835
    .line 836
    .line 837
    move-result v17

    .line 838
    :cond_26
    move/from16 v4, v17

    .line 839
    .line 840
    cmpl-float v7, v0, v1

    .line 841
    .line 842
    if-nez v7, :cond_27

    .line 843
    .line 844
    move v0, v5

    .line 845
    :cond_27
    const-string v7, "px) is less or equal to (0px)"

    .line 846
    .line 847
    cmpg-float v8, v11, p1

    .line 848
    .line 849
    if-lez v8, :cond_2b

    .line 850
    .line 851
    cmpg-float v8, v4, v11

    .line 852
    .line 853
    if-lez v8, :cond_2a

    .line 854
    .line 855
    cmpg-float v8, v0, p1

    .line 856
    .line 857
    if-lez v8, :cond_29

    .line 858
    .line 859
    const/4 v8, 0x1

    .line 860
    iput v8, v13, Ln4;->a:I

    .line 861
    .line 862
    iput v11, v13, Ln4;->c:F

    .line 863
    .line 864
    iput v4, v13, Ln4;->d:F

    .line 865
    .line 866
    iput v0, v13, Ln4;->b:F

    .line 867
    .line 868
    move/from16 v0, v24

    .line 869
    .line 870
    iput-boolean v0, v13, Ln4;->f:Z

    .line 871
    .line 872
    const/4 v4, 0x1

    .line 873
    const/4 v7, 0x0

    .line 874
    :cond_28
    const/4 v8, 0x1

    .line 875
    goto :goto_14

    .line 876
    :cond_29
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 877
    .line 878
    new-instance v2, Ljava/lang/StringBuilder;

    .line 879
    .line 880
    const-string v3, "The auto-size step granularity ("

    .line 881
    .line 882
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 883
    .line 884
    .line 885
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 886
    .line 887
    .line 888
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 889
    .line 890
    .line 891
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 892
    .line 893
    .line 894
    move-result-object v0

    .line 895
    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 896
    .line 897
    .line 898
    throw v1

    .line 899
    :cond_2a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 900
    .line 901
    new-instance v1, Ljava/lang/StringBuilder;

    .line 902
    .line 903
    const-string v2, "Maximum auto-size text size ("

    .line 904
    .line 905
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 906
    .line 907
    .line 908
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 909
    .line 910
    .line 911
    const-string v2, "px) is less or equal to minimum auto-size text size ("

    .line 912
    .line 913
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 914
    .line 915
    .line 916
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 917
    .line 918
    .line 919
    const-string v2, "px)"

    .line 920
    .line 921
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 922
    .line 923
    .line 924
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 925
    .line 926
    .line 927
    move-result-object v1

    .line 928
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 929
    .line 930
    .line 931
    throw v0

    .line 932
    :cond_2b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 933
    .line 934
    new-instance v1, Ljava/lang/StringBuilder;

    .line 935
    .line 936
    const-string v2, "Minimum auto-size text size ("

    .line 937
    .line 938
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 939
    .line 940
    .line 941
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 942
    .line 943
    .line 944
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 945
    .line 946
    .line 947
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 948
    .line 949
    .line 950
    move-result-object v1

    .line 951
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 952
    .line 953
    .line 954
    throw v0

    .line 955
    :goto_14
    if-ne v4, v8, :cond_2e

    .line 956
    .line 957
    if-eqz v7, :cond_2c

    .line 958
    .line 959
    iget-object v0, v13, Ln4;->e:[I

    .line 960
    .line 961
    array-length v0, v0

    .line 962
    if-nez v0, :cond_2e

    .line 963
    .line 964
    :cond_2c
    iget v0, v13, Ln4;->d:F

    .line 965
    .line 966
    iget v4, v13, Ln4;->c:F

    .line 967
    .line 968
    sub-float/2addr v0, v4

    .line 969
    iget v4, v13, Ln4;->b:F

    .line 970
    .line 971
    div-float/2addr v0, v4

    .line 972
    float-to-double v7, v0

    .line 973
    invoke-static {v7, v8}, Ljava/lang/Math;->floor(D)D

    .line 974
    .line 975
    .line 976
    move-result-wide v7

    .line 977
    double-to-int v0, v7

    .line 978
    const/16 v19, 0x1

    .line 979
    .line 980
    add-int/lit8 v0, v0, 0x1

    .line 981
    .line 982
    new-array v4, v0, [I

    .line 983
    .line 984
    const/4 v7, 0x0

    .line 985
    :goto_15
    if-ge v7, v0, :cond_2d

    .line 986
    .line 987
    iget v8, v13, Ln4;->c:F

    .line 988
    .line 989
    int-to-float v9, v7

    .line 990
    iget v10, v13, Ln4;->b:F

    .line 991
    .line 992
    mul-float/2addr v9, v10

    .line 993
    add-float/2addr v9, v8

    .line 994
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    .line 995
    .line 996
    .line 997
    move-result v8

    .line 998
    aput v8, v4, v7

    .line 999
    .line 1000
    add-int/lit8 v7, v7, 0x1

    .line 1001
    .line 1002
    goto :goto_15

    .line 1003
    :cond_2d
    invoke-static {v4}, Ln4;->a([I)[I

    .line 1004
    .line 1005
    .line 1006
    move-result-object v0

    .line 1007
    iput-object v0, v13, Ln4;->e:[I

    .line 1008
    .line 1009
    :cond_2e
    sget-boolean v0, Lbm1;->a:Z

    .line 1010
    .line 1011
    if-eqz v0, :cond_30

    .line 1012
    .line 1013
    iget v0, v13, Ln4;->a:I

    .line 1014
    .line 1015
    if-eqz v0, :cond_30

    .line 1016
    .line 1017
    iget-object v0, v13, Ln4;->e:[I

    .line 1018
    .line 1019
    array-length v4, v0

    .line 1020
    if-lez v4, :cond_30

    .line 1021
    .line 1022
    invoke-static {v6}, Lh4;->a(Landroid/widget/TextView;)I

    .line 1023
    .line 1024
    .line 1025
    move-result v4

    .line 1026
    int-to-float v4, v4

    .line 1027
    cmpl-float v1, v4, v1

    .line 1028
    .line 1029
    if-eqz v1, :cond_2f

    .line 1030
    .line 1031
    iget v0, v13, Ln4;->c:F

    .line 1032
    .line 1033
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    .line 1034
    .line 1035
    .line 1036
    move-result v0

    .line 1037
    iget v1, v13, Ln4;->d:F

    .line 1038
    .line 1039
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    .line 1040
    .line 1041
    .line 1042
    move-result v1

    .line 1043
    iget v4, v13, Ln4;->b:F

    .line 1044
    .line 1045
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    .line 1046
    .line 1047
    .line 1048
    move-result v4

    .line 1049
    const/4 v7, 0x0

    .line 1050
    invoke-static {v6, v0, v1, v4, v7}, Lh4;->b(Landroid/widget/TextView;IIII)V

    .line 1051
    .line 1052
    .line 1053
    goto :goto_16

    .line 1054
    :cond_2f
    const/4 v7, 0x0

    .line 1055
    invoke-static {v6, v0, v7}, Lh4;->c(Landroid/widget/TextView;[II)V

    .line 1056
    .line 1057
    .line 1058
    :cond_30
    :goto_16
    invoke-virtual {v14, v3, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    .line 1059
    .line 1060
    .line 1061
    move-result-object v0

    .line 1062
    const/16 v1, 0x8

    .line 1063
    .line 1064
    const/4 v4, -0x1

    .line 1065
    invoke-virtual {v0, v1, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 1066
    .line 1067
    .line 1068
    move-result v1

    .line 1069
    if-eq v1, v4, :cond_31

    .line 1070
    .line 1071
    invoke-virtual {v15, v14, v1}, Lc4;->a(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 1072
    .line 1073
    .line 1074
    move-result-object v1

    .line 1075
    :goto_17
    const/16 v7, 0xd

    .line 1076
    .line 1077
    goto :goto_18

    .line 1078
    :cond_31
    move-object/from16 v1, v20

    .line 1079
    .line 1080
    goto :goto_17

    .line 1081
    :goto_18
    invoke-virtual {v0, v7, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 1082
    .line 1083
    .line 1084
    move-result v7

    .line 1085
    if-eq v7, v4, :cond_32

    .line 1086
    .line 1087
    invoke-virtual {v15, v14, v7}, Lc4;->a(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 1088
    .line 1089
    .line 1090
    move-result-object v7

    .line 1091
    goto :goto_19

    .line 1092
    :cond_32
    move-object/from16 v7, v20

    .line 1093
    .line 1094
    :goto_19
    const/16 v8, 0x9

    .line 1095
    .line 1096
    invoke-virtual {v0, v8, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 1097
    .line 1098
    .line 1099
    move-result v8

    .line 1100
    if-eq v8, v4, :cond_33

    .line 1101
    .line 1102
    invoke-virtual {v15, v14, v8}, Lc4;->a(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 1103
    .line 1104
    .line 1105
    move-result-object v8

    .line 1106
    :goto_1a
    const/4 v12, 0x6

    .line 1107
    goto :goto_1b

    .line 1108
    :cond_33
    move-object/from16 v8, v20

    .line 1109
    .line 1110
    goto :goto_1a

    .line 1111
    :goto_1b
    invoke-virtual {v0, v12, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 1112
    .line 1113
    .line 1114
    move-result v9

    .line 1115
    if-eq v9, v4, :cond_34

    .line 1116
    .line 1117
    invoke-virtual {v15, v14, v9}, Lc4;->a(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 1118
    .line 1119
    .line 1120
    move-result-object v9

    .line 1121
    goto :goto_1c

    .line 1122
    :cond_34
    move-object/from16 v9, v20

    .line 1123
    .line 1124
    :goto_1c
    const/16 v10, 0xa

    .line 1125
    .line 1126
    invoke-virtual {v0, v10, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 1127
    .line 1128
    .line 1129
    move-result v10

    .line 1130
    if-eq v10, v4, :cond_35

    .line 1131
    .line 1132
    invoke-virtual {v15, v14, v10}, Lc4;->a(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 1133
    .line 1134
    .line 1135
    move-result-object v10

    .line 1136
    goto :goto_1d

    .line 1137
    :cond_35
    move-object/from16 v10, v20

    .line 1138
    .line 1139
    :goto_1d
    const/4 v11, 0x7

    .line 1140
    invoke-virtual {v0, v11, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 1141
    .line 1142
    .line 1143
    move-result v11

    .line 1144
    if-eq v11, v4, :cond_36

    .line 1145
    .line 1146
    invoke-virtual {v15, v14, v11}, Lc4;->a(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 1147
    .line 1148
    .line 1149
    move-result-object v4

    .line 1150
    goto :goto_1e

    .line 1151
    :cond_36
    move-object/from16 v4, v20

    .line 1152
    .line 1153
    :goto_1e
    if-nez v10, :cond_41

    .line 1154
    .line 1155
    if-eqz v4, :cond_37

    .line 1156
    .line 1157
    goto :goto_27

    .line 1158
    :cond_37
    if-nez v1, :cond_38

    .line 1159
    .line 1160
    if-nez v7, :cond_38

    .line 1161
    .line 1162
    if-nez v8, :cond_38

    .line 1163
    .line 1164
    if-eqz v9, :cond_46

    .line 1165
    .line 1166
    :cond_38
    invoke-static {v6}, Lf4;->a(Landroid/widget/TextView;)[Landroid/graphics/drawable/Drawable;

    .line 1167
    .line 1168
    .line 1169
    move-result-object v4

    .line 1170
    const/16 v24, 0x0

    .line 1171
    .line 1172
    aget-object v10, v4, v24

    .line 1173
    .line 1174
    if-nez v10, :cond_3e

    .line 1175
    .line 1176
    const/16 v21, 0x2

    .line 1177
    .line 1178
    aget-object v11, v4, v21

    .line 1179
    .line 1180
    if-eqz v11, :cond_39

    .line 1181
    .line 1182
    goto :goto_23

    .line 1183
    :cond_39
    invoke-virtual {v6}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    .line 1184
    .line 1185
    .line 1186
    move-result-object v4

    .line 1187
    if-eqz v1, :cond_3a

    .line 1188
    .line 1189
    goto :goto_1f

    .line 1190
    :cond_3a
    aget-object v1, v4, v24

    .line 1191
    .line 1192
    :goto_1f
    if-eqz v7, :cond_3b

    .line 1193
    .line 1194
    goto :goto_20

    .line 1195
    :cond_3b
    const/16 v19, 0x1

    .line 1196
    .line 1197
    aget-object v7, v4, v19

    .line 1198
    .line 1199
    :goto_20
    if-eqz v8, :cond_3c

    .line 1200
    .line 1201
    goto :goto_21

    .line 1202
    :cond_3c
    const/16 v21, 0x2

    .line 1203
    .line 1204
    aget-object v8, v4, v21

    .line 1205
    .line 1206
    :goto_21
    if-eqz v9, :cond_3d

    .line 1207
    .line 1208
    goto :goto_22

    .line 1209
    :cond_3d
    aget-object v9, v4, v18

    .line 1210
    .line 1211
    :goto_22
    invoke-virtual {v6, v1, v7, v8, v9}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1212
    .line 1213
    .line 1214
    goto :goto_2c

    .line 1215
    :cond_3e
    :goto_23
    if-eqz v7, :cond_3f

    .line 1216
    .line 1217
    :goto_24
    const/16 v21, 0x2

    .line 1218
    .line 1219
    goto :goto_25

    .line 1220
    :cond_3f
    const/16 v19, 0x1

    .line 1221
    .line 1222
    aget-object v7, v4, v19

    .line 1223
    .line 1224
    goto :goto_24

    .line 1225
    :goto_25
    aget-object v1, v4, v21

    .line 1226
    .line 1227
    if-eqz v9, :cond_40

    .line 1228
    .line 1229
    goto :goto_26

    .line 1230
    :cond_40
    aget-object v9, v4, v18

    .line 1231
    .line 1232
    :goto_26
    invoke-static {v6, v10, v7, v1, v9}, Lf4;->b(Landroid/widget/TextView;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1233
    .line 1234
    .line 1235
    goto :goto_2c

    .line 1236
    :cond_41
    :goto_27
    invoke-static {v6}, Lf4;->a(Landroid/widget/TextView;)[Landroid/graphics/drawable/Drawable;

    .line 1237
    .line 1238
    .line 1239
    move-result-object v1

    .line 1240
    if-eqz v10, :cond_42

    .line 1241
    .line 1242
    goto :goto_28

    .line 1243
    :cond_42
    const/16 v24, 0x0

    .line 1244
    .line 1245
    aget-object v10, v1, v24

    .line 1246
    .line 1247
    :goto_28
    if-eqz v7, :cond_43

    .line 1248
    .line 1249
    goto :goto_29

    .line 1250
    :cond_43
    const/16 v19, 0x1

    .line 1251
    .line 1252
    aget-object v7, v1, v19

    .line 1253
    .line 1254
    :goto_29
    if-eqz v4, :cond_44

    .line 1255
    .line 1256
    goto :goto_2a

    .line 1257
    :cond_44
    const/16 v21, 0x2

    .line 1258
    .line 1259
    aget-object v4, v1, v21

    .line 1260
    .line 1261
    :goto_2a
    if-eqz v9, :cond_45

    .line 1262
    .line 1263
    goto :goto_2b

    .line 1264
    :cond_45
    aget-object v9, v1, v18

    .line 1265
    .line 1266
    :goto_2b
    invoke-static {v6, v10, v7, v4, v9}, Lf4;->b(Landroid/widget/TextView;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1267
    .line 1268
    .line 1269
    :cond_46
    :goto_2c
    const/16 v1, 0xb

    .line 1270
    .line 1271
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 1272
    .line 1273
    .line 1274
    move-result v4

    .line 1275
    if-eqz v4, :cond_48

    .line 1276
    .line 1277
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 1278
    .line 1279
    .line 1280
    move-result v4

    .line 1281
    if-eqz v4, :cond_47

    .line 1282
    .line 1283
    const/4 v7, 0x0

    .line 1284
    invoke-virtual {v0, v1, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 1285
    .line 1286
    .line 1287
    move-result v4

    .line 1288
    if-eqz v4, :cond_47

    .line 1289
    .line 1290
    invoke-static {v14, v4}, Lzu1;->b(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    .line 1291
    .line 1292
    .line 1293
    move-result-object v4

    .line 1294
    if-eqz v4, :cond_47

    .line 1295
    .line 1296
    goto :goto_2d

    .line 1297
    :cond_47
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    .line 1298
    .line 1299
    .line 1300
    move-result-object v4

    .line 1301
    :goto_2d
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setCompoundDrawableTintList(Landroid/content/res/ColorStateList;)V

    .line 1302
    .line 1303
    .line 1304
    :cond_48
    const/16 v1, 0xc

    .line 1305
    .line 1306
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 1307
    .line 1308
    .line 1309
    move-result v4

    .line 1310
    if-eqz v4, :cond_49

    .line 1311
    .line 1312
    const/4 v4, -0x1

    .line 1313
    invoke-virtual {v0, v1, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 1314
    .line 1315
    .line 1316
    move-result v1

    .line 1317
    invoke-static {v1}, Lsx;->a(I)Landroid/graphics/PorterDuff$Mode;

    .line 1318
    .line 1319
    .line 1320
    move-result-object v1

    .line 1321
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setCompoundDrawableTintMode(Landroid/graphics/PorterDuff$Mode;)V

    .line 1322
    .line 1323
    .line 1324
    :goto_2e
    const/16 v1, 0xf

    .line 1325
    .line 1326
    goto :goto_2f

    .line 1327
    :cond_49
    const/4 v4, -0x1

    .line 1328
    goto :goto_2e

    .line 1329
    :goto_2f
    invoke-virtual {v0, v1, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 1330
    .line 1331
    .line 1332
    move-result v1

    .line 1333
    const/16 v7, 0x12

    .line 1334
    .line 1335
    invoke-virtual {v0, v7, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 1336
    .line 1337
    .line 1338
    move-result v7

    .line 1339
    const/16 v8, 0x13

    .line 1340
    .line 1341
    invoke-virtual {v0, v8, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 1342
    .line 1343
    .line 1344
    move-result v8

    .line 1345
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 1346
    .line 1347
    .line 1348
    if-eq v1, v4, :cond_4e

    .line 1349
    .line 1350
    if-ltz v1, :cond_4d

    .line 1351
    .line 1352
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1353
    .line 1354
    const/16 v4, 0x1c

    .line 1355
    .line 1356
    if-lt v0, v4, :cond_4a

    .line 1357
    .line 1358
    invoke-static {v6, v1}, Luo;->F(Lz3;I)V

    .line 1359
    .line 1360
    .line 1361
    goto :goto_31

    .line 1362
    :cond_4a
    invoke-virtual {v6}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    .line 1363
    .line 1364
    .line 1365
    move-result-object v0

    .line 1366
    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    .line 1367
    .line 1368
    .line 1369
    move-result-object v0

    .line 1370
    invoke-virtual {v6}, Landroid/widget/TextView;->getIncludeFontPadding()Z

    .line 1371
    .line 1372
    .line 1373
    move-result v4

    .line 1374
    if-eqz v4, :cond_4b

    .line 1375
    .line 1376
    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    .line 1377
    .line 1378
    goto :goto_30

    .line 1379
    :cond_4b
    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 1380
    .line 1381
    :goto_30
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    .line 1382
    .line 1383
    .line 1384
    move-result v4

    .line 1385
    if-le v1, v4, :cond_4c

    .line 1386
    .line 1387
    add-int/2addr v1, v0

    .line 1388
    invoke-virtual {v6}, Landroid/view/View;->getPaddingLeft()I

    .line 1389
    .line 1390
    .line 1391
    move-result v0

    .line 1392
    invoke-virtual {v6}, Landroid/view/View;->getPaddingRight()I

    .line 1393
    .line 1394
    .line 1395
    move-result v4

    .line 1396
    invoke-virtual {v6}, Landroid/view/View;->getPaddingBottom()I

    .line 1397
    .line 1398
    .line 1399
    move-result v9

    .line 1400
    invoke-virtual {v6, v0, v1, v4, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1401
    .line 1402
    .line 1403
    :cond_4c
    :goto_31
    const/4 v4, -0x1

    .line 1404
    goto :goto_32

    .line 1405
    :cond_4d
    invoke-static {}, Lb5;->d()V

    .line 1406
    .line 1407
    .line 1408
    throw v20

    .line 1409
    :cond_4e
    :goto_32
    if-eq v7, v4, :cond_52

    .line 1410
    .line 1411
    if-ltz v7, :cond_51

    .line 1412
    .line 1413
    invoke-virtual {v6}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    .line 1414
    .line 1415
    .line 1416
    move-result-object v0

    .line 1417
    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    .line 1418
    .line 1419
    .line 1420
    move-result-object v0

    .line 1421
    invoke-virtual {v6}, Landroid/widget/TextView;->getIncludeFontPadding()Z

    .line 1422
    .line 1423
    .line 1424
    move-result v1

    .line 1425
    if-eqz v1, :cond_4f

    .line 1426
    .line 1427
    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    .line 1428
    .line 1429
    goto :goto_33

    .line 1430
    :cond_4f
    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 1431
    .line 1432
    :goto_33
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    .line 1433
    .line 1434
    .line 1435
    move-result v1

    .line 1436
    if-le v7, v1, :cond_50

    .line 1437
    .line 1438
    sub-int/2addr v7, v0

    .line 1439
    invoke-virtual {v6}, Landroid/view/View;->getPaddingLeft()I

    .line 1440
    .line 1441
    .line 1442
    move-result v0

    .line 1443
    invoke-virtual {v6}, Landroid/view/View;->getPaddingTop()I

    .line 1444
    .line 1445
    .line 1446
    move-result v1

    .line 1447
    invoke-virtual {v6}, Landroid/view/View;->getPaddingRight()I

    .line 1448
    .line 1449
    .line 1450
    move-result v4

    .line 1451
    invoke-virtual {v6, v0, v1, v4, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1452
    .line 1453
    .line 1454
    :cond_50
    const/4 v4, -0x1

    .line 1455
    goto :goto_34

    .line 1456
    :cond_51
    invoke-static {}, Lb5;->d()V

    .line 1457
    .line 1458
    .line 1459
    throw v20

    .line 1460
    :cond_52
    :goto_34
    if-eq v8, v4, :cond_54

    .line 1461
    .line 1462
    if-ltz v8, :cond_53

    .line 1463
    .line 1464
    invoke-virtual {v6}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    .line 1465
    .line 1466
    .line 1467
    move-result-object v0

    .line 1468
    move-object/from16 v1, v20

    .line 1469
    .line 1470
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    .line 1471
    .line 1472
    .line 1473
    move-result v0

    .line 1474
    if-eq v8, v0, :cond_54

    .line 1475
    .line 1476
    sub-int/2addr v8, v0

    .line 1477
    int-to-float v0, v8

    .line 1478
    invoke-virtual {v6, v0, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1479
    .line 1480
    .line 1481
    goto :goto_35

    .line 1482
    :cond_53
    move-object/from16 v1, v20

    .line 1483
    .line 1484
    invoke-static {}, Lb5;->d()V

    .line 1485
    .line 1486
    .line 1487
    throw v1

    .line 1488
    :cond_54
    :goto_35
    iget-object v0, v6, Lz3;->W:Lj4;

    .line 1489
    .line 1490
    invoke-virtual {v0}, Lj4;->b()V

    .line 1491
    .line 1492
    .line 1493
    new-instance v0, Lmr1;

    .line 1494
    .line 1495
    invoke-direct {v0, v6}, Lmr1;-><init>(Lz3;)V

    .line 1496
    .line 1497
    .line 1498
    iput-object v0, v6, Lz3;->a0:Lmr1;

    .line 1499
    .line 1500
    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 1501
    .line 1502
    .line 1503
    move-result-object v1

    .line 1504
    const v5, 0x7f040035

    .line 1505
    .line 1506
    .line 1507
    const/4 v7, 0x0

    .line 1508
    invoke-virtual {v1, v3, v2, v5, v7}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 1509
    .line 1510
    .line 1511
    move-result-object v1

    .line 1512
    const/16 v2, 0xe

    .line 1513
    .line 1514
    :try_start_7
    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 1515
    .line 1516
    .line 1517
    move-result v3

    .line 1518
    if-eqz v3, :cond_55

    .line 1519
    .line 1520
    const/4 v8, 0x1

    .line 1521
    invoke-virtual {v1, v2, v8}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 1522
    .line 1523
    .line 1524
    move-result v8
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 1525
    goto :goto_36

    .line 1526
    :catchall_4
    move-exception v0

    .line 1527
    goto :goto_38

    .line 1528
    :cond_55
    const/4 v8, 0x1

    .line 1529
    :goto_36
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 1530
    .line 1531
    .line 1532
    invoke-virtual {v0, v8}, Lmr1;->F(Z)V

    .line 1533
    .line 1534
    .line 1535
    invoke-virtual {v6}, Landroid/widget/TextView;->getKeyListener()Landroid/text/method/KeyListener;

    .line 1536
    .line 1537
    .line 1538
    move-result-object v1

    .line 1539
    instance-of v2, v1, Landroid/text/method/NumberKeyListener;

    .line 1540
    .line 1541
    if-nez v2, :cond_57

    .line 1542
    .line 1543
    invoke-super {v6}, Landroid/view/View;->isFocusable()Z

    .line 1544
    .line 1545
    .line 1546
    move-result v2

    .line 1547
    invoke-super {v6}, Landroid/view/View;->isClickable()Z

    .line 1548
    .line 1549
    .line 1550
    move-result v3

    .line 1551
    invoke-super {v6}, Landroid/view/View;->isLongClickable()Z

    .line 1552
    .line 1553
    .line 1554
    move-result v4

    .line 1555
    invoke-super {v6}, Landroid/widget/TextView;->getInputType()I

    .line 1556
    .line 1557
    .line 1558
    move-result v5

    .line 1559
    invoke-virtual {v0, v1}, Lmr1;->E(Landroid/text/method/KeyListener;)Landroid/text/method/KeyListener;

    .line 1560
    .line 1561
    .line 1562
    move-result-object v0

    .line 1563
    if-ne v0, v1, :cond_56

    .line 1564
    .line 1565
    goto :goto_37

    .line 1566
    :cond_56
    invoke-super {v6, v0}, Landroid/widget/TextView;->setKeyListener(Landroid/text/method/KeyListener;)V

    .line 1567
    .line 1568
    .line 1569
    invoke-super {v6, v5}, Landroid/widget/TextView;->setRawInputType(I)V

    .line 1570
    .line 1571
    .line 1572
    invoke-super {v6, v2}, Landroid/view/View;->setFocusable(Z)V

    .line 1573
    .line 1574
    .line 1575
    invoke-super {v6, v3}, Landroid/view/View;->setClickable(Z)V

    .line 1576
    .line 1577
    .line 1578
    invoke-super {v6, v4}, Landroid/view/View;->setLongClickable(Z)V

    .line 1579
    .line 1580
    .line 1581
    :cond_57
    :goto_37
    return-void

    .line 1582
    :goto_38
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 1583
    .line 1584
    .line 1585
    throw v0

    .line 1586
    :goto_39
    :try_start_8
    monitor-exit v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 1587
    throw v0

    .line 1588
    :goto_3a
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V

    .line 1589
    .line 1590
    .line 1591
    throw v0

    .line 1592
    :goto_3b
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 1593
    .line 1594
    .line 1595
    throw v0
.end method


# virtual methods
.method public final drawableStateChanged()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroid/view/View;->drawableStateChanged()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lz3;->V:La4;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {v0}, La4;->a()V

    .line 9
    .line 10
    .line 11
    :cond_0
    iget-object p0, p0, Lz3;->W:Lj4;

    .line 12
    .line 13
    if-eqz p0, :cond_1

    .line 14
    .line 15
    invoke-virtual {p0}, Lj4;->b()V

    .line 16
    .line 17
    .line 18
    :cond_1
    return-void
.end method

.method public getCustomSelectionActionModeCallback()Landroid/view/ActionMode$Callback;
    .locals 2

    .line 1
    invoke-super {p0}, Landroid/widget/TextView;->getCustomSelectionActionModeCallback()Landroid/view/ActionMode$Callback;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    instance-of v0, p0, Ldg1;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 10
    .line 11
    const/16 v1, 0x1a

    .line 12
    .line 13
    if-lt v0, v1, :cond_0

    .line 14
    .line 15
    check-cast p0, Ldg1;

    .line 16
    .line 17
    iget-object p0, p0, Ldg1;->a:Landroid/view/ActionMode$Callback;

    .line 18
    .line 19
    :cond_0
    return-object p0
.end method

.method public getSupportBackgroundTintList()Landroid/content/res/ColorStateList;
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object p0, p0, Lz3;->V:La4;

    .line 3
    .line 4
    if-eqz p0, :cond_0

    .line 5
    .line 6
    iget-object p0, p0, La4;->e:Ll9;

    .line 7
    .line 8
    if-eqz p0, :cond_0

    .line 9
    .line 10
    iget-object p0, p0, Ll9;->c:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p0, Landroid/content/res/ColorStateList;

    .line 13
    .line 14
    return-object p0

    .line 15
    :cond_0
    return-object v0
.end method

.method public getSupportBackgroundTintMode()Landroid/graphics/PorterDuff$Mode;
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object p0, p0, Lz3;->V:La4;

    .line 3
    .line 4
    if-eqz p0, :cond_0

    .line 5
    .line 6
    iget-object p0, p0, La4;->e:Ll9;

    .line 7
    .line 8
    if-eqz p0, :cond_0

    .line 9
    .line 10
    iget-object p0, p0, Ll9;->d:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p0, Landroid/graphics/PorterDuff$Mode;

    .line 13
    .line 14
    return-object p0

    .line 15
    :cond_0
    return-object v0
.end method

.method public getSupportCompoundDrawablesTintList()Landroid/content/res/ColorStateList;
    .locals 0

    .line 1
    iget-object p0, p0, Lz3;->W:Lj4;

    .line 2
    .line 3
    iget-object p0, p0, Lj4;->h:Ll9;

    .line 4
    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Ll9;->c:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Landroid/content/res/ColorStateList;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    const/4 p0, 0x0

    .line 13
    return-object p0
.end method

.method public getSupportCompoundDrawablesTintMode()Landroid/graphics/PorterDuff$Mode;
    .locals 0

    .line 1
    iget-object p0, p0, Lz3;->W:Lj4;

    .line 2
    .line 3
    iget-object p0, p0, Lj4;->h:Ll9;

    .line 4
    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Ll9;->d:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Landroid/graphics/PorterDuff$Mode;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    const/4 p0, 0x0

    .line 13
    return-object p0
.end method

.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 3

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-object v1, p1, Landroid/view/inputmethod/EditorInfo;->hintText:Ljava/lang/CharSequence;

    .line 8
    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    :goto_0
    instance-of v2, v1, Landroid/view/View;

    .line 16
    .line 17
    if-eqz v2, :cond_0

    .line 18
    .line 19
    invoke-interface {v1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    iget-object p0, p0, Lz3;->a0:Lmr1;

    .line 25
    .line 26
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast p0, Ld50;

    .line 29
    .line 30
    if-nez v0, :cond_1

    .line 31
    .line 32
    const/4 p0, 0x0

    .line 33
    return-object p0

    .line 34
    :cond_1
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast p0, Lao;

    .line 37
    .line 38
    instance-of v1, v0, Lzy;

    .line 39
    .line 40
    if-eqz v1, :cond_2

    .line 41
    .line 42
    return-object v0

    .line 43
    :cond_2
    new-instance v1, Lzy;

    .line 44
    .line 45
    iget-object p0, p0, Lao;->W:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast p0, Lz3;

    .line 48
    .line 49
    invoke-direct {v1, p0, v0, p1}, Lzy;-><init>(Lz3;Landroid/view/inputmethod/InputConnection;Landroid/view/inputmethod/EditorInfo;)V

    .line 50
    .line 51
    .line 52
    return-object v1
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lz3;->V:La4;

    .line 5
    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    const/4 p1, -0x1

    .line 9
    iput p1, p0, La4;->c:I

    .line 10
    .line 11
    const/4 p1, 0x0

    .line 12
    invoke-virtual {p0, p1}, La4;->b(Landroid/content/res/ColorStateList;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0}, La4;->a()V

    .line 16
    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 3

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lz3;->V:La4;

    .line 5
    .line 6
    if-eqz p0, :cond_1

    .line 7
    .line 8
    iput p1, p0, La4;->c:I

    .line 9
    .line 10
    iget-object v0, p0, La4;->b:Lc4;

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    iget-object v1, p0, La4;->a:Lz3;

    .line 15
    .line 16
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    monitor-enter v0

    .line 21
    :try_start_0
    iget-object v2, v0, Lc4;->a:Ly11;

    .line 22
    .line 23
    invoke-virtual {v2, v1, p1}, Ly11;->g(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    .line 24
    .line 25
    .line 26
    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    monitor-exit v0

    .line 28
    goto :goto_0

    .line 29
    :catchall_0
    move-exception p0

    .line 30
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 31
    throw p0

    .line 32
    :cond_0
    const/4 p1, 0x0

    .line 33
    :goto_0
    invoke-virtual {p0, p1}, La4;->b(Landroid/content/res/ColorStateList;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0}, La4;->a()V

    .line 37
    .line 38
    .line 39
    :cond_1
    return-void
.end method

.method public final setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lz3;->W:Lj4;

    .line 5
    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0}, Lj4;->b()V

    .line 9
    .line 10
    .line 11
    :cond_0
    return-void
.end method

.method public final setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lz3;->W:Lj4;

    .line 5
    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0}, Lj4;->b()V

    .line 9
    .line 10
    .line 11
    :cond_0
    return-void
.end method

.method public setCustomSelectionActionModeCallback(Landroid/view/ActionMode$Callback;)V
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1a

    .line 4
    .line 5
    if-lt v0, v1, :cond_1

    .line 6
    .line 7
    const/16 v1, 0x1b

    .line 8
    .line 9
    if-gt v0, v1, :cond_1

    .line 10
    .line 11
    instance-of v0, p1, Ldg1;

    .line 12
    .line 13
    if-nez v0, :cond_1

    .line 14
    .line 15
    if-nez p1, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    new-instance v0, Ldg1;

    .line 19
    .line 20
    invoke-direct {v0, p1, p0}, Ldg1;-><init>(Landroid/view/ActionMode$Callback;Lz3;)V

    .line 21
    .line 22
    .line 23
    move-object p1, v0

    .line 24
    :cond_1
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/TextView;->setCustomSelectionActionModeCallback(Landroid/view/ActionMode$Callback;)V

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method public setDropDownBackgroundResource(I)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {}, Ly11;->c()Ly11;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v1, v0, p1}, Ly11;->d(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {p0, p1}, Landroid/widget/AutoCompleteTextView;->setDropDownBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public setEmojiCompatEnabled(Z)V
    .locals 0

    .line 1
    iget-object p0, p0, Lz3;->a0:Lmr1;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lmr1;->F(Z)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setKeyListener(Landroid/text/method/KeyListener;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lz3;->a0:Lmr1;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lmr1;->E(Landroid/text/method/KeyListener;)Landroid/text/method/KeyListener;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-super {p0, p1}, Landroid/widget/TextView;->setKeyListener(Landroid/text/method/KeyListener;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public setSupportBackgroundTintList(Landroid/content/res/ColorStateList;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lz3;->V:La4;

    .line 2
    .line 3
    if-eqz p0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, La4;->e:Ll9;

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    new-instance v0, Ll9;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, La4;->e:Ll9;

    .line 15
    .line 16
    :cond_0
    iput-object p1, v0, Ll9;->c:Ljava/lang/Object;

    .line 17
    .line 18
    const/4 p1, 0x1

    .line 19
    iput-boolean p1, v0, Ll9;->b:Z

    .line 20
    .line 21
    invoke-virtual {p0}, La4;->a()V

    .line 22
    .line 23
    .line 24
    :cond_1
    return-void
.end method

.method public setSupportBackgroundTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lz3;->V:La4;

    .line 2
    .line 3
    if-eqz p0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, La4;->e:Ll9;

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    new-instance v0, Ll9;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, La4;->e:Ll9;

    .line 15
    .line 16
    :cond_0
    iput-object p1, v0, Ll9;->d:Ljava/lang/Object;

    .line 17
    .line 18
    const/4 p1, 0x1

    .line 19
    iput-boolean p1, v0, Ll9;->a:Z

    .line 20
    .line 21
    invoke-virtual {p0}, La4;->a()V

    .line 22
    .line 23
    .line 24
    :cond_1
    return-void
.end method

.method public setSupportCompoundDrawablesTintList(Landroid/content/res/ColorStateList;)V
    .locals 2

    .line 1
    iget-object p0, p0, Lz3;->W:Lj4;

    .line 2
    .line 3
    iget-object v0, p0, Lj4;->h:Ll9;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    new-instance v0, Ll9;

    .line 8
    .line 9
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    iput-object v0, p0, Lj4;->h:Ll9;

    .line 13
    .line 14
    :cond_0
    move-object v1, v0

    .line 15
    iput-object p1, v0, Ll9;->c:Ljava/lang/Object;

    .line 16
    .line 17
    if-eqz p1, :cond_1

    .line 18
    .line 19
    const/4 p1, 0x1

    .line 20
    goto :goto_0

    .line 21
    :cond_1
    const/4 p1, 0x0

    .line 22
    :goto_0
    iput-boolean p1, v0, Ll9;->b:Z

    .line 23
    .line 24
    iput-object v1, p0, Lj4;->b:Ll9;

    .line 25
    .line 26
    iput-object v1, p0, Lj4;->c:Ll9;

    .line 27
    .line 28
    iput-object v1, p0, Lj4;->d:Ll9;

    .line 29
    .line 30
    iput-object v1, p0, Lj4;->e:Ll9;

    .line 31
    .line 32
    iput-object v1, p0, Lj4;->f:Ll9;

    .line 33
    .line 34
    iput-object v1, p0, Lj4;->g:Ll9;

    .line 35
    .line 36
    invoke-virtual {p0}, Lj4;->b()V

    .line 37
    .line 38
    .line 39
    return-void
.end method

.method public setSupportCompoundDrawablesTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .locals 2

    .line 1
    iget-object p0, p0, Lz3;->W:Lj4;

    .line 2
    .line 3
    iget-object v0, p0, Lj4;->h:Ll9;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    new-instance v0, Ll9;

    .line 8
    .line 9
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    iput-object v0, p0, Lj4;->h:Ll9;

    .line 13
    .line 14
    :cond_0
    move-object v1, v0

    .line 15
    iput-object p1, v0, Ll9;->d:Ljava/lang/Object;

    .line 16
    .line 17
    if-eqz p1, :cond_1

    .line 18
    .line 19
    const/4 p1, 0x1

    .line 20
    goto :goto_0

    .line 21
    :cond_1
    const/4 p1, 0x0

    .line 22
    :goto_0
    iput-boolean p1, v0, Ll9;->a:Z

    .line 23
    .line 24
    iput-object v1, p0, Lj4;->b:Ll9;

    .line 25
    .line 26
    iput-object v1, p0, Lj4;->c:Ll9;

    .line 27
    .line 28
    iput-object v1, p0, Lj4;->d:Ll9;

    .line 29
    .line 30
    iput-object v1, p0, Lj4;->e:Ll9;

    .line 31
    .line 32
    iput-object v1, p0, Lj4;->f:Ll9;

    .line 33
    .line 34
    iput-object v1, p0, Lj4;->g:Ll9;

    .line 35
    .line 36
    invoke-virtual {p0}, Lj4;->b()V

    .line 37
    .line 38
    .line 39
    return-void
.end method

.method public final setTextAppearance(Landroid/content/Context;I)V
    .locals 5

    .line 1
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lz3;->W:Lj4;

    .line 5
    .line 6
    if-eqz p0, :cond_3

    .line 7
    .line 8
    iget-object v0, p0, Lj4;->a:Lz3;

    .line 9
    .line 10
    new-instance v1, Le31;

    .line 11
    .line 12
    sget-object v2, Lwz0;->f:[I

    .line 13
    .line 14
    invoke-virtual {p1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    invoke-direct {v1, p1, p2}, Le31;-><init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V

    .line 19
    .line 20
    .line 21
    const/16 v2, 0xe

    .line 22
    .line 23
    invoke-virtual {p2, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 24
    .line 25
    .line 26
    move-result v3

    .line 27
    const/4 v4, 0x0

    .line 28
    if-eqz v3, :cond_0

    .line 29
    .line 30
    invoke-virtual {p2, v2, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 31
    .line 32
    .line 33
    move-result v2

    .line 34
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 35
    .line 36
    .line 37
    :cond_0
    invoke-virtual {p2, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    if-eqz v2, :cond_1

    .line 42
    .line 43
    const/4 v2, -0x1

    .line 44
    invoke-virtual {p2, v4, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 45
    .line 46
    .line 47
    move-result v2

    .line 48
    if-nez v2, :cond_1

    .line 49
    .line 50
    const/4 v2, 0x0

    .line 51
    invoke-virtual {v0, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 52
    .line 53
    .line 54
    :cond_1
    invoke-virtual {p0, p1, v1}, Lj4;->d(Landroid/content/Context;Le31;)V

    .line 55
    .line 56
    .line 57
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 58
    .line 59
    const/16 v2, 0x1a

    .line 60
    .line 61
    if-lt p1, v2, :cond_2

    .line 62
    .line 63
    const/16 p1, 0xd

    .line 64
    .line 65
    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 66
    .line 67
    .line 68
    move-result v2

    .line 69
    if-eqz v2, :cond_2

    .line 70
    .line 71
    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    if-eqz p1, :cond_2

    .line 76
    .line 77
    invoke-static {v0, p1}, Lh4;->d(Landroid/widget/TextView;Ljava/lang/String;)Z

    .line 78
    .line 79
    .line 80
    :cond_2
    invoke-virtual {v1}, Le31;->p()V

    .line 81
    .line 82
    .line 83
    iget-object p1, p0, Lj4;->l:Landroid/graphics/Typeface;

    .line 84
    .line 85
    if-eqz p1, :cond_3

    .line 86
    .line 87
    iget p0, p0, Lj4;->j:I

    .line 88
    .line 89
    invoke-virtual {v0, p1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 90
    .line 91
    .line 92
    :cond_3
    return-void
.end method
