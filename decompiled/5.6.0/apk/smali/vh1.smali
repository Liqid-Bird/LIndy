.class public abstract Lvh1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Lsh2;

.field public static final b:Llo0;

.field public static c:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    const-string v0, "TypefaceCompat static init"

    .line 2
    .line 3
    invoke-static {v0}, Lph2;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 11
    .line 12
    const/16 v1, 0x1f

    .line 13
    .line 14
    if-lt v0, v1, :cond_0

    .line 15
    .line 16
    new-instance v0, Lbi1;

    .line 17
    .line 18
    invoke-direct {v0}, Lsh2;-><init>()V

    .line 19
    .line 20
    .line 21
    sput-object v0, Lvh1;->a:Lsh2;

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/16 v1, 0x1d

    .line 25
    .line 26
    if-lt v0, v1, :cond_1

    .line 27
    .line 28
    new-instance v0, Lai1;

    .line 29
    .line 30
    invoke-direct {v0}, Lsh2;-><init>()V

    .line 31
    .line 32
    .line 33
    sput-object v0, Lvh1;->a:Lsh2;

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_1
    const/16 v1, 0x1c

    .line 37
    .line 38
    if-lt v0, v1, :cond_2

    .line 39
    .line 40
    new-instance v0, Lzh1;

    .line 41
    .line 42
    invoke-direct {v0}, Lyh1;-><init>()V

    .line 43
    .line 44
    .line 45
    sput-object v0, Lvh1;->a:Lsh2;

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_2
    const/16 v1, 0x1a

    .line 49
    .line 50
    if-lt v0, v1, :cond_3

    .line 51
    .line 52
    new-instance v0, Lyh1;

    .line 53
    .line 54
    invoke-direct {v0}, Lyh1;-><init>()V

    .line 55
    .line 56
    .line 57
    sput-object v0, Lvh1;->a:Lsh2;

    .line 58
    .line 59
    goto :goto_0

    .line 60
    :cond_3
    sget-object v0, Lxh1;->c:Ljava/lang/reflect/Method;

    .line 61
    .line 62
    if-nez v0, :cond_4

    .line 63
    .line 64
    const-string v1, "TypefaceCompatApi24Impl"

    .line 65
    .line 66
    const-string v2, "Unable to collect necessary private methods.Fallback to legacy implementation."

    .line 67
    .line 68
    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    .line 70
    .line 71
    :cond_4
    if-eqz v0, :cond_5

    .line 72
    .line 73
    new-instance v0, Lxh1;

    .line 74
    .line 75
    invoke-direct {v0}, Lsh2;-><init>()V

    .line 76
    .line 77
    .line 78
    sput-object v0, Lvh1;->a:Lsh2;

    .line 79
    .line 80
    goto :goto_0

    .line 81
    :cond_5
    new-instance v0, Lwh1;

    .line 82
    .line 83
    invoke-direct {v0}, Lsh2;-><init>()V

    .line 84
    .line 85
    .line 86
    sput-object v0, Lvh1;->a:Lsh2;

    .line 87
    .line 88
    :goto_0
    new-instance v0, Llo0;

    .line 89
    .line 90
    const/16 v1, 0x10

    .line 91
    .line 92
    invoke-direct {v0, v1}, Llo0;-><init>(I)V

    .line 93
    .line 94
    .line 95
    sput-object v0, Lvh1;->b:Llo0;

    .line 96
    .line 97
    const/4 v0, 0x0

    .line 98
    sput-object v0, Lvh1;->c:Landroid/graphics/Paint;

    .line 99
    .line 100
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 101
    .line 102
    .line 103
    return-void
.end method

.method public static a(Landroid/content/Context;Lj70;Landroid/content/res/Resources;ILjava/lang/String;IILd4;)Landroid/graphics/Typeface;
    .locals 14

    .line 1
    move/from16 v4, p6

    .line 2
    .line 3
    move-object/from16 v1, p7

    .line 4
    .line 5
    instance-of v2, p1, Lm70;

    .line 6
    .line 7
    const/16 v3, 0xf

    .line 8
    .line 9
    if-eqz v2, :cond_13

    .line 10
    .line 11
    move-object v0, p1

    .line 12
    check-cast v0, Lm70;

    .line 13
    .line 14
    const-string v2, "TypefaceCompat"

    .line 15
    .line 16
    iget-object v5, v0, Lm70;->d:Ljava/lang/String;

    .line 17
    .line 18
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 19
    .line 20
    .line 21
    move-result v6

    .line 22
    const/4 v7, 0x0

    .line 23
    const/4 v8, 0x1

    .line 24
    const/4 v9, 0x0

    .line 25
    if-nez v6, :cond_0

    .line 26
    .line 27
    invoke-static {v5}, Lvh1;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    if-eqz v5, :cond_0

    .line 32
    .line 33
    goto/16 :goto_6

    .line 34
    .line 35
    :cond_0
    iget-object v5, v0, Lm70;->a:Ljava/util/ArrayList;

    .line 36
    .line 37
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 38
    .line 39
    .line 40
    move-result v6

    .line 41
    if-ne v6, v8, :cond_1

    .line 42
    .line 43
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    check-cast v2, Ld70;

    .line 48
    .line 49
    iget-object v2, v2, Ld70;->e:Ljava/lang/String;

    .line 50
    .line 51
    invoke-static {v2}, Lvh1;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    .line 52
    .line 53
    .line 54
    move-result-object v5

    .line 55
    goto/16 :goto_6

    .line 56
    .line 57
    :cond_1
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 58
    .line 59
    const/16 v10, 0x1f

    .line 60
    .line 61
    if-ge v6, v10, :cond_2

    .line 62
    .line 63
    :goto_0
    move-object v5, v7

    .line 64
    goto/16 :goto_6

    .line 65
    .line 66
    :cond_2
    move v6, v9

    .line 67
    :goto_1
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 68
    .line 69
    .line 70
    move-result v10

    .line 71
    if-ge v6, v10, :cond_4

    .line 72
    .line 73
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v10

    .line 77
    check-cast v10, Ld70;

    .line 78
    .line 79
    iget-object v10, v10, Ld70;->e:Ljava/lang/String;

    .line 80
    .line 81
    invoke-static {v10}, Lvh1;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    .line 82
    .line 83
    .line 84
    move-result-object v10

    .line 85
    if-nez v10, :cond_3

    .line 86
    .line 87
    goto :goto_0

    .line 88
    :cond_3
    add-int/lit8 v6, v6, 0x1

    .line 89
    .line 90
    goto :goto_1

    .line 91
    :cond_4
    move-object v10, v7

    .line 92
    move v6, v9

    .line 93
    :goto_2
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 94
    .line 95
    .line 96
    move-result v11

    .line 97
    if-ge v6, v11, :cond_9

    .line 98
    .line 99
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v11

    .line 103
    check-cast v11, Ld70;

    .line 104
    .line 105
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 106
    .line 107
    .line 108
    move-result v12

    .line 109
    sub-int/2addr v12, v8

    .line 110
    if-ne v6, v12, :cond_5

    .line 111
    .line 112
    iget-object v12, v11, Ld70;->f:Ljava/lang/String;

    .line 113
    .line 114
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 115
    .line 116
    .line 117
    move-result v12

    .line 118
    if-eqz v12, :cond_5

    .line 119
    .line 120
    iget-object v2, v11, Ld70;->e:Ljava/lang/String;

    .line 121
    .line 122
    invoke-virtual {v10, v2}, Landroid/graphics/Typeface$CustomFallbackBuilder;->setSystemFallback(Ljava/lang/String;)Landroid/graphics/Typeface$CustomFallbackBuilder;

    .line 123
    .line 124
    .line 125
    goto :goto_5

    .line 126
    :cond_5
    iget-object v12, v11, Ld70;->e:Ljava/lang/String;

    .line 127
    .line 128
    iget-object v13, v11, Ld70;->f:Ljava/lang/String;

    .line 129
    .line 130
    invoke-static {v12}, Lvh1;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    .line 131
    .line 132
    .line 133
    move-result-object v12

    .line 134
    invoke-static {v12}, Lvh1;->d(Landroid/graphics/Typeface;)Landroid/graphics/fonts/Font;

    .line 135
    .line 136
    .line 137
    move-result-object v12

    .line 138
    if-nez v12, :cond_6

    .line 139
    .line 140
    new-instance v5, Ljava/lang/StringBuilder;

    .line 141
    .line 142
    const-string v6, "Unable identify the primary font for "

    .line 143
    .line 144
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 145
    .line 146
    .line 147
    iget-object v6, v11, Ld70;->e:Ljava/lang/String;

    .line 148
    .line 149
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    const-string v6, ". Falling back to provider font."

    .line 153
    .line 154
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    .line 156
    .line 157
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v5

    .line 161
    invoke-static {v2, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    .line 163
    .line 164
    goto :goto_0

    .line 165
    :cond_6
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 166
    .line 167
    .line 168
    move-result v11

    .line 169
    if-nez v11, :cond_7

    .line 170
    .line 171
    :try_start_0
    new-instance v11, Landroid/graphics/fonts/FontFamily$Builder;

    .line 172
    .line 173
    new-instance v11, Landroid/graphics/fonts/Font$Builder;

    .line 174
    .line 175
    invoke-static {v12}, Lz21;->d(Landroid/graphics/fonts/Font;)Landroid/graphics/fonts/Font$Builder;

    .line 176
    .line 177
    .line 178
    move-result-object v11

    .line 179
    invoke-virtual {v11, v13}, Landroid/graphics/fonts/Font$Builder;->setFontVariationSettings(Ljava/lang/String;)Landroid/graphics/fonts/Font$Builder;

    .line 180
    .line 181
    .line 182
    move-result-object v11

    .line 183
    invoke-virtual {v11}, Landroid/graphics/fonts/Font$Builder;->build()Landroid/graphics/fonts/Font;

    .line 184
    .line 185
    .line 186
    move-result-object v11

    .line 187
    new-instance v12, Landroid/graphics/fonts/FontFamily$Builder;

    .line 188
    .line 189
    invoke-direct {v12, v11}, Landroid/graphics/fonts/FontFamily$Builder;-><init>(Landroid/graphics/fonts/Font;)V

    .line 190
    .line 191
    .line 192
    invoke-virtual {v12}, Landroid/graphics/fonts/FontFamily$Builder;->build()Landroid/graphics/fonts/FontFamily;

    .line 193
    .line 194
    .line 195
    move-result-object v11
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 196
    goto :goto_3

    .line 197
    :catch_0
    const-string v5, "Failed to clone Font instance. Fall back to provider font."

    .line 198
    .line 199
    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    .line 201
    .line 202
    goto/16 :goto_0

    .line 203
    .line 204
    :cond_7
    new-instance v11, Landroid/graphics/fonts/FontFamily$Builder;

    .line 205
    .line 206
    invoke-direct {v11, v12}, Landroid/graphics/fonts/FontFamily$Builder;-><init>(Landroid/graphics/fonts/Font;)V

    .line 207
    .line 208
    .line 209
    invoke-virtual {v11}, Landroid/graphics/fonts/FontFamily$Builder;->build()Landroid/graphics/fonts/FontFamily;

    .line 210
    .line 211
    .line 212
    move-result-object v11

    .line 213
    :goto_3
    if-nez v10, :cond_8

    .line 214
    .line 215
    new-instance v10, Landroid/graphics/Typeface$CustomFallbackBuilder;

    .line 216
    .line 217
    invoke-direct {v10, v11}, Landroid/graphics/Typeface$CustomFallbackBuilder;-><init>(Landroid/graphics/fonts/FontFamily;)V

    .line 218
    .line 219
    .line 220
    goto :goto_4

    .line 221
    :cond_8
    invoke-virtual {v10, v11}, Landroid/graphics/Typeface$CustomFallbackBuilder;->addCustomFallback(Landroid/graphics/fonts/FontFamily;)Landroid/graphics/Typeface$CustomFallbackBuilder;

    .line 222
    .line 223
    .line 224
    :goto_4
    add-int/lit8 v6, v6, 0x1

    .line 225
    .line 226
    goto/16 :goto_2

    .line 227
    .line 228
    :cond_9
    :goto_5
    invoke-virtual {v10}, Landroid/graphics/Typeface$CustomFallbackBuilder;->build()Landroid/graphics/Typeface;

    .line 229
    .line 230
    .line 231
    move-result-object v5

    .line 232
    :goto_6
    if-eqz v5, :cond_a

    .line 233
    .line 234
    new-instance p0, Landroid/os/Handler;

    .line 235
    .line 236
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 237
    .line 238
    .line 239
    move-result-object v0

    .line 240
    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 241
    .line 242
    .line 243
    new-instance v0, Lux;

    .line 244
    .line 245
    invoke-direct {v0, v3, v1, v5}, Lux;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 246
    .line 247
    .line 248
    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 249
    .line 250
    .line 251
    sget-object p0, Lvh1;->b:Llo0;

    .line 252
    .line 253
    invoke-static/range {p2 .. p6}, Lvh1;->b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;

    .line 254
    .line 255
    .line 256
    move-result-object v0

    .line 257
    invoke-virtual {p0, v0, v5}, Llo0;->b(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    .line 259
    .line 260
    return-object v5

    .line 261
    :cond_a
    iget v2, v0, Lm70;->c:I

    .line 262
    .line 263
    if-nez v2, :cond_b

    .line 264
    .line 265
    move v2, v8

    .line 266
    goto :goto_7

    .line 267
    :cond_b
    move v2, v9

    .line 268
    :goto_7
    iget v6, v0, Lm70;->b:I

    .line 269
    .line 270
    new-instance v3, Landroid/os/Handler;

    .line 271
    .line 272
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 273
    .line 274
    .line 275
    move-result-object v5

    .line 276
    invoke-direct {v3, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 277
    .line 278
    .line 279
    new-instance v5, Luh1;

    .line 280
    .line 281
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 282
    .line 283
    .line 284
    iput-object v1, v5, Luh1;->V:Ljava/lang/Object;

    .line 285
    .line 286
    iget-object v0, v0, Lm70;->a:Ljava/util/ArrayList;

    .line 287
    .line 288
    new-instance v10, Lao;

    .line 289
    .line 290
    new-instance v1, Lp00;

    .line 291
    .line 292
    invoke-direct {v1, v3, v8}, Lp00;-><init>(Landroid/os/Handler;I)V

    .line 293
    .line 294
    .line 295
    const/16 v3, 0x8

    .line 296
    .line 297
    invoke-direct {v10, v3, v5, v1}, Lao;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 298
    .line 299
    .line 300
    if-eqz v2, :cond_f

    .line 301
    .line 302
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 303
    .line 304
    .line 305
    move-result v2

    .line 306
    if-gt v2, v8, :cond_e

    .line 307
    .line 308
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 309
    .line 310
    .line 311
    move-result-object v0

    .line 312
    move-object v3, v0

    .line 313
    check-cast v3, Ld70;

    .line 314
    .line 315
    sget-object v0, Li70;->a:Llo0;

    .line 316
    .line 317
    filled-new-array {v3}, [Ljava/lang/Object;

    .line 318
    .line 319
    .line 320
    move-result-object v0

    .line 321
    new-instance v2, Ljava/util/ArrayList;

    .line 322
    .line 323
    invoke-direct {v2, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 324
    .line 325
    .line 326
    aget-object v0, v0, v9

    .line 327
    .line 328
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 329
    .line 330
    .line 331
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 332
    .line 333
    .line 334
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 335
    .line 336
    .line 337
    move-result-object v0

    .line 338
    invoke-static {v4, v0}, Li70;->a(ILjava/util/List;)Ljava/lang/String;

    .line 339
    .line 340
    .line 341
    move-result-object v0

    .line 342
    sget-object v2, Li70;->a:Llo0;

    .line 343
    .line 344
    invoke-virtual {v2, v0}, Llo0;->a(Ljava/lang/Object;)Ljava/lang/Object;

    .line 345
    .line 346
    .line 347
    move-result-object v2

    .line 348
    check-cast v2, Landroid/graphics/Typeface;

    .line 349
    .line 350
    if-eqz v2, :cond_c

    .line 351
    .line 352
    new-instance p0, Lna0;

    .line 353
    .line 354
    invoke-direct {p0, v8, v5, v2}, Lna0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 355
    .line 356
    .line 357
    invoke-virtual {v1, p0}, Lp00;->execute(Ljava/lang/Runnable;)V

    .line 358
    .line 359
    .line 360
    move-object v7, v2

    .line 361
    goto/16 :goto_b

    .line 362
    .line 363
    :cond_c
    const/4 v1, -0x1

    .line 364
    if-ne v6, v1, :cond_d

    .line 365
    .line 366
    filled-new-array {v3}, [Ljava/lang/Object;

    .line 367
    .line 368
    .line 369
    move-result-object v1

    .line 370
    new-instance v2, Ljava/util/ArrayList;

    .line 371
    .line 372
    invoke-direct {v2, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 373
    .line 374
    .line 375
    aget-object v1, v1, v9

    .line 376
    .line 377
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 378
    .line 379
    .line 380
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 381
    .line 382
    .line 383
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 384
    .line 385
    .line 386
    move-result-object v1

    .line 387
    invoke-static {v0, p0, v1, v4}, Li70;->b(Ljava/lang/String;Landroid/content/Context;Ljava/util/List;I)Lh70;

    .line 388
    .line 389
    .line 390
    move-result-object p0

    .line 391
    invoke-virtual {v10, p0}, Lao;->O(Lh70;)V

    .line 392
    .line 393
    .line 394
    iget-object v7, p0, Lh70;->a:Landroid/graphics/Typeface;

    .line 395
    .line 396
    goto/16 :goto_b

    .line 397
    .line 398
    :cond_d
    move-object v1, v0

    .line 399
    new-instance v0, Lg70;

    .line 400
    .line 401
    const/4 v5, 0x0

    .line 402
    move-object v2, p0

    .line 403
    invoke-direct/range {v0 .. v5}, Lg70;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/Object;II)V

    .line 404
    .line 405
    .line 406
    :try_start_1
    sget-object p0, Li70;->b:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 407
    .line 408
    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 409
    .line 410
    .line 411
    move-result-object p0
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_4

    .line 412
    int-to-long v0, v6

    .line 413
    :try_start_2
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 414
    .line 415
    invoke-interface {p0, v0, v1, v2}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 416
    .line 417
    .line 418
    move-result-object p0
    :try_end_2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_2 .. :try_end_2} :catch_3

    .line 419
    :try_start_3
    check-cast p0, Lh70;

    .line 420
    .line 421
    invoke-virtual {v10, p0}, Lao;->O(Lh70;)V

    .line 422
    .line 423
    .line 424
    iget-object v7, p0, Lh70;->a:Landroid/graphics/Typeface;

    .line 425
    .line 426
    goto/16 :goto_b

    .line 427
    .line 428
    :catch_1
    move-exception v0

    .line 429
    move-object p0, v0

    .line 430
    goto :goto_8

    .line 431
    :catch_2
    move-exception v0

    .line 432
    move-object p0, v0

    .line 433
    goto :goto_9

    .line 434
    :catch_3
    new-instance p0, Ljava/lang/InterruptedException;

    .line 435
    .line 436
    const-string v0, "timeout"

    .line 437
    .line 438
    invoke-direct {p0, v0}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    .line 439
    .line 440
    .line 441
    throw p0

    .line 442
    :goto_8
    throw p0

    .line 443
    :goto_9
    new-instance v0, Ljava/lang/RuntimeException;

    .line 444
    .line 445
    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 446
    .line 447
    .line 448
    throw v0
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_4

    .line 449
    :catch_4
    iget-object p0, v10, Lao;->X:Ljava/lang/Object;

    .line 450
    .line 451
    check-cast p0, Lp00;

    .line 452
    .line 453
    iget-object v0, v10, Lao;->W:Ljava/lang/Object;

    .line 454
    .line 455
    check-cast v0, Luh1;

    .line 456
    .line 457
    new-instance v1, Lc2;

    .line 458
    .line 459
    const/4 v2, -0x3

    .line 460
    invoke-direct {v1, v0, v2}, Lc2;-><init>(Luh1;I)V

    .line 461
    .line 462
    .line 463
    invoke-virtual {p0, v1}, Lp00;->execute(Ljava/lang/Runnable;)V

    .line 464
    .line 465
    .line 466
    goto/16 :goto_b

    .line 467
    .line 468
    :cond_e
    const-string p0, "Fallbacks with blocking fetches are not supported for performance reasons"

    .line 469
    .line 470
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 471
    .line 472
    .line 473
    return-object v7

    .line 474
    :cond_f
    invoke-static {v4, v0}, Li70;->a(ILjava/util/List;)Ljava/lang/String;

    .line 475
    .line 476
    .line 477
    move-result-object v2

    .line 478
    sget-object v3, Li70;->a:Llo0;

    .line 479
    .line 480
    invoke-virtual {v3, v2}, Llo0;->a(Ljava/lang/Object;)Ljava/lang/Object;

    .line 481
    .line 482
    .line 483
    move-result-object v3

    .line 484
    check-cast v3, Landroid/graphics/Typeface;

    .line 485
    .line 486
    if-eqz v3, :cond_10

    .line 487
    .line 488
    new-instance p0, Lna0;

    .line 489
    .line 490
    invoke-direct {p0, v8, v5, v3}, Lna0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 491
    .line 492
    .line 493
    invoke-virtual {v1, p0}, Lp00;->execute(Ljava/lang/Runnable;)V

    .line 494
    .line 495
    .line 496
    move-object v7, v3

    .line 497
    goto :goto_b

    .line 498
    :cond_10
    new-instance v1, Loy;

    .line 499
    .line 500
    invoke-direct {v1, v8, v10}, Loy;-><init>(ILjava/lang/Object;)V

    .line 501
    .line 502
    .line 503
    sget-object v5, Li70;->c:Ljava/lang/Object;

    .line 504
    .line 505
    monitor-enter v5

    .line 506
    :try_start_4
    sget-object v3, Li70;->d:Laa1;

    .line 507
    .line 508
    invoke-virtual {v3, v2}, Laa1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 509
    .line 510
    .line 511
    move-result-object v6

    .line 512
    check-cast v6, Ljava/util/ArrayList;

    .line 513
    .line 514
    if-eqz v6, :cond_11

    .line 515
    .line 516
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 517
    .line 518
    .line 519
    monitor-exit v5

    .line 520
    goto :goto_b

    .line 521
    :catchall_0
    move-exception v0

    .line 522
    move-object p0, v0

    .line 523
    goto :goto_c

    .line 524
    :cond_11
    new-instance v6, Ljava/util/ArrayList;

    .line 525
    .line 526
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 527
    .line 528
    .line 529
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 530
    .line 531
    .line 532
    invoke-virtual {v3, v2, v6}, Laa1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 533
    .line 534
    .line 535
    monitor-exit v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 536
    move-object v3, v0

    .line 537
    new-instance v0, Lg70;

    .line 538
    .line 539
    const/4 v5, 0x1

    .line 540
    move-object v1, v2

    .line 541
    move-object v2, p0

    .line 542
    invoke-direct/range {v0 .. v5}, Lg70;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/Object;II)V

    .line 543
    .line 544
    .line 545
    sget-object p0, Li70;->b:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 546
    .line 547
    new-instance v2, Loy;

    .line 548
    .line 549
    const/4 v3, 0x2

    .line 550
    invoke-direct {v2, v3, v1}, Loy;-><init>(ILjava/lang/Object;)V

    .line 551
    .line 552
    .line 553
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 554
    .line 555
    .line 556
    move-result-object v1

    .line 557
    if-nez v1, :cond_12

    .line 558
    .line 559
    new-instance v1, Landroid/os/Handler;

    .line 560
    .line 561
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 562
    .line 563
    .line 564
    move-result-object v3

    .line 565
    invoke-direct {v1, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 566
    .line 567
    .line 568
    goto :goto_a

    .line 569
    :cond_12
    new-instance v1, Landroid/os/Handler;

    .line 570
    .line 571
    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    .line 572
    .line 573
    .line 574
    :goto_a
    new-instance v3, Ldv;

    .line 575
    .line 576
    invoke-direct {v3}, Ldv;-><init>()V

    .line 577
    .line 578
    .line 579
    iput-object v0, v3, Ldv;->W:Ljava/lang/Object;

    .line 580
    .line 581
    iput-object v2, v3, Ldv;->X:Ljava/lang/Object;

    .line 582
    .line 583
    iput-object v1, v3, Ldv;->Y:Ljava/lang/Object;

    .line 584
    .line 585
    invoke-virtual {p0, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 586
    .line 587
    .line 588
    :goto_b
    move-object/from16 v6, p2

    .line 589
    .line 590
    goto :goto_d

    .line 591
    :goto_c
    :try_start_5
    monitor-exit v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 592
    throw p0

    .line 593
    :cond_13
    sget-object v5, Lvh1;->a:Lsh2;

    .line 594
    .line 595
    move-object v0, p1

    .line 596
    check-cast v0, Lk70;

    .line 597
    .line 598
    move-object/from16 v6, p2

    .line 599
    .line 600
    invoke-virtual {v5, p0, v0, v6, v4}, Lsh2;->a(Landroid/content/Context;Lk70;Landroid/content/res/Resources;I)Landroid/graphics/Typeface;

    .line 601
    .line 602
    .line 603
    move-result-object v7

    .line 604
    if-eqz v7, :cond_14

    .line 605
    .line 606
    new-instance p0, Landroid/os/Handler;

    .line 607
    .line 608
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 609
    .line 610
    .line 611
    move-result-object v0

    .line 612
    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 613
    .line 614
    .line 615
    new-instance v0, Lux;

    .line 616
    .line 617
    invoke-direct {v0, v3, v1, v7}, Lux;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 618
    .line 619
    .line 620
    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 621
    .line 622
    .line 623
    goto :goto_d

    .line 624
    :cond_14
    invoke-virtual {v1}, Ld4;->a()V

    .line 625
    .line 626
    .line 627
    :goto_d
    if-eqz v7, :cond_15

    .line 628
    .line 629
    sget-object p0, Lvh1;->b:Llo0;

    .line 630
    .line 631
    invoke-static/range {p2 .. p6}, Lvh1;->b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;

    .line 632
    .line 633
    .line 634
    move-result-object v0

    .line 635
    invoke-virtual {p0, v0, v7}, Llo0;->b(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 636
    .line 637
    .line 638
    :cond_15
    return-object v7
.end method

.method public static b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getResourcePackageName(I)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const/16 p0, 0x2d

    .line 14
    .line 15
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    return-object p0
.end method

.method public static c(Ljava/lang/String;)Landroid/graphics/Typeface;
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p0, :cond_1

    .line 3
    .line 4
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const/4 v1, 0x0

    .line 12
    invoke-static {p0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 17
    .line 18
    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    if-eqz p0, :cond_1

    .line 23
    .line 24
    invoke-virtual {p0, v1}, Landroid/graphics/Typeface;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    if-nez v1, :cond_1

    .line 29
    .line 30
    return-object p0

    .line 31
    :cond_1
    :goto_0
    return-object v0
.end method

.method public static d(Landroid/graphics/Typeface;)Landroid/graphics/fonts/Font;
    .locals 2

    .line 1
    sget-object v0, Lvh1;->c:Landroid/graphics/Paint;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Landroid/graphics/Paint;

    .line 6
    .line 7
    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lvh1;->c:Landroid/graphics/Paint;

    .line 11
    .line 12
    :cond_0
    const/high16 v1, 0x41200000    # 10.0f

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 15
    .line 16
    .line 17
    sget-object v0, Lvh1;->c:Landroid/graphics/Paint;

    .line 18
    .line 19
    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 20
    .line 21
    .line 22
    sget-object p0, Lvh1;->c:Landroid/graphics/Paint;

    .line 23
    .line 24
    invoke-static {p0}, Lz21;->f(Landroid/graphics/Paint;)Landroid/graphics/text/PositionedGlyphs;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-static {p0}, Lz21;->a(Landroid/graphics/text/PositionedGlyphs;)I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-nez v0, :cond_1

    .line 33
    .line 34
    const/4 p0, 0x0

    .line 35
    return-object p0

    .line 36
    :cond_1
    invoke-static {p0}, Lz21;->e(Landroid/graphics/text/PositionedGlyphs;)Landroid/graphics/fonts/Font;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    return-object p0
.end method
