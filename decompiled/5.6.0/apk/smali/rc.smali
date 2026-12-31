.class public final Lrc;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic Z:I

.field public final synthetic a0:Ljava/lang/String;

.field public final synthetic b0:Ltc;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ltc;Lkotlin/coroutines/Continuation;I)V
    .locals 0

    .line 1
    iput p4, p0, Lrc;->Z:I

    .line 2
    .line 3
    iput-object p1, p0, Lrc;->a0:Ljava/lang/String;

    .line 4
    .line 5
    iput-object p2, p0, Lrc;->b0:Ltc;

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    invoke-direct {p0, p1, p3}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    iget p1, p0, Lrc;->Z:I

    .line 2
    .line 3
    iget-object v0, p0, Lrc;->b0:Ltc;

    .line 4
    .line 5
    iget-object p0, p0, Lrc;->a0:Ljava/lang/String;

    .line 6
    .line 7
    packed-switch p1, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    new-instance p1, Lrc;

    .line 11
    .line 12
    const/4 v1, 0x1

    .line 13
    invoke-direct {p1, p0, v0, p2, v1}, Lrc;-><init>(Ljava/lang/String;Ltc;Lkotlin/coroutines/Continuation;I)V

    .line 14
    .line 15
    .line 16
    return-object p1

    .line 17
    :pswitch_0
    new-instance p1, Lrc;

    .line 18
    .line 19
    const/4 v1, 0x0

    .line 20
    invoke-direct {p1, p0, v0, p2, v1}, Lrc;-><init>(Ljava/lang/String;Ltc;Lkotlin/coroutines/Continuation;I)V

    .line 21
    .line 22
    .line 23
    return-object p1

    .line 24
    nop

    .line 25
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lrc;->Z:I

    .line 2
    .line 3
    check-cast p1, Lup;

    .line 4
    .line 5
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p1, p2}, Lrc;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lrc;

    .line 15
    .line 16
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Lrc;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :pswitch_0
    invoke-virtual {p0, p1, p2}, Lrc;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Lrc;

    .line 28
    .line 29
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 30
    .line 31
    invoke-virtual {p0, p1}, Lrc;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0

    .line 36
    nop

    .line 37
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lrc;->Z:I

    .line 4
    .line 5
    iget-object v2, v0, Lrc;->b0:Ltc;

    .line 6
    .line 7
    iget-object v3, v0, Lrc;->a0:Ljava/lang/String;

    .line 8
    .line 9
    const-string v4, "CXCP"

    .line 10
    .line 11
    const/4 v6, 0x1

    .line 12
    const-string v8, "Failed to execute call: Camera encountered an error: "

    .line 13
    .line 14
    const/4 v9, 0x3

    .line 15
    const/4 v10, 0x2

    .line 16
    const/4 v11, 0x4

    .line 17
    const/4 v12, 0x5

    .line 18
    const-string v13, "Unexpected CameraAccessException: "

    .line 19
    .line 20
    const-string v5, "Failed to execute call: Camera may be closed"

    .line 21
    .line 22
    const-string v14, "Failed to execute call: Unexpected exception: "

    .line 23
    .line 24
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    packed-switch v1, :pswitch_data_0

    .line 28
    .line 29
    .line 30
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 31
    .line 32
    .line 33
    iget-object v1, v2, Ltc;->a:Lly0;

    .line 34
    .line 35
    iget-object v2, v2, Ltc;->c:Lyc;

    .line 36
    .line 37
    :try_start_0
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    check-cast v0, Landroid/hardware/camera2/CameraManager;

    .line 42
    .line 43
    invoke-static {v0, v3}, Lu3;->p(Landroid/hardware/camera2/CameraManager;Ljava/lang/String;)Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 48
    .line 49
    .line 50
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 51
    goto/16 :goto_3

    .line 52
    .line 53
    :catch_0
    move-exception v0

    .line 54
    instance-of v7, v0, Landroid/hardware/camera2/CameraAccessException;

    .line 55
    .line 56
    if-eqz v7, :cond_5

    .line 57
    .line 58
    new-instance v7, Ljava/lang/StringBuilder;

    .line 59
    .line 60
    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v15

    .line 67
    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v7

    .line 74
    invoke-static {v4, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    .line 76
    .line 77
    check-cast v0, Landroid/hardware/camera2/CameraAccessException;

    .line 78
    .line 79
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraAccessException;->getReason()I

    .line 80
    .line 81
    .line 82
    move-result v7

    .line 83
    if-eq v7, v6, :cond_4

    .line 84
    .line 85
    if-eq v7, v10, :cond_3

    .line 86
    .line 87
    if-eq v7, v9, :cond_2

    .line 88
    .line 89
    if-eq v7, v11, :cond_1

    .line 90
    .line 91
    if-eq v7, v12, :cond_0

    .line 92
    .line 93
    new-instance v7, Ljava/lang/StringBuilder;

    .line 94
    .line 95
    invoke-direct {v7, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 99
    .line 100
    .line 101
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v0

    .line 105
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    .line 107
    .line 108
    const/16 v0, 0xb

    .line 109
    .line 110
    goto :goto_0

    .line 111
    :cond_0
    move v0, v10

    .line 112
    goto :goto_0

    .line 113
    :cond_1
    move v0, v6

    .line 114
    goto :goto_0

    .line 115
    :cond_2
    const/4 v0, 0x0

    .line 116
    goto :goto_0

    .line 117
    :cond_3
    const/4 v0, 0x6

    .line 118
    goto :goto_0

    .line 119
    :cond_4
    move v0, v9

    .line 120
    :goto_0
    invoke-virtual {v2, v0, v3, v6}, Lyc;->a(ILjava/lang/String;Z)V

    .line 121
    .line 122
    .line 123
    :goto_1
    const/4 v0, 0x0

    .line 124
    goto :goto_3

    .line 125
    :cond_5
    instance-of v7, v0, Ljava/lang/IllegalArgumentException;

    .line 126
    .line 127
    if-nez v7, :cond_8

    .line 128
    .line 129
    instance-of v7, v0, Ljava/lang/SecurityException;

    .line 130
    .line 131
    if-nez v7, :cond_8

    .line 132
    .line 133
    instance-of v7, v0, Ljava/lang/UnsupportedOperationException;

    .line 134
    .line 135
    if-nez v7, :cond_8

    .line 136
    .line 137
    instance-of v7, v0, Ljava/lang/NullPointerException;

    .line 138
    .line 139
    if-eqz v7, :cond_6

    .line 140
    .line 141
    goto :goto_2

    .line 142
    :cond_6
    instance-of v7, v0, Ljava/lang/IllegalStateException;

    .line 143
    .line 144
    if-eqz v7, :cond_7

    .line 145
    .line 146
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    .line 148
    .line 149
    goto :goto_1

    .line 150
    :cond_7
    throw v0

    .line 151
    :cond_8
    :goto_2
    new-instance v7, Ljava/lang/StringBuilder;

    .line 152
    .line 153
    invoke-direct {v7, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 154
    .line 155
    .line 156
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object v0

    .line 160
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    .line 162
    .line 163
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v0

    .line 167
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    .line 169
    .line 170
    const/4 v7, 0x0

    .line 171
    const/16 v15, 0x9

    .line 172
    .line 173
    invoke-virtual {v2, v15, v3, v7}, Lyc;->a(ILjava/lang/String;Z)V

    .line 174
    .line 175
    .line 176
    goto :goto_1

    .line 177
    :goto_3
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 178
    .line 179
    invoke-static {v0, v7}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 180
    .line 181
    .line 182
    move-result v0

    .line 183
    if-nez v0, :cond_a

    .line 184
    .line 185
    :cond_9
    const/4 v5, 0x0

    .line 186
    goto/16 :goto_8

    .line 187
    .line 188
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    .line 189
    .line 190
    const-string v7, "Initializing CameraDeviceSetup for "

    .line 191
    .line 192
    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    invoke-static {v3}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object v7

    .line 199
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 200
    .line 201
    .line 202
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 203
    .line 204
    .line 205
    move-result-object v0

    .line 206
    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    .line 208
    .line 209
    :try_start_1
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 210
    .line 211
    .line 212
    move-result-object v0

    .line 213
    check-cast v0, Landroid/hardware/camera2/CameraManager;

    .line 214
    .line 215
    invoke-static {v0, v3}, Lu3;->c(Landroid/hardware/camera2/CameraManager;Ljava/lang/String;)Landroid/hardware/camera2/CameraDevice$CameraDeviceSetup;

    .line 216
    .line 217
    .line 218
    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 219
    goto/16 :goto_7

    .line 220
    .line 221
    :catch_1
    move-exception v0

    .line 222
    instance-of v1, v0, Landroid/hardware/camera2/CameraAccessException;

    .line 223
    .line 224
    if-eqz v1, :cond_10

    .line 225
    .line 226
    new-instance v1, Ljava/lang/StringBuilder;

    .line 227
    .line 228
    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 229
    .line 230
    .line 231
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 232
    .line 233
    .line 234
    move-result-object v5

    .line 235
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    .line 237
    .line 238
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 239
    .line 240
    .line 241
    move-result-object v1

    .line 242
    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    .line 244
    .line 245
    check-cast v0, Landroid/hardware/camera2/CameraAccessException;

    .line 246
    .line 247
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraAccessException;->getReason()I

    .line 248
    .line 249
    .line 250
    move-result v1

    .line 251
    if-eq v1, v6, :cond_f

    .line 252
    .line 253
    if-eq v1, v10, :cond_e

    .line 254
    .line 255
    if-eq v1, v9, :cond_d

    .line 256
    .line 257
    if-eq v1, v11, :cond_c

    .line 258
    .line 259
    if-eq v1, v12, :cond_b

    .line 260
    .line 261
    new-instance v1, Ljava/lang/StringBuilder;

    .line 262
    .line 263
    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 264
    .line 265
    .line 266
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 267
    .line 268
    .line 269
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 270
    .line 271
    .line 272
    move-result-object v0

    .line 273
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    .line 275
    .line 276
    const/16 v7, 0xb

    .line 277
    .line 278
    goto :goto_4

    .line 279
    :cond_b
    move v7, v10

    .line 280
    goto :goto_4

    .line 281
    :cond_c
    move v7, v6

    .line 282
    goto :goto_4

    .line 283
    :cond_d
    const/4 v7, 0x0

    .line 284
    goto :goto_4

    .line 285
    :cond_e
    const/4 v7, 0x6

    .line 286
    goto :goto_4

    .line 287
    :cond_f
    move v7, v9

    .line 288
    :goto_4
    invoke-virtual {v2, v7, v3, v6}, Lyc;->a(ILjava/lang/String;Z)V

    .line 289
    .line 290
    .line 291
    :goto_5
    const/4 v0, 0x0

    .line 292
    goto :goto_7

    .line 293
    :cond_10
    instance-of v1, v0, Ljava/lang/IllegalArgumentException;

    .line 294
    .line 295
    if-nez v1, :cond_13

    .line 296
    .line 297
    instance-of v1, v0, Ljava/lang/SecurityException;

    .line 298
    .line 299
    if-nez v1, :cond_13

    .line 300
    .line 301
    instance-of v1, v0, Ljava/lang/UnsupportedOperationException;

    .line 302
    .line 303
    if-nez v1, :cond_13

    .line 304
    .line 305
    instance-of v1, v0, Ljava/lang/NullPointerException;

    .line 306
    .line 307
    if-eqz v1, :cond_11

    .line 308
    .line 309
    goto :goto_6

    .line 310
    :cond_11
    instance-of v1, v0, Ljava/lang/IllegalStateException;

    .line 311
    .line 312
    if-eqz v1, :cond_12

    .line 313
    .line 314
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    .line 316
    .line 317
    goto :goto_5

    .line 318
    :cond_12
    throw v0

    .line 319
    :cond_13
    :goto_6
    new-instance v1, Ljava/lang/StringBuilder;

    .line 320
    .line 321
    invoke-direct {v1, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 322
    .line 323
    .line 324
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 325
    .line 326
    .line 327
    move-result-object v0

    .line 328
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 329
    .line 330
    .line 331
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 332
    .line 333
    .line 334
    move-result-object v0

    .line 335
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    .line 337
    .line 338
    const/4 v7, 0x0

    .line 339
    const/16 v15, 0x9

    .line 340
    .line 341
    invoke-virtual {v2, v15, v3, v7}, Lyc;->a(ILjava/lang/String;Z)V

    .line 342
    .line 343
    .line 344
    goto :goto_5

    .line 345
    :goto_7
    if-eqz v0, :cond_9

    .line 346
    .line 347
    new-instance v5, Lxc;

    .line 348
    .line 349
    invoke-direct {v5, v0, v3, v2}, Lxc;-><init>(Landroid/hardware/camera2/CameraDevice$CameraDeviceSetup;Ljava/lang/String;Lyc;)V

    .line 350
    .line 351
    .line 352
    :goto_8
    return-object v5

    .line 353
    :pswitch_0
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 354
    .line 355
    .line 356
    new-instance v0, Ljava/lang/StringBuilder;

    .line 357
    .line 358
    const-string v1, "Initializing CameraDeviceSetupCompat for "

    .line 359
    .line 360
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 361
    .line 362
    .line 363
    invoke-static {v3}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 364
    .line 365
    .line 366
    move-result-object v1

    .line 367
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 368
    .line 369
    .line 370
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 371
    .line 372
    .line 373
    move-result-object v0

    .line 374
    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    .line 376
    .line 377
    iget-object v1, v2, Ltc;->c:Lyc;

    .line 378
    .line 379
    :try_start_2
    iget-object v0, v2, Ltc;->l:Lcf1;

    .line 380
    .line 381
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 382
    .line 383
    .line 384
    move-result-object v0

    .line 385
    check-cast v0, Lpe;

    .line 386
    .line 387
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 388
    .line 389
    .line 390
    new-instance v2, Ljava/util/ArrayList;

    .line 391
    .line 392
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 393
    .line 394
    .line 395
    iget-object v7, v0, Lpe;->a:Lac;

    .line 396
    .line 397
    if-eqz v7, :cond_14

    .line 398
    .line 399
    new-instance v15, Lb2;

    .line 400
    .line 401
    iget-object v7, v7, Lac;->a:Landroid/hardware/camera2/CameraManager;

    .line 402
    .line 403
    invoke-direct {v15, v7, v3}, Lb2;-><init>(Landroid/hardware/camera2/CameraManager;Ljava/lang/String;)V

    .line 404
    .line 405
    .line 406
    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 407
    .line 408
    .line 409
    goto :goto_9

    .line 410
    :catch_2
    move-exception v0

    .line 411
    goto :goto_a

    .line 412
    :cond_14
    :goto_9
    iget-object v0, v0, Lpe;->b:Lac;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 413
    .line 414
    if-eqz v0, :cond_15

    .line 415
    .line 416
    :try_start_3
    new-instance v7, Lb2;

    .line 417
    .line 418
    iget-object v0, v0, Lac;->a:Landroid/hardware/camera2/CameraManager;

    .line 419
    .line 420
    invoke-direct {v7, v0, v3}, Lb2;-><init>(Landroid/hardware/camera2/CameraManager;Ljava/lang/String;)V

    .line 421
    .line 422
    .line 423
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 424
    .line 425
    .line 426
    :catch_3
    :cond_15
    :try_start_4
    new-instance v0, Lb2;

    .line 427
    .line 428
    invoke-direct {v0, v2}, Lb2;-><init>(Ljava/util/ArrayList;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 429
    .line 430
    .line 431
    move-object v5, v0

    .line 432
    goto/16 :goto_e

    .line 433
    .line 434
    :goto_a
    instance-of v2, v0, Landroid/hardware/camera2/CameraAccessException;

    .line 435
    .line 436
    if-eqz v2, :cond_1b

    .line 437
    .line 438
    new-instance v2, Ljava/lang/StringBuilder;

    .line 439
    .line 440
    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 441
    .line 442
    .line 443
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 444
    .line 445
    .line 446
    move-result-object v5

    .line 447
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 448
    .line 449
    .line 450
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 451
    .line 452
    .line 453
    move-result-object v2

    .line 454
    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    .line 456
    .line 457
    check-cast v0, Landroid/hardware/camera2/CameraAccessException;

    .line 458
    .line 459
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraAccessException;->getReason()I

    .line 460
    .line 461
    .line 462
    move-result v2

    .line 463
    if-eq v2, v6, :cond_1a

    .line 464
    .line 465
    if-eq v2, v10, :cond_19

    .line 466
    .line 467
    if-eq v2, v9, :cond_18

    .line 468
    .line 469
    if-eq v2, v11, :cond_17

    .line 470
    .line 471
    if-eq v2, v12, :cond_16

    .line 472
    .line 473
    new-instance v2, Ljava/lang/StringBuilder;

    .line 474
    .line 475
    invoke-direct {v2, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 476
    .line 477
    .line 478
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 479
    .line 480
    .line 481
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 482
    .line 483
    .line 484
    move-result-object v0

    .line 485
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    .line 487
    .line 488
    const/16 v7, 0xb

    .line 489
    .line 490
    goto :goto_b

    .line 491
    :cond_16
    move v7, v10

    .line 492
    goto :goto_b

    .line 493
    :cond_17
    move v7, v6

    .line 494
    goto :goto_b

    .line 495
    :cond_18
    const/4 v7, 0x0

    .line 496
    goto :goto_b

    .line 497
    :cond_19
    const/4 v7, 0x6

    .line 498
    goto :goto_b

    .line 499
    :cond_1a
    move v7, v9

    .line 500
    :goto_b
    invoke-virtual {v1, v7, v3, v6}, Lyc;->a(ILjava/lang/String;Z)V

    .line 501
    .line 502
    .line 503
    :goto_c
    const/4 v5, 0x0

    .line 504
    goto :goto_e

    .line 505
    :cond_1b
    instance-of v2, v0, Ljava/lang/IllegalArgumentException;

    .line 506
    .line 507
    if-nez v2, :cond_1e

    .line 508
    .line 509
    instance-of v2, v0, Ljava/lang/SecurityException;

    .line 510
    .line 511
    if-nez v2, :cond_1e

    .line 512
    .line 513
    instance-of v2, v0, Ljava/lang/UnsupportedOperationException;

    .line 514
    .line 515
    if-nez v2, :cond_1e

    .line 516
    .line 517
    instance-of v2, v0, Ljava/lang/NullPointerException;

    .line 518
    .line 519
    if-eqz v2, :cond_1c

    .line 520
    .line 521
    goto :goto_d

    .line 522
    :cond_1c
    instance-of v1, v0, Ljava/lang/IllegalStateException;

    .line 523
    .line 524
    if-eqz v1, :cond_1d

    .line 525
    .line 526
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 527
    .line 528
    .line 529
    goto :goto_c

    .line 530
    :cond_1d
    throw v0

    .line 531
    :cond_1e
    :goto_d
    new-instance v2, Ljava/lang/StringBuilder;

    .line 532
    .line 533
    invoke-direct {v2, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 534
    .line 535
    .line 536
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 537
    .line 538
    .line 539
    move-result-object v0

    .line 540
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 541
    .line 542
    .line 543
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 544
    .line 545
    .line 546
    move-result-object v0

    .line 547
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 548
    .line 549
    .line 550
    const/4 v7, 0x0

    .line 551
    const/16 v15, 0x9

    .line 552
    .line 553
    invoke-virtual {v1, v15, v3, v7}, Lyc;->a(ILjava/lang/String;Z)V

    .line 554
    .line 555
    .line 556
    goto :goto_c

    .line 557
    :goto_e
    return-object v5

    .line 558
    nop

    .line 559
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
