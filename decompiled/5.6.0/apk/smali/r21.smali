.class public final Lr21;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final i:Lo00;


# instance fields
.field public final a:Luh;

.field public final b:Lyc;

.field public final c:Lx0;

.field public final d:Lff1;

.field public final e:Ls2;

.field public final f:Lu5;

.field public final g:Leg;

.field public final h:Log1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lo00;

    .line 2
    .line 3
    const/16 v1, 0x13

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lo00;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lr21;->i:Lo00;

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>(Luh;Lyc;Lx0;Lff1;Ls2;Lu5;Leg;Log1;)V
    .locals 0

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    invoke-virtual {p8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object p1, p0, Lr21;->a:Luh;

    .line 20
    .line 21
    iput-object p2, p0, Lr21;->b:Lyc;

    .line 22
    .line 23
    iput-object p3, p0, Lr21;->c:Lx0;

    .line 24
    .line 25
    iput-object p4, p0, Lr21;->d:Lff1;

    .line 26
    .line 27
    iput-object p5, p0, Lr21;->e:Ls2;

    .line 28
    .line 29
    iput-object p6, p0, Lr21;->f:Lu5;

    .line 30
    .line 31
    iput-object p7, p0, Lr21;->g:Leg;

    .line 32
    .line 33
    iput-object p8, p0, Lr21;->h:Log1;

    .line 34
    .line 35
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Lwc;)Lq8;
    .locals 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/lang/StringBuilder;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 10
    .line 11
    .line 12
    const-string v1, "#openAndAwaitCameraWithRetry("

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    invoke-static {p1}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    const/16 v1, 0x29

    .line 25
    .line 26
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    const-string v1, "CXCP"

    .line 34
    .line 35
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    .line 37
    .line 38
    iget-object v0, p0, Lr21;->h:Log1;

    .line 39
    .line 40
    iget-object v0, v0, Log1;->c:Lr00;

    .line 41
    .line 42
    new-instance v1, Lvv;

    .line 43
    .line 44
    const/4 v2, 0x0

    .line 45
    invoke-direct {v1, p0, p1, p2, v2}, Lvv;-><init>(Lr21;Ljava/lang/String;Lwc;Lkotlin/coroutines/Continuation;)V

    .line 46
    .line 47
    .line 48
    invoke-static {v0, v1}, Llw1;->a(Lkp;Lz90;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    check-cast p0, Lq8;

    .line 53
    .line 54
    return-object p0
.end method

.method public final b(Ljava/lang/String;Lwc;Ll90;Lap;)Ljava/lang/Object;
    .locals 35

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p4

    .line 6
    .line 7
    instance-of v3, v2, Lq21;

    .line 8
    .line 9
    if-eqz v3, :cond_0

    .line 10
    .line 11
    move-object v3, v2

    .line 12
    check-cast v3, Lq21;

    .line 13
    .line 14
    iget v4, v3, Lq21;->h0:I

    .line 15
    .line 16
    const/high16 v5, -0x80000000

    .line 17
    .line 18
    and-int v6, v4, v5

    .line 19
    .line 20
    if-eqz v6, :cond_0

    .line 21
    .line 22
    sub-int/2addr v4, v5

    .line 23
    iput v4, v3, Lq21;->h0:I

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    new-instance v3, Lq21;

    .line 27
    .line 28
    invoke-direct {v3, v0, v2}, Lq21;-><init>(Lr21;Lap;)V

    .line 29
    .line 30
    .line 31
    :goto_0
    iget-object v2, v3, Lq21;->f0:Ljava/lang/Object;

    .line 32
    .line 33
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    iget v5, v3, Lq21;->h0:I

    .line 38
    .line 39
    const/4 v6, 0x2

    .line 40
    const-string v7, "CXCP"

    .line 41
    .line 42
    iget-object v8, v0, Lr21;->d:Lff1;

    .line 43
    .line 44
    const/4 v9, 0x3

    .line 45
    const/4 v10, 0x1

    .line 46
    if-eqz v5, :cond_4

    .line 47
    .line 48
    if-eq v5, v10, :cond_3

    .line 49
    .line 50
    if-eq v5, v6, :cond_2

    .line 51
    .line 52
    if-ne v5, v9, :cond_1

    .line 53
    .line 54
    iget-wide v12, v3, Lq21;->e0:J

    .line 55
    .line 56
    iget-object v1, v3, Lq21;->d0:Lrb;

    .line 57
    .line 58
    iget-object v5, v3, Lq21;->c0:Ljava/lang/AutoCloseable;

    .line 59
    .line 60
    iget-object v14, v3, Lq21;->b0:Lk01;

    .line 61
    .line 62
    iget-object v15, v3, Lq21;->a0:Ll90;

    .line 63
    .line 64
    iget-object v9, v3, Lq21;->Z:Lwc;

    .line 65
    .line 66
    const/16 v16, 0x0

    .line 67
    .line 68
    iget-object v11, v3, Lq21;->Y:Ljava/lang/String;

    .line 69
    .line 70
    :try_start_0
    invoke-static {v2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    .line 72
    .line 73
    move-object v6, v1

    .line 74
    move-object v1, v4

    .line 75
    move-object/from16 v18, v8

    .line 76
    .line 77
    move/from16 v25, v10

    .line 78
    .line 79
    const/4 v4, 0x3

    .line 80
    :goto_1
    move-wide/from16 v33, v12

    .line 81
    .line 82
    move-object v13, v11

    .line 83
    move-wide/from16 v11, v33

    .line 84
    .line 85
    goto/16 :goto_b

    .line 86
    .line 87
    :catchall_0
    move-exception v0

    .line 88
    move-object v1, v0

    .line 89
    goto/16 :goto_c

    .line 90
    .line 91
    :cond_1
    const/16 v16, 0x0

    .line 92
    .line 93
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 94
    .line 95
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    return-object v16

    .line 99
    :cond_2
    const/16 v16, 0x0

    .line 100
    .line 101
    iget-wide v11, v3, Lq21;->e0:J

    .line 102
    .line 103
    iget-object v1, v3, Lq21;->d0:Lrb;

    .line 104
    .line 105
    iget-object v5, v3, Lq21;->c0:Ljava/lang/AutoCloseable;

    .line 106
    .line 107
    iget-object v9, v3, Lq21;->b0:Lk01;

    .line 108
    .line 109
    iget-object v13, v3, Lq21;->a0:Ll90;

    .line 110
    .line 111
    iget-object v14, v3, Lq21;->Z:Lwc;

    .line 112
    .line 113
    iget-object v15, v3, Lq21;->Y:Ljava/lang/String;

    .line 114
    .line 115
    :try_start_1
    invoke-static {v2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 116
    .line 117
    .line 118
    move-object/from16 v33, v14

    .line 119
    .line 120
    move-object v14, v1

    .line 121
    move v1, v6

    .line 122
    move-object v6, v9

    .line 123
    move-object/from16 v9, v33

    .line 124
    .line 125
    move-object/from16 v33, v15

    .line 126
    .line 127
    move-object v15, v13

    .line 128
    move-wide v12, v11

    .line 129
    move-object/from16 v11, v33

    .line 130
    .line 131
    goto/16 :goto_5

    .line 132
    .line 133
    :cond_3
    const/16 v16, 0x0

    .line 134
    .line 135
    iget-wide v11, v3, Lq21;->e0:J

    .line 136
    .line 137
    iget-object v1, v3, Lq21;->b0:Lk01;

    .line 138
    .line 139
    iget-object v5, v3, Lq21;->a0:Ll90;

    .line 140
    .line 141
    iget-object v9, v3, Lq21;->Z:Lwc;

    .line 142
    .line 143
    iget-object v13, v3, Lq21;->Y:Ljava/lang/String;

    .line 144
    .line 145
    invoke-static {v2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 146
    .line 147
    .line 148
    move-object/from16 v33, v9

    .line 149
    .line 150
    move-object v9, v5

    .line 151
    move-object/from16 v5, v33

    .line 152
    .line 153
    goto :goto_3

    .line 154
    :cond_4
    const/16 v16, 0x0

    .line 155
    .line 156
    invoke-static {v2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 157
    .line 158
    .line 159
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 160
    .line 161
    .line 162
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    .line 163
    .line 164
    .line 165
    move-result-wide v11

    .line 166
    new-instance v2, Lk01;

    .line 167
    .line 168
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 169
    .line 170
    .line 171
    iput-object v1, v3, Lq21;->Y:Ljava/lang/String;

    .line 172
    .line 173
    move-object/from16 v5, p2

    .line 174
    .line 175
    iput-object v5, v3, Lq21;->Z:Lwc;

    .line 176
    .line 177
    move-object/from16 v9, p3

    .line 178
    .line 179
    iput-object v9, v3, Lq21;->a0:Ll90;

    .line 180
    .line 181
    iput-object v2, v3, Lq21;->b0:Lk01;

    .line 182
    .line 183
    iput-wide v11, v3, Lq21;->e0:J

    .line 184
    .line 185
    iput v10, v3, Lq21;->h0:I

    .line 186
    .line 187
    new-instance v13, Lrb;

    .line 188
    .line 189
    iget-object v14, v0, Lr21;->c:Lx0;

    .line 190
    .line 191
    invoke-direct {v13, v14, v1}, Lrb;-><init>(Lx0;Ljava/lang/String;)V

    .line 192
    .line 193
    .line 194
    if-ne v13, v4, :cond_5

    .line 195
    .line 196
    :goto_2
    move-object v1, v4

    .line 197
    goto/16 :goto_a

    .line 198
    .line 199
    :cond_5
    move-object/from16 v33, v13

    .line 200
    .line 201
    move-object v13, v1

    .line 202
    move-object v1, v2

    .line 203
    move-object/from16 v2, v33

    .line 204
    .line 205
    :goto_3
    check-cast v2, Ljava/lang/AutoCloseable;

    .line 206
    .line 207
    :try_start_2
    move-object v14, v2

    .line 208
    check-cast v14, Lrb;

    .line 209
    .line 210
    :goto_4
    iget v15, v1, Lk01;->V:I

    .line 211
    .line 212
    add-int/2addr v15, v10

    .line 213
    iput v15, v1, Lk01;->V:I

    .line 214
    .line 215
    iget-object v10, v0, Lr21;->a:Luh;

    .line 216
    .line 217
    iget-object v6, v0, Lr21;->f:Lu5;

    .line 218
    .line 219
    iput-object v13, v3, Lq21;->Y:Ljava/lang/String;

    .line 220
    .line 221
    iput-object v5, v3, Lq21;->Z:Lwc;

    .line 222
    .line 223
    iput-object v9, v3, Lq21;->a0:Ll90;

    .line 224
    .line 225
    iput-object v1, v3, Lq21;->b0:Lk01;

    .line 226
    .line 227
    iput-object v2, v3, Lq21;->c0:Ljava/lang/AutoCloseable;

    .line 228
    .line 229
    iput-object v14, v3, Lq21;->d0:Lrb;

    .line 230
    .line 231
    iput-wide v11, v3, Lq21;->e0:J

    .line 232
    .line 233
    move-object/from16 p1, v1

    .line 234
    .line 235
    const/4 v1, 0x2

    .line 236
    iput v1, v3, Lq21;->h0:I

    .line 237
    .line 238
    move-object/from16 v24, v3

    .line 239
    .line 240
    move-object/from16 v22, v5

    .line 241
    .line 242
    move-object/from16 v23, v6

    .line 243
    .line 244
    move-object/from16 v17, v10

    .line 245
    .line 246
    move-wide/from16 v20, v11

    .line 247
    .line 248
    move-object/from16 v18, v13

    .line 249
    .line 250
    move/from16 v19, v15

    .line 251
    .line 252
    invoke-virtual/range {v17 .. v24}, Luh;->b(Ljava/lang/String;IJLwc;Lu5;Lap;)Ljava/lang/Object;

    .line 253
    .line 254
    .line 255
    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 256
    if-ne v3, v4, :cond_6

    .line 257
    .line 258
    goto :goto_2

    .line 259
    :cond_6
    move-object/from16 v6, p1

    .line 260
    .line 261
    move-object v5, v2

    .line 262
    move-object v2, v3

    .line 263
    move-object v15, v9

    .line 264
    move-object/from16 v11, v18

    .line 265
    .line 266
    move-wide/from16 v12, v20

    .line 267
    .line 268
    move-object/from16 v9, v22

    .line 269
    .line 270
    move-object/from16 v3, v24

    .line 271
    .line 272
    :goto_5
    :try_start_3
    check-cast v2, Lcu0;

    .line 273
    .line 274
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 275
    .line 276
    .line 277
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    .line 278
    .line 279
    .line 280
    move-result-wide v17

    .line 281
    sub-long v28, v17, v12

    .line 282
    .line 283
    iget-object v10, v2, Lcu0;->a:Lo2;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 284
    .line 285
    iget-object v1, v2, Lcu0;->b:Lte;

    .line 286
    .line 287
    if-eqz v10, :cond_7

    .line 288
    .line 289
    move-object/from16 v10, v16

    .line 290
    .line 291
    invoke-static {v5, v10}, Lsv1;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 292
    .line 293
    .line 294
    return-object v2

    .line 295
    :cond_7
    move-object/from16 v10, v16

    .line 296
    .line 297
    if-nez v1, :cond_8

    .line 298
    .line 299
    :try_start_4
    const-string v0, "Camera open failed without an error. The CameraGraph may have been stopped or closed. Abandoning the camera open attempt."

    .line 300
    .line 301
    invoke-static {v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 302
    .line 303
    .line 304
    invoke-static {v5, v10}, Lsv1;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 305
    .line 306
    .line 307
    return-object v2

    .line 308
    :cond_8
    :try_start_5
    iget v10, v1, Lte;->a:I

    .line 309
    .line 310
    move-object/from16 p1, v2

    .line 311
    .line 312
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 313
    .line 314
    invoke-interface {v15, v2}, Ll90;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    .line 316
    .line 317
    move-result-object v2

    .line 318
    check-cast v2, Ljava/lang/Boolean;

    .line 319
    .line 320
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 321
    .line 322
    .line 323
    move-result v31

    .line 324
    iget v1, v1, Lte;->a:I

    .line 325
    .line 326
    iget v2, v6, Lk01;->V:I

    .line 327
    .line 328
    move/from16 v26, v1

    .line 329
    .line 330
    iget-object v1, v0, Lr21;->e:Ls2;

    .line 331
    .line 332
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 333
    .line 334
    .line 335
    const-string v18, "DevicePolicyManager#getCameraDisabled"
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 336
    .line 337
    :try_start_6
    invoke-static/range {v18 .. v18}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 338
    .line 339
    .line 340
    iget-object v1, v1, Ls2;->a:Landroid/app/admin/DevicePolicyManager;

    .line 341
    .line 342
    move/from16 v27, v2

    .line 343
    .line 344
    const/4 v2, 0x0

    .line 345
    invoke-virtual {v1, v2}, Landroid/app/admin/DevicePolicyManager;->getCameraDisabled(Landroid/content/ComponentName;)Z

    .line 346
    .line 347
    .line 348
    move-result v30
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 349
    :try_start_7
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 350
    .line 351
    .line 352
    iget-object v1, v0, Lr21;->g:Leg;

    .line 353
    .line 354
    iget-object v1, v1, Leg;->c:Lzx;

    .line 355
    .line 356
    move-object/from16 v32, v1

    .line 357
    .line 358
    invoke-static/range {v26 .. v32}, Lo00;->p(IIJZZLzx;)Z

    .line 359
    .line 360
    .line 361
    move-result v1

    .line 362
    move-wide/from16 p2, v12

    .line 363
    .line 364
    move-wide/from16 v12, v28

    .line 365
    .line 366
    move/from16 v2, v31

    .line 367
    .line 368
    if-eqz v1, :cond_9

    .line 369
    .line 370
    move-object/from16 v18, v8

    .line 371
    .line 372
    iget v8, v6, Lk01;->V:I

    .line 373
    .line 374
    move-object/from16 v19, v4

    .line 375
    .line 376
    const/4 v4, 0x1

    .line 377
    if-le v8, v4, :cond_a

    .line 378
    .line 379
    goto :goto_6

    .line 380
    :cond_9
    move-object/from16 v19, v4

    .line 381
    .line 382
    move-object/from16 v18, v8

    .line 383
    .line 384
    :goto_6
    iget-object v4, v0, Lr21;->b:Lyc;

    .line 385
    .line 386
    invoke-virtual {v4, v10, v11, v1}, Lyc;->a(ILjava/lang/String;Z)V

    .line 387
    .line 388
    .line 389
    :cond_a
    if-nez v1, :cond_b

    .line 390
    .line 391
    new-instance v0, Ljava/lang/StringBuilder;

    .line 392
    .line 393
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 394
    .line 395
    .line 396
    const-string v1, "Failed to open camera "

    .line 397
    .line 398
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    .line 400
    .line 401
    invoke-static {v11}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 402
    .line 403
    .line 404
    move-result-object v1

    .line 405
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 406
    .line 407
    .line 408
    const-string v1, " after "

    .line 409
    .line 410
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 411
    .line 412
    .line 413
    iget v1, v6, Lk01;->V:I

    .line 414
    .line 415
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 416
    .line 417
    .line 418
    const-string v1, " attempts and "

    .line 419
    .line 420
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 421
    .line 422
    .line 423
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    .line 424
    .line 425
    .line 426
    move-result-wide v1

    .line 427
    sub-long v1, v1, p2

    .line 428
    .line 429
    new-instance v3, Ljava/lang/StringBuilder;

    .line 430
    .line 431
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 432
    .line 433
    .line 434
    const-string v4, "%."

    .line 435
    .line 436
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 437
    .line 438
    .line 439
    const/4 v4, 0x3

    .line 440
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 441
    .line 442
    .line 443
    const-string v4, "f ms"

    .line 444
    .line 445
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 446
    .line 447
    .line 448
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 449
    .line 450
    .line 451
    move-result-object v3

    .line 452
    long-to-double v1, v1

    .line 453
    const-wide v8, 0x412e848000000000L    # 1000000.0

    .line 454
    .line 455
    .line 456
    .line 457
    .line 458
    div-double/2addr v1, v8

    .line 459
    new-instance v4, Ljava/lang/Double;

    .line 460
    .line 461
    invoke-direct {v4, v1, v2}, Ljava/lang/Double;-><init>(D)V

    .line 462
    .line 463
    .line 464
    filled-new-array {v4}, [Ljava/lang/Object;

    .line 465
    .line 466
    .line 467
    move-result-object v1

    .line 468
    const/4 v4, 0x1

    .line 469
    invoke-static {v1, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 470
    .line 471
    .line 472
    move-result-object v1

    .line 473
    const/4 v2, 0x0

    .line 474
    invoke-static {v2, v3, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 475
    .line 476
    .line 477
    move-result-object v1

    .line 478
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 479
    .line 480
    .line 481
    const-string v1, ". Last error was "

    .line 482
    .line 483
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 484
    .line 485
    .line 486
    invoke-static {v10}, Lte;->a(I)Ljava/lang/String;

    .line 487
    .line 488
    .line 489
    move-result-object v1

    .line 490
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 491
    .line 492
    .line 493
    const/16 v1, 0x2e

    .line 494
    .line 495
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 496
    .line 497
    .line 498
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 499
    .line 500
    .line 501
    move-result-object v0

    .line 502
    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 503
    .line 504
    .line 505
    const/4 v1, 0x0

    .line 506
    invoke-static {v5, v1}, Lsv1;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 507
    .line 508
    .line 509
    return-object p1

    .line 510
    :cond_b
    const/4 v1, 0x0

    .line 511
    :try_start_8
    invoke-static {v10, v2}, Lo00;->o(IZ)Z

    .line 512
    .line 513
    .line 514
    move-result v2

    .line 515
    const-wide/16 v20, 0x1f4

    .line 516
    .line 517
    if-nez v2, :cond_c

    .line 518
    .line 519
    :goto_7
    move-wide/from16 v1, v20

    .line 520
    .line 521
    const/16 v25, 0x1

    .line 522
    .line 523
    goto :goto_9

    .line 524
    :cond_c
    sget-object v2, Lxt1;->a:[Lzx;

    .line 525
    .line 526
    const/4 v4, 0x0

    .line 527
    aget-object v4, v2, v4

    .line 528
    .line 529
    move-object/from16 p1, v2

    .line 530
    .line 531
    iget-wide v1, v4, Lzx;->a:J

    .line 532
    .line 533
    invoke-static {v12, v13, v1, v2}, Lzx;->a(JJ)I

    .line 534
    .line 535
    .line 536
    move-result v1

    .line 537
    if-gez v1, :cond_d

    .line 538
    .line 539
    goto :goto_7

    .line 540
    :cond_d
    const/16 v25, 0x1

    .line 541
    .line 542
    aget-object v1, p1, v25

    .line 543
    .line 544
    iget-wide v1, v1, Lzx;->a:J

    .line 545
    .line 546
    invoke-static {v12, v13, v1, v2}, Lzx;->a(JJ)I

    .line 547
    .line 548
    .line 549
    move-result v1

    .line 550
    if-gez v1, :cond_e

    .line 551
    .line 552
    const-wide/16 v20, 0x7d0

    .line 553
    .line 554
    :goto_8
    move-wide/from16 v1, v20

    .line 555
    .line 556
    goto :goto_9

    .line 557
    :cond_e
    const-wide/16 v20, 0xfa0

    .line 558
    .line 559
    goto :goto_8

    .line 560
    :goto_9
    iput-object v11, v3, Lq21;->Y:Ljava/lang/String;

    .line 561
    .line 562
    iput-object v9, v3, Lq21;->Z:Lwc;

    .line 563
    .line 564
    iput-object v15, v3, Lq21;->a0:Ll90;

    .line 565
    .line 566
    iput-object v6, v3, Lq21;->b0:Lk01;

    .line 567
    .line 568
    iput-object v5, v3, Lq21;->c0:Ljava/lang/AutoCloseable;

    .line 569
    .line 570
    iput-object v14, v3, Lq21;->d0:Lrb;

    .line 571
    .line 572
    move-wide/from16 v12, p2

    .line 573
    .line 574
    iput-wide v12, v3, Lq21;->e0:J

    .line 575
    .line 576
    const/4 v4, 0x3

    .line 577
    iput v4, v3, Lq21;->h0:I

    .line 578
    .line 579
    invoke-virtual {v14, v1, v2, v3}, Lrb;->a(JLap;)Ljava/lang/Object;

    .line 580
    .line 581
    .line 582
    move-result-object v2

    .line 583
    move-object/from16 v1, v19

    .line 584
    .line 585
    if-ne v2, v1, :cond_f

    .line 586
    .line 587
    :goto_a
    return-object v1

    .line 588
    :cond_f
    move-object/from16 v33, v14

    .line 589
    .line 590
    move-object v14, v6

    .line 591
    move-object/from16 v6, v33

    .line 592
    .line 593
    goto/16 :goto_1

    .line 594
    .line 595
    :goto_b
    check-cast v2, Ljava/lang/Boolean;

    .line 596
    .line 597
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 598
    .line 599
    .line 600
    move-result v2

    .line 601
    if-nez v2, :cond_10

    .line 602
    .line 603
    new-instance v2, Ljava/lang/StringBuilder;

    .line 604
    .line 605
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 606
    .line 607
    .line 608
    const-string v8, "Timeout expired, retrying camera open for camera "

    .line 609
    .line 610
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 611
    .line 612
    .line 613
    invoke-static {v13}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 614
    .line 615
    .line 616
    move-result-object v8

    .line 617
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 618
    .line 619
    .line 620
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 621
    .line 622
    .line 623
    move-result-object v2

    .line 624
    invoke-static {v7, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 625
    .line 626
    .line 627
    :cond_10
    move-object v4, v1

    .line 628
    move-object v2, v5

    .line 629
    move-object v5, v9

    .line 630
    move-object v1, v14

    .line 631
    move-object v9, v15

    .line 632
    move-object/from16 v8, v18

    .line 633
    .line 634
    move/from16 v10, v25

    .line 635
    .line 636
    const/16 v16, 0x0

    .line 637
    .line 638
    move-object v14, v6

    .line 639
    const/4 v6, 0x2

    .line 640
    goto/16 :goto_4

    .line 641
    .line 642
    :catchall_1
    move-exception v0

    .line 643
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 644
    .line 645
    .line 646
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 647
    :catchall_2
    move-exception v0

    .line 648
    move-object v1, v0

    .line 649
    move-object v5, v2

    .line 650
    :goto_c
    :try_start_9
    throw v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 651
    :catchall_3
    move-exception v0

    .line 652
    invoke-static {v5, v1}, Lsv1;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 653
    .line 654
    .line 655
    throw v0
.end method
