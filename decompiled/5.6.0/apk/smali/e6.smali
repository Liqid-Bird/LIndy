.class public final Le6;
.super Lg6;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Le6;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final V:Li72;

.field public final W:Li72;

.field public final X:Li72;

.field public final Y:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lut1;

    .line 2
    .line 3
    const/16 v1, 0x10

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lut1;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Le6;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>([B[B[B[Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-static {p1}, Lkg2;->f(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    array-length v0, p1

    .line 5
    invoke-static {p1, v0}, Li72;->h([BI)Li72;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-static {p2}, Lkg2;->f(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    array-length v0, p2

    .line 13
    invoke-static {p2, v0}, Li72;->h([BI)Li72;

    .line 14
    .line 15
    .line 16
    move-result-object p2

    .line 17
    invoke-static {p3}, Lkg2;->f(Ljava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    array-length v0, p3

    .line 21
    invoke-static {p3, v0}, Li72;->h([BI)Li72;

    .line 22
    .line 23
    .line 24
    move-result-object p3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    .line 27
    .line 28
    iput-object p1, p0, Le6;->V:Li72;

    .line 29
    .line 30
    iput-object p2, p0, Le6;->W:Li72;

    .line 31
    .line 32
    iput-object p3, p0, Le6;->X:Li72;

    .line 33
    .line 34
    invoke-static {p4}, Lkg2;->f(Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    iput-object p4, p0, Le6;->Y:[Ljava/lang/String;

    .line 38
    .line 39
    return-void
.end method


# virtual methods
.method public final b()Lorg/json/JSONObject;
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-class v1, Lz82;

    .line 4
    .line 5
    const-class v2, Lp82;

    .line 6
    .line 7
    iget-object v3, v0, Le6;->Y:[Ljava/lang/String;

    .line 8
    .line 9
    iget-object v4, v0, Le6;->X:Li72;

    .line 10
    .line 11
    :try_start_0
    new-instance v5, Lorg/json/JSONObject;

    .line 12
    .line 13
    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 14
    .line 15
    .line 16
    iget-object v0, v0, Le6;->W:Li72;

    .line 17
    .line 18
    const-string v6, "clientDataJSON"

    .line 19
    .line 20
    invoke-virtual {v0}, Li72;->i()[B

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    invoke-static {v0}, Lvv1;->b([B)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 29
    .line 30
    .line 31
    const-string v0, "attestationObject"

    .line 32
    .line 33
    invoke-virtual {v4}, Li72;->i()[B

    .line 34
    .line 35
    .line 36
    move-result-object v6

    .line 37
    invoke-static {v6}, Lvv1;->b([B)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v6

    .line 41
    invoke-virtual {v5, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 42
    .line 43
    .line 44
    new-instance v0, Lorg/json/JSONArray;

    .line 45
    .line 46
    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 47
    .line 48
    .line 49
    const/4 v6, 0x0

    .line 50
    move v7, v6

    .line 51
    :goto_0
    array-length v8, v3

    .line 52
    if-ge v7, v8, :cond_1

    .line 53
    .line 54
    aget-object v8, v3, v7

    .line 55
    .line 56
    sget-object v9, Lcom/google/android/gms/fido/common/Transport;->HYBRID:Lcom/google/android/gms/fido/common/Transport;

    .line 57
    .line 58
    invoke-virtual {v9}, Lcom/google/android/gms/fido/common/Transport;->toString()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v9

    .line 62
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    move-result v8

    .line 66
    if-eqz v8, :cond_0

    .line 67
    .line 68
    const-string v8, "hybrid"

    .line 69
    .line 70
    invoke-virtual {v0, v7, v8}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    .line 71
    .line 72
    .line 73
    goto :goto_1

    .line 74
    :cond_0
    aget-object v8, v3, v7

    .line 75
    .line 76
    invoke-virtual {v0, v7, v8}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    .line 77
    .line 78
    .line 79
    :goto_1
    add-int/lit8 v7, v7, 0x1

    .line 80
    .line 81
    goto :goto_0

    .line 82
    :cond_1
    const-string v3, "transports"

    .line 83
    .line 84
    invoke-virtual {v5, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 85
    .line 86
    .line 87
    invoke-virtual {v4}, Li72;->i()[B

    .line 88
    .line 89
    .line 90
    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_9

    .line 91
    :try_start_1
    invoke-static {v0}, Li92;->e([B)Li92;

    .line 92
    .line 93
    .line 94
    move-result-object v0
    :try_end_1
    .catch Lf92; {:try_start_1 .. :try_end_1} :catch_8
    .catch Lr82; {:try_start_1 .. :try_end_1} :catch_8
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_9

    .line 95
    :try_start_2
    invoke-virtual {v0, v1}, Li92;->c(Ljava/lang/Class;)Li92;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    check-cast v0, Lz82;
    :try_end_2
    .catch Lf92; {:try_start_2 .. :try_end_2} :catch_8
    .catch Lr82; {:try_start_2 .. :try_end_2} :catch_7
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_9

    .line 100
    .line 101
    :try_start_3
    iget-object v0, v0, Lz82;->W:Ldx1;

    .line 102
    .line 103
    const-string v3, "authData"

    .line 104
    .line 105
    new-instance v4, Lc92;

    .line 106
    .line 107
    invoke-direct {v4, v3}, Lc92;-><init>(Ljava/lang/String;)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v0, v4}, Ldx1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    check-cast v0, Li92;

    .line 115
    .line 116
    if-eqz v0, :cond_e

    .line 117
    .line 118
    invoke-virtual {v0, v2}, Li92;->c(Ljava/lang/Class;)Li92;

    .line 119
    .line 120
    .line 121
    move-result-object v0

    .line 122
    check-cast v0, Lp82;

    .line 123
    .line 124
    iget-object v0, v0, Lp82;->V:Li72;
    :try_end_3
    .catch Lf92; {:try_start_3 .. :try_end_3} :catch_6
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_9

    .line 125
    .line 126
    :try_start_4
    iget-object v3, v0, Li72;->W:[B

    .line 127
    .line 128
    invoke-virtual {v0}, Li72;->d()I

    .line 129
    .line 130
    .line 131
    move-result v4

    .line 132
    invoke-static {v3, v6, v4}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    .line 133
    .line 134
    .line 135
    move-result-object v4

    .line 136
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    .line 137
    .line 138
    .line 139
    move-result-object v4
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_9

    .line 140
    :try_start_5
    invoke-virtual {v4}, Ljava/nio/Buffer;->position()I

    .line 141
    .line 142
    .line 143
    move-result v7

    .line 144
    const/16 v8, 0x20

    .line 145
    .line 146
    add-int/2addr v7, v8

    .line 147
    invoke-virtual {v4, v7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->get()B

    .line 151
    .line 152
    .line 153
    move-result v7

    .line 154
    and-int/lit8 v7, v7, 0x40

    .line 155
    .line 156
    if-eqz v7, :cond_d

    .line 157
    .line 158
    invoke-virtual {v4}, Ljava/nio/Buffer;->position()I

    .line 159
    .line 160
    .line 161
    move-result v7

    .line 162
    add-int/lit8 v7, v7, 0x4

    .line 163
    .line 164
    invoke-virtual {v4, v7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 165
    .line 166
    .line 167
    invoke-virtual {v4}, Ljava/nio/Buffer;->position()I

    .line 168
    .line 169
    .line 170
    move-result v7

    .line 171
    add-int/lit8 v7, v7, 0x10

    .line 172
    .line 173
    invoke-virtual {v4, v7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 174
    .line 175
    .line 176
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getShort()S

    .line 177
    .line 178
    .line 179
    move-result v7

    .line 180
    invoke-virtual {v4}, Ljava/nio/Buffer;->position()I

    .line 181
    .line 182
    .line 183
    move-result v9

    .line 184
    add-int/2addr v9, v7

    .line 185
    invoke-virtual {v4, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_9

    .line 186
    .line 187
    .line 188
    :try_start_6
    invoke-virtual {v4}, Ljava/nio/Buffer;->position()I

    .line 189
    .line 190
    .line 191
    move-result v4

    .line 192
    array-length v7, v3
    :try_end_6
    .catch Lf92; {:try_start_6 .. :try_end_6} :catch_4
    .catch Lr82; {:try_start_6 .. :try_end_6} :catch_4
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_9

    .line 193
    :try_start_7
    invoke-virtual {v0}, Li72;->d()I

    .line 194
    .line 195
    .line 196
    move-result v9

    .line 197
    invoke-static {v4, v7, v9}, Li72;->g(III)I

    .line 198
    .line 199
    .line 200
    move-result v7

    .line 201
    if-nez v7, :cond_2

    .line 202
    .line 203
    sget-object v3, Li72;->X:Li72;

    .line 204
    .line 205
    goto :goto_2

    .line 206
    :cond_2
    new-instance v9, Lb72;

    .line 207
    .line 208
    invoke-direct {v9, v3, v4, v7}, Lb72;-><init>([BII)V
    :try_end_7
    .catch Lf92; {:try_start_7 .. :try_end_7} :catch_4
    .catch Lr82; {:try_start_7 .. :try_end_7} :catch_2
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_9

    .line 209
    .line 210
    .line 211
    move-object v3, v9

    .line 212
    :goto_2
    :try_start_8
    invoke-virtual {v3}, Li72;->f()Ljava/io/ByteArrayInputStream;

    .line 213
    .line 214
    .line 215
    move-result-object v3
    :try_end_8
    .catch Lf92; {:try_start_8 .. :try_end_8} :catch_4
    .catch Lr82; {:try_start_8 .. :try_end_8} :catch_4
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_8} :catch_9

    .line 216
    :try_start_9
    new-instance v4, Lq92;

    .line 217
    .line 218
    invoke-direct {v4, v3}, Lq92;-><init>(Ljava/io/ByteArrayInputStream;)V
    :try_end_9
    .catch Lf92; {:try_start_9 .. :try_end_9} :catch_4
    .catch Lr82; {:try_start_9 .. :try_end_9} :catch_2
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_9} :catch_9

    .line 219
    .line 220
    .line 221
    :try_start_a
    invoke-static {v4}, Lgk2;->a(Lq92;)Li92;

    .line 222
    .line 223
    .line 224
    move-result-object v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 225
    :try_start_b
    invoke-virtual {v4}, Lq92;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_0
    .catch Lf92; {:try_start_b .. :try_end_b} :catch_4
    .catch Lorg/json/JSONException; {:try_start_b .. :try_end_b} :catch_9

    .line 226
    .line 227
    .line 228
    :catch_0
    :try_start_c
    invoke-virtual {v3, v1}, Li92;->c(Ljava/lang/Class;)Li92;

    .line 229
    .line 230
    .line 231
    move-result-object v1

    .line 232
    check-cast v1, Lz82;
    :try_end_c
    .catch Lf92; {:try_start_c .. :try_end_c} :catch_4
    .catch Lr82; {:try_start_c .. :try_end_c} :catch_2
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_c} :catch_9

    .line 233
    .line 234
    :try_start_d
    iget-object v1, v1, Lz82;->W:Ldx1;

    .line 235
    .line 236
    new-instance v3, Lu82;

    .line 237
    .line 238
    const-wide/16 v9, 0x3

    .line 239
    .line 240
    invoke-direct {v3, v9, v10}, Lu82;-><init>(J)V

    .line 241
    .line 242
    .line 243
    invoke-virtual {v1, v3}, Ldx1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    .line 245
    .line 246
    move-result-object v3

    .line 247
    check-cast v3, Li92;

    .line 248
    .line 249
    new-instance v4, Lu82;

    .line 250
    .line 251
    const-wide/16 v9, 0x1

    .line 252
    .line 253
    invoke-direct {v4, v9, v10}, Lu82;-><init>(J)V

    .line 254
    .line 255
    .line 256
    invoke-virtual {v1, v4}, Ldx1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 257
    .line 258
    .line 259
    move-result-object v4

    .line 260
    check-cast v4, Li92;
    :try_end_d
    .catch Lorg/json/JSONException; {:try_start_d .. :try_end_d} :catch_9

    .line 261
    .line 262
    const-string v7, "COSE key missing required fields"

    .line 263
    .line 264
    if-eqz v3, :cond_c

    .line 265
    .line 266
    if-eqz v4, :cond_c

    .line 267
    .line 268
    :try_start_e
    const-class v11, Lu82;

    .line 269
    .line 270
    invoke-virtual {v3, v11}, Li92;->c(Ljava/lang/Class;)Li92;

    .line 271
    .line 272
    .line 273
    move-result-object v3

    .line 274
    check-cast v3, Lu82;

    .line 275
    .line 276
    iget-wide v12, v3, Lu82;->V:J

    .line 277
    .line 278
    invoke-virtual {v4, v11}, Li92;->c(Ljava/lang/Class;)Li92;

    .line 279
    .line 280
    .line 281
    move-result-object v3

    .line 282
    check-cast v3, Lu82;

    .line 283
    .line 284
    iget-wide v3, v3, Lu82;->V:J

    .line 285
    .line 286
    cmp-long v14, v3, v9

    .line 287
    .line 288
    const/4 v15, 0x0

    .line 289
    const-wide/16 v16, 0x2

    .line 290
    .line 291
    if-eqz v14, :cond_3

    .line 292
    .line 293
    cmp-long v3, v3, v16

    .line 294
    .line 295
    if-nez v3, :cond_9

    .line 296
    .line 297
    move-wide/from16 v3, v16

    .line 298
    .line 299
    :cond_3
    new-instance v14, Lu82;

    .line 300
    .line 301
    move-wide/from16 v18, v9

    .line 302
    .line 303
    const-wide/16 v9, -0x1

    .line 304
    .line 305
    invoke-direct {v14, v9, v10}, Lu82;-><init>(J)V

    .line 306
    .line 307
    .line 308
    invoke-virtual {v1, v14}, Ldx1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    .line 310
    .line 311
    move-result-object v9

    .line 312
    check-cast v9, Li92;

    .line 313
    .line 314
    if-eqz v9, :cond_b

    .line 315
    .line 316
    invoke-virtual {v9, v11}, Li92;->c(Ljava/lang/Class;)Li92;

    .line 317
    .line 318
    .line 319
    move-result-object v9

    .line 320
    check-cast v9, Lu82;

    .line 321
    .line 322
    iget-wide v9, v9, Lu82;->V:J
    :try_end_e
    .catch Lf92; {:try_start_e .. :try_end_e} :catch_1
    .catch Lorg/json/JSONException; {:try_start_e .. :try_end_e} :catch_9

    .line 323
    .line 324
    cmp-long v11, v3, v16

    .line 325
    .line 326
    const-string v14, "COSE coordinates are the wrong size"

    .line 327
    .line 328
    move-object/from16 v16, v7

    .line 329
    .line 330
    const-wide/16 v6, -0x2

    .line 331
    .line 332
    if-nez v11, :cond_6

    .line 333
    .line 334
    cmp-long v11, v9, v18

    .line 335
    .line 336
    if-nez v11, :cond_6

    .line 337
    .line 338
    :try_start_f
    new-instance v3, Lu82;

    .line 339
    .line 340
    invoke-direct {v3, v6, v7}, Lu82;-><init>(J)V

    .line 341
    .line 342
    .line 343
    invoke-virtual {v1, v3}, Ldx1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 344
    .line 345
    .line 346
    move-result-object v3

    .line 347
    check-cast v3, Li92;

    .line 348
    .line 349
    new-instance v4, Lu82;

    .line 350
    .line 351
    const-wide/16 v6, -0x3

    .line 352
    .line 353
    invoke-direct {v4, v6, v7}, Lu82;-><init>(J)V

    .line 354
    .line 355
    .line 356
    invoke-virtual {v1, v4}, Ldx1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 357
    .line 358
    .line 359
    move-result-object v1

    .line 360
    check-cast v1, Li92;

    .line 361
    .line 362
    if-eqz v3, :cond_5

    .line 363
    .line 364
    if-eqz v1, :cond_5

    .line 365
    .line 366
    invoke-virtual {v3, v2}, Li92;->c(Ljava/lang/Class;)Li92;

    .line 367
    .line 368
    .line 369
    move-result-object v3

    .line 370
    check-cast v3, Lp82;

    .line 371
    .line 372
    iget-object v3, v3, Lp82;->V:Li72;

    .line 373
    .line 374
    invoke-virtual {v1, v2}, Li92;->c(Ljava/lang/Class;)Li92;

    .line 375
    .line 376
    .line 377
    move-result-object v1

    .line 378
    check-cast v1, Lp82;

    .line 379
    .line 380
    iget-object v1, v1, Lp82;->V:Li72;

    .line 381
    .line 382
    iget-object v2, v3, Li72;->W:[B

    .line 383
    .line 384
    array-length v2, v2

    .line 385
    if-ne v2, v8, :cond_4

    .line 386
    .line 387
    iget-object v2, v1, Li72;->W:[B

    .line 388
    .line 389
    array-length v2, v2

    .line 390
    if-ne v2, v8, :cond_4

    .line 391
    .line 392
    const-string v2, "MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAE"

    .line 393
    .line 394
    const/4 v4, 0x0

    .line 395
    invoke-static {v2, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 396
    .line 397
    .line 398
    move-result-object v2

    .line 399
    invoke-virtual {v3}, Li72;->i()[B

    .line 400
    .line 401
    .line 402
    move-result-object v3

    .line 403
    invoke-virtual {v1}, Li72;->i()[B

    .line 404
    .line 405
    .line 406
    move-result-object v1

    .line 407
    filled-new-array {v2, v3, v1}, [[B

    .line 408
    .line 409
    .line 410
    move-result-object v1

    .line 411
    invoke-static {v1}, Lbk2;->a([[B)[B

    .line 412
    .line 413
    .line 414
    move-result-object v15

    .line 415
    goto :goto_3

    .line 416
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 417
    .line 418
    invoke-direct {v0, v14}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 419
    .line 420
    .line 421
    throw v0

    .line 422
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 423
    .line 424
    move-object/from16 v11, v16

    .line 425
    .line 426
    invoke-direct {v0, v11}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 427
    .line 428
    .line 429
    throw v0

    .line 430
    :cond_6
    move-object/from16 v11, v16

    .line 431
    .line 432
    cmp-long v3, v3, v18

    .line 433
    .line 434
    if-nez v3, :cond_9

    .line 435
    .line 436
    const-wide/16 v3, 0x6

    .line 437
    .line 438
    cmp-long v3, v9, v3

    .line 439
    .line 440
    if-nez v3, :cond_9

    .line 441
    .line 442
    new-instance v3, Lu82;

    .line 443
    .line 444
    invoke-direct {v3, v6, v7}, Lu82;-><init>(J)V

    .line 445
    .line 446
    .line 447
    invoke-virtual {v1, v3}, Ldx1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 448
    .line 449
    .line 450
    move-result-object v1

    .line 451
    check-cast v1, Li92;

    .line 452
    .line 453
    if-eqz v1, :cond_8

    .line 454
    .line 455
    invoke-virtual {v1, v2}, Li92;->c(Ljava/lang/Class;)Li92;

    .line 456
    .line 457
    .line 458
    move-result-object v1

    .line 459
    check-cast v1, Lp82;

    .line 460
    .line 461
    iget-object v1, v1, Lp82;->V:Li72;

    .line 462
    .line 463
    iget-object v2, v1, Li72;->W:[B

    .line 464
    .line 465
    array-length v2, v2

    .line 466
    if-ne v2, v8, :cond_7

    .line 467
    .line 468
    const-string v2, "MCowBQYDK2VwAyEA"

    .line 469
    .line 470
    const/4 v4, 0x0

    .line 471
    invoke-static {v2, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 472
    .line 473
    .line 474
    move-result-object v2

    .line 475
    invoke-virtual {v1}, Li72;->i()[B

    .line 476
    .line 477
    .line 478
    move-result-object v1

    .line 479
    filled-new-array {v2, v1}, [[B

    .line 480
    .line 481
    .line 482
    move-result-object v1

    .line 483
    invoke-static {v1}, Lbk2;->a([[B)[B

    .line 484
    .line 485
    .line 486
    move-result-object v15

    .line 487
    goto :goto_3

    .line 488
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 489
    .line 490
    invoke-direct {v0, v14}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 491
    .line 492
    .line 493
    throw v0

    .line 494
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 495
    .line 496
    invoke-direct {v0, v11}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 497
    .line 498
    .line 499
    throw v0
    :try_end_f
    .catch Lf92; {:try_start_f .. :try_end_f} :catch_1
    .catch Lorg/json/JSONException; {:try_start_f .. :try_end_f} :catch_9

    .line 500
    :cond_9
    :goto_3
    :try_start_10
    const-string v1, "authenticatorData"

    .line 501
    .line 502
    invoke-virtual {v0}, Li72;->i()[B

    .line 503
    .line 504
    .line 505
    move-result-object v0

    .line 506
    invoke-static {v0}, Lvv1;->b([B)Ljava/lang/String;

    .line 507
    .line 508
    .line 509
    move-result-object v0

    .line 510
    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 511
    .line 512
    .line 513
    const-string v0, "publicKeyAlgorithm"

    .line 514
    .line 515
    invoke-virtual {v5, v0, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 516
    .line 517
    .line 518
    if-eqz v15, :cond_a

    .line 519
    .line 520
    const-string v0, "publicKey"

    .line 521
    .line 522
    const/16 v1, 0xb

    .line 523
    .line 524
    invoke-static {v15, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 525
    .line 526
    .line 527
    move-result-object v1

    .line 528
    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_10 .. :try_end_10} :catch_9

    .line 529
    .line 530
    .line 531
    :cond_a
    return-object v5

    .line 532
    :cond_b
    move-object v11, v7

    .line 533
    :try_start_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 534
    .line 535
    invoke-direct {v0, v11}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 536
    .line 537
    .line 538
    throw v0
    :try_end_11
    .catch Lf92; {:try_start_11 .. :try_end_11} :catch_1
    .catch Lorg/json/JSONException; {:try_start_11 .. :try_end_11} :catch_9

    .line 539
    :catch_1
    move-exception v0

    .line 540
    :try_start_12
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 541
    .line 542
    const-string v2, "COSE key ill-formed"

    .line 543
    .line 544
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 545
    .line 546
    .line 547
    throw v1

    .line 548
    :cond_c
    move-object v11, v7

    .line 549
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 550
    .line 551
    invoke-direct {v0, v11}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 552
    .line 553
    .line 554
    throw v0
    :try_end_12
    .catch Lorg/json/JSONException; {:try_start_12 .. :try_end_12} :catch_9

    .line 555
    :catch_2
    move-exception v0

    .line 556
    goto :goto_4

    .line 557
    :catchall_0
    move-exception v0

    .line 558
    :try_start_13
    invoke-virtual {v4}, Lq92;->close()V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_3
    .catch Lf92; {:try_start_13 .. :try_end_13} :catch_4
    .catch Lorg/json/JSONException; {:try_start_13 .. :try_end_13} :catch_9

    .line 559
    .line 560
    .line 561
    :catch_3
    :try_start_14
    throw v0
    :try_end_14
    .catch Lf92; {:try_start_14 .. :try_end_14} :catch_4
    .catch Lr82; {:try_start_14 .. :try_end_14} :catch_2
    .catch Lorg/json/JSONException; {:try_start_14 .. :try_end_14} :catch_9

    .line 562
    :catch_4
    move-exception v0

    .line 563
    :goto_4
    :try_start_15
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 564
    .line 565
    const-string v2, "failed to parse COSE key"

    .line 566
    .line 567
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 568
    .line 569
    .line 570
    throw v1
    :try_end_15
    .catch Lorg/json/JSONException; {:try_start_15 .. :try_end_15} :catch_9

    .line 571
    :cond_d
    :try_start_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 572
    .line 573
    const-string v1, "authData does not include credential data"

    .line 574
    .line 575
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 576
    .line 577
    .line 578
    throw v0
    :try_end_16
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16 .. :try_end_16} :catch_5
    .catch Lorg/json/JSONException; {:try_start_16 .. :try_end_16} :catch_9

    .line 579
    :catch_5
    move-exception v0

    .line 580
    :try_start_17
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 581
    .line 582
    const-string v2, "ill-formed authenticator data"

    .line 583
    .line 584
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 585
    .line 586
    .line 587
    throw v1
    :try_end_17
    .catch Lorg/json/JSONException; {:try_start_17 .. :try_end_17} :catch_9

    .line 588
    :cond_e
    :try_start_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 589
    .line 590
    const-string v1, "attestation object missing authData"

    .line 591
    .line 592
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 593
    .line 594
    .line 595
    throw v0
    :try_end_18
    .catch Lf92; {:try_start_18 .. :try_end_18} :catch_6
    .catch Lorg/json/JSONException; {:try_start_18 .. :try_end_18} :catch_9

    .line 596
    :catch_6
    move-exception v0

    .line 597
    :try_start_19
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 598
    .line 599
    const-string v2, "authData value has wrong type"

    .line 600
    .line 601
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 602
    .line 603
    .line 604
    throw v1

    .line 605
    :catch_7
    move-exception v0

    .line 606
    goto :goto_5

    .line 607
    :catch_8
    move-exception v0

    .line 608
    :goto_5
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 609
    .line 610
    const-string v2, "failed to parse attestation object"

    .line 611
    .line 612
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 613
    .line 614
    .line 615
    throw v1
    :try_end_19
    .catch Lorg/json/JSONException; {:try_start_19 .. :try_end_19} :catch_9

    .line 616
    :catch_9
    move-exception v0

    .line 617
    new-instance v1, Ljava/lang/RuntimeException;

    .line 618
    .line 619
    const-string v2, "Error encoding AuthenticatorAttestationResponse to JSON object"

    .line 620
    .line 621
    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 622
    .line 623
    .line 624
    throw v1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    .line 1
    instance-of v0, p1, Le6;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    check-cast p1, Le6;

    .line 7
    .line 8
    iget-object v0, p0, Le6;->V:Li72;

    .line 9
    .line 10
    iget-object v1, p1, Le6;->V:Li72;

    .line 11
    .line 12
    invoke-static {v0, v1}, Ldg2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    iget-object v0, p0, Le6;->W:Li72;

    .line 19
    .line 20
    iget-object v1, p1, Le6;->W:Li72;

    .line 21
    .line 22
    invoke-static {v0, v1}, Ldg2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_1

    .line 27
    .line 28
    iget-object p0, p0, Le6;->X:Li72;

    .line 29
    .line 30
    iget-object p1, p1, Le6;->X:Li72;

    .line 31
    .line 32
    invoke-static {p0, p1}, Ldg2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    if-eqz p0, :cond_1

    .line 37
    .line 38
    const/4 p0, 0x1

    .line 39
    return p0

    .line 40
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 41
    return p0
.end method

.method public final hashCode()I
    .locals 2

    .line 1
    iget-object v0, p0, Le6;->V:Li72;

    .line 2
    .line 3
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iget-object v1, p0, Le6;->W:Li72;

    .line 16
    .line 17
    filled-new-array {v1}, [Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    iget-object p0, p0, Le6;->X:Li72;

    .line 30
    .line 31
    filled-new-array {p0}, [Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 36
    .line 37
    .line 38
    move-result p0

    .line 39
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 48
    .line 49
    .line 50
    move-result p0

    .line 51
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Le31;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    const/16 v2, 0x10

    .line 12
    .line 13
    invoke-direct {v1, v0, v2}, Le31;-><init>(Ljava/lang/String;I)V

    .line 14
    .line 15
    .line 16
    sget-object v0, Lv52;->d:Lp52;

    .line 17
    .line 18
    iget-object v2, p0, Le6;->V:Li72;

    .line 19
    .line 20
    invoke-virtual {v2}, Li72;->i()[B

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    array-length v3, v2

    .line 25
    invoke-virtual {v0, v2, v3}, Lv52;->c([BI)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    const-string v3, "keyHandle"

    .line 30
    .line 31
    invoke-virtual {v1, v3, v2}, Le31;->u(Ljava/lang/String;Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    iget-object v2, p0, Le6;->W:Li72;

    .line 35
    .line 36
    invoke-virtual {v2}, Li72;->i()[B

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    array-length v3, v2

    .line 41
    invoke-virtual {v0, v2, v3}, Lv52;->c([BI)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    const-string v3, "clientDataJSON"

    .line 46
    .line 47
    invoke-virtual {v1, v3, v2}, Le31;->u(Ljava/lang/String;Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    iget-object v2, p0, Le6;->X:Li72;

    .line 51
    .line 52
    invoke-virtual {v2}, Li72;->i()[B

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    array-length v3, v2

    .line 57
    invoke-virtual {v0, v2, v3}, Lv52;->c([BI)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    const-string v2, "attestationObject"

    .line 62
    .line 63
    invoke-virtual {v1, v2, v0}, Le31;->u(Ljava/lang/String;Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    const-string v0, "transports"

    .line 67
    .line 68
    iget-object p0, p0, Le6;->Y:[Ljava/lang/String;

    .line 69
    .line 70
    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    invoke-virtual {v1, v0, p0}, Le31;->u(Ljava/lang/String;Ljava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v1}, Le31;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    return-object p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 1
    const/16 p2, 0x4f45

    .line 2
    .line 3
    invoke-static {p2, p1}, Lxg2;->k(ILandroid/os/Parcel;)I

    .line 4
    .line 5
    .line 6
    move-result p2

    .line 7
    iget-object v0, p0, Le6;->V:Li72;

    .line 8
    .line 9
    invoke-virtual {v0}, Li72;->i()[B

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-static {p1, v1, v0}, Lxg2;->b(Landroid/os/Parcel;I[B)V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Le6;->W:Li72;

    .line 18
    .line 19
    invoke-virtual {v0}, Li72;->i()[B

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const/4 v1, 0x3

    .line 24
    invoke-static {p1, v1, v0}, Lxg2;->b(Landroid/os/Parcel;I[B)V

    .line 25
    .line 26
    .line 27
    iget-object v0, p0, Le6;->X:Li72;

    .line 28
    .line 29
    invoke-virtual {v0}, Li72;->i()[B

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    const/4 v1, 0x4

    .line 34
    invoke-static {p1, v1, v0}, Lxg2;->b(Landroid/os/Parcel;I[B)V

    .line 35
    .line 36
    .line 37
    const/4 v0, 0x5

    .line 38
    iget-object p0, p0, Le6;->Y:[Ljava/lang/String;

    .line 39
    .line 40
    invoke-static {p1, v0, p0}, Lxg2;->f(Landroid/os/Parcel;I[Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    invoke-static {p2, p1}, Lxg2;->l(ILandroid/os/Parcel;)V

    .line 44
    .line 45
    .line 46
    return-void
.end method
