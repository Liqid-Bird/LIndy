.class public final synthetic Lxi;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljava/lang/Object;

.field public final synthetic X:Ljava/lang/Object;

.field public final synthetic Y:J

.field public final synthetic Z:I

.field public final synthetic a0:Ljava/lang/Object;

.field public final synthetic b0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lrt;Ljava/lang/String;ILot;Ljava/nio/ByteBuffer;J)V
    .locals 1

    .line 21
    const/4 v0, 0x2

    iput v0, p0, Lxi;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxi;->W:Ljava/lang/Object;

    iput-object p2, p0, Lxi;->a0:Ljava/lang/Object;

    iput p3, p0, Lxi;->Z:I

    iput-object p4, p0, Lxi;->X:Ljava/lang/Object;

    iput-object p5, p0, Lxi;->b0:Ljava/lang/Object;

    iput-wide p6, p0, Lxi;->Y:J

    return-void
.end method

.method public synthetic constructor <init>(Lzi;Landroid/content/Context;Ljava/util/concurrent/Executor;ILfb;J)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lxi;->V:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lxi;->W:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p2, p0, Lxi;->a0:Ljava/lang/Object;

    .line 10
    .line 11
    iput-object p3, p0, Lxi;->X:Ljava/lang/Object;

    .line 12
    .line 13
    iput p4, p0, Lxi;->Z:I

    .line 14
    .line 15
    iput-object p5, p0, Lxi;->b0:Ljava/lang/Object;

    .line 16
    .line 17
    iput-wide p6, p0, Lxi;->Y:J

    .line 18
    .line 19
    return-void
.end method

.method public synthetic constructor <init>(Lzi;Ljava/util/concurrent/Executor;JILandroid/content/Context;Lfb;)V
    .locals 1

    .line 20
    const/4 v0, 0x1

    iput v0, p0, Lxi;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxi;->W:Ljava/lang/Object;

    iput-object p2, p0, Lxi;->X:Ljava/lang/Object;

    iput-wide p3, p0, Lxi;->Y:J

    iput p5, p0, Lxi;->Z:I

    iput-object p6, p0, Lxi;->a0:Ljava/lang/Object;

    iput-object p7, p0, Lxi;->b0:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lxi;->V:I

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    const/4 v3, 0x0

    .line 7
    packed-switch v1, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    iget-object v1, v0, Lxi;->W:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v1, Lrt;

    .line 13
    .line 14
    iget-object v2, v0, Lxi;->a0:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v2, Ljava/lang/String;

    .line 17
    .line 18
    iget v4, v0, Lxi;->Z:I

    .line 19
    .line 20
    iget-object v5, v0, Lxi;->X:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v5, Lot;

    .line 23
    .line 24
    iget-object v6, v0, Lxi;->b0:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v6, Ljava/nio/ByteBuffer;

    .line 27
    .line 28
    iget-wide v7, v0, Lxi;->Y:J

    .line 29
    .line 30
    iget-object v1, v1, Lrt;->V:Lio/flutter/embedding/engine/FlutterJNI;

    .line 31
    .line 32
    const-string v9, "DartMessenger#handleMessageFromDart on "

    .line 33
    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    .line 35
    .line 36
    const-string v10, "PlatformChannel ScheduleHandler on "

    .line 37
    .line 38
    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    invoke-static {v0}, Lhh1;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 53
    .line 54
    const/16 v11, 0x1d

    .line 55
    .line 56
    if-lt v10, v11, :cond_0

    .line 57
    .line 58
    invoke-static {v0}, Lph2;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    invoke-static {v4, v0}, Lp4;->b(ILjava/lang/String;)V

    .line 63
    .line 64
    .line 65
    goto :goto_2

    .line 66
    :cond_0
    invoke-static {v0}, Lph2;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    const-string v10, "asyncTraceEnd"

    .line 71
    .line 72
    :try_start_0
    sget-object v11, Lph2;->d:Ljava/lang/reflect/Method;

    .line 73
    .line 74
    if-nez v11, :cond_1

    .line 75
    .line 76
    const-class v11, Landroid/os/Trace;

    .line 77
    .line 78
    sget-object v12, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    .line 79
    .line 80
    const-class v13, Ljava/lang/String;

    .line 81
    .line 82
    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 83
    .line 84
    filled-new-array {v12, v13, v14}, [Ljava/lang/Class;

    .line 85
    .line 86
    .line 87
    move-result-object v12

    .line 88
    invoke-virtual {v11, v10, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 89
    .line 90
    .line 91
    move-result-object v11

    .line 92
    sput-object v11, Lph2;->d:Ljava/lang/reflect/Method;

    .line 93
    .line 94
    goto :goto_0

    .line 95
    :catch_0
    move-exception v0

    .line 96
    goto :goto_1

    .line 97
    :cond_1
    :goto_0
    if-eqz v11, :cond_2

    .line 98
    .line 99
    sget-wide v12, Lph2;->a:J

    .line 100
    .line 101
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 102
    .line 103
    .line 104
    move-result-object v12

    .line 105
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 106
    .line 107
    .line 108
    move-result-object v13

    .line 109
    filled-new-array {v12, v0, v13}, [Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    invoke-virtual {v11, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    goto :goto_2

    .line 117
    :cond_2
    const-string v0, "Required value was null."

    .line 118
    .line 119
    new-instance v3, Ljava/lang/IllegalArgumentException;

    .line 120
    .line 121
    invoke-direct {v3, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    throw v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 125
    :goto_1
    invoke-static {v10, v0}, Lph2;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 126
    .line 127
    .line 128
    :goto_2
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 129
    .line 130
    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 131
    .line 132
    .line 133
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v0

    .line 140
    invoke-static {v0}, Lhh1;->b(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 141
    .line 142
    .line 143
    if-eqz v5, :cond_4

    .line 144
    .line 145
    :try_start_2
    iget-object v0, v5, Lot;->a:Ls9;

    .line 146
    .line 147
    new-instance v2, Lpt;

    .line 148
    .line 149
    invoke-direct {v2, v1, v4}, Lpt;-><init>(Lio/flutter/embedding/engine/FlutterJNI;I)V

    .line 150
    .line 151
    .line 152
    invoke-interface {v0, v6, v2}, Ls9;->m(Ljava/nio/ByteBuffer;Lpt;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Error; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 153
    .line 154
    .line 155
    goto :goto_5

    .line 156
    :catch_1
    move-exception v0

    .line 157
    goto :goto_3

    .line 158
    :catch_2
    move-exception v0

    .line 159
    goto :goto_4

    .line 160
    :goto_3
    :try_start_3
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 161
    .line 162
    .line 163
    move-result-object v2

    .line 164
    invoke-virtual {v2}, Ljava/lang/Thread;->getUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 165
    .line 166
    .line 167
    move-result-object v3

    .line 168
    if-eqz v3, :cond_3

    .line 169
    .line 170
    invoke-virtual {v2}, Ljava/lang/Thread;->getUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 171
    .line 172
    .line 173
    move-result-object v3

    .line 174
    invoke-interface {v3, v2, v0}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 175
    .line 176
    .line 177
    goto :goto_5

    .line 178
    :cond_3
    throw v0

    .line 179
    :goto_4
    const-string v2, "DartMessenger"

    .line 180
    .line 181
    const-string v3, "Uncaught exception in binary message listener"

    .line 182
    .line 183
    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 184
    .line 185
    .line 186
    invoke-virtual {v1, v4}, Lio/flutter/embedding/engine/FlutterJNI;->invokePlatformMessageEmptyResponseCallback(I)V

    .line 187
    .line 188
    .line 189
    goto :goto_5

    .line 190
    :cond_4
    invoke-virtual {v1, v4}, Lio/flutter/embedding/engine/FlutterJNI;->invokePlatformMessageEmptyResponseCallback(I)V

    .line 191
    .line 192
    .line 193
    :goto_5
    if-eqz v6, :cond_5

    .line 194
    .line 195
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->isDirect()Z

    .line 196
    .line 197
    .line 198
    move-result v0

    .line 199
    if-eqz v0, :cond_5

    .line 200
    .line 201
    const/4 v0, 0x0

    .line 202
    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 203
    .line 204
    .line 205
    goto :goto_6

    .line 206
    :catchall_0
    move-exception v0

    .line 207
    move-object v2, v0

    .line 208
    goto :goto_7

    .line 209
    :cond_5
    :goto_6
    :try_start_4
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 210
    .line 211
    .line 212
    invoke-virtual {v1, v7, v8}, Lio/flutter/embedding/engine/FlutterJNI;->cleanupMessageData(J)V

    .line 213
    .line 214
    .line 215
    return-void

    .line 216
    :catchall_1
    move-exception v0

    .line 217
    goto :goto_9

    .line 218
    :goto_7
    :try_start_5
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 219
    .line 220
    .line 221
    goto :goto_8

    .line 222
    :catchall_2
    move-exception v0

    .line 223
    :try_start_6
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 224
    .line 225
    .line 226
    :goto_8
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 227
    :goto_9
    invoke-virtual {v1, v7, v8}, Lio/flutter/embedding/engine/FlutterJNI;->cleanupMessageData(J)V

    .line 228
    .line 229
    .line 230
    throw v0

    .line 231
    :pswitch_0
    iget-object v1, v0, Lxi;->W:Ljava/lang/Object;

    .line 232
    .line 233
    move-object v4, v1

    .line 234
    check-cast v4, Lzi;

    .line 235
    .line 236
    iget-object v1, v0, Lxi;->X:Ljava/lang/Object;

    .line 237
    .line 238
    move-object v6, v1

    .line 239
    check-cast v6, Ljava/util/concurrent/Executor;

    .line 240
    .line 241
    iget-wide v9, v0, Lxi;->Y:J

    .line 242
    .line 243
    iget v1, v0, Lxi;->Z:I

    .line 244
    .line 245
    iget-object v3, v0, Lxi;->a0:Ljava/lang/Object;

    .line 246
    .line 247
    move-object v5, v3

    .line 248
    check-cast v5, Landroid/content/Context;

    .line 249
    .line 250
    iget-object v0, v0, Lxi;->b0:Ljava/lang/Object;

    .line 251
    .line 252
    move-object v8, v0

    .line 253
    check-cast v8, Lfb;

    .line 254
    .line 255
    add-int/lit8 v7, v1, 0x1

    .line 256
    .line 257
    new-instance v3, Lxi;

    .line 258
    .line 259
    invoke-direct/range {v3 .. v10}, Lxi;-><init>(Lzi;Landroid/content/Context;Ljava/util/concurrent/Executor;ILfb;J)V

    .line 260
    .line 261
    .line 262
    invoke-interface {v6, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 263
    .line 264
    .line 265
    return-void

    .line 266
    :pswitch_1
    iget-object v1, v0, Lxi;->W:Ljava/lang/Object;

    .line 267
    .line 268
    move-object v5, v1

    .line 269
    check-cast v5, Lzi;

    .line 270
    .line 271
    iget-object v1, v0, Lxi;->a0:Ljava/lang/Object;

    .line 272
    .line 273
    move-object v7, v1

    .line 274
    check-cast v7, Landroid/content/Context;

    .line 275
    .line 276
    iget-object v1, v0, Lxi;->X:Ljava/lang/Object;

    .line 277
    .line 278
    check-cast v1, Ljava/util/concurrent/Executor;

    .line 279
    .line 280
    iget v4, v0, Lxi;->Z:I

    .line 281
    .line 282
    iget-object v6, v0, Lxi;->b0:Ljava/lang/Object;

    .line 283
    .line 284
    move-object v14, v6

    .line 285
    check-cast v14, Lfb;

    .line 286
    .line 287
    iget-wide v8, v0, Lxi;->Y:J

    .line 288
    .line 289
    const-string v0, "CX:initAndRetryRecursively"

    .line 290
    .line 291
    invoke-static {v0}, Lph2;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 292
    .line 293
    .line 294
    move-result-object v0

    .line 295
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 296
    .line 297
    .line 298
    :try_start_7
    iget-object v0, v5, Lzi;->c:Lbj;

    .line 299
    .line 300
    invoke-virtual {v0}, Lbj;->o()Lze;

    .line 301
    .line 302
    .line 303
    move-result-object v6

    .line 304
    if-eqz v6, :cond_b

    .line 305
    .line 306
    iget-object v0, v5, Lzi;->d:Ljava/util/concurrent/Executor;

    .line 307
    .line 308
    iget-object v10, v5, Lzi;->e:Landroid/os/Handler;
    :try_end_7
    .catch Lti; {:try_start_7 .. :try_end_7} :catch_e
    .catch Lfh0; {:try_start_7 .. :try_end_7} :catch_d
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_c
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 309
    .line 310
    move-wide v11, v8

    .line 311
    :try_start_8
    new-instance v8, Lc7;

    .line 312
    .line 313
    invoke-direct {v8, v0, v10}, Lc7;-><init>(Ljava/util/concurrent/Executor;Landroid/os/Handler;)V

    .line 314
    .line 315
    .line 316
    iget-object v0, v5, Lzi;->c:Lbj;

    .line 317
    .line 318
    invoke-virtual {v0}, Lbj;->a()Leh;

    .line 319
    .line 320
    .line 321
    move-result-object v9

    .line 322
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 323
    .line 324
    .line 325
    new-instance v0, Lvi;

    .line 326
    .line 327
    invoke-direct {v0, v7, v9}, Lvi;-><init>(Landroid/content/Context;Leh;)V

    .line 328
    .line 329
    .line 330
    iget-object v10, v5, Lzi;->c:Lbj;

    .line 331
    .line 332
    invoke-virtual {v10}, Lbj;->q()J

    .line 333
    .line 334
    .line 335
    move-result-wide v15

    .line 336
    iget-object v10, v5, Lzi;->c:Lbj;

    .line 337
    .line 338
    invoke-virtual {v10}, Lbj;->t()Lpc;

    .line 339
    .line 340
    .line 341
    move-result-object v10

    .line 342
    if-eqz v10, :cond_a

    .line 343
    .line 344
    new-instance v10, Lsi;

    .line 345
    .line 346
    invoke-direct {v10, v7}, Lsi;-><init>(Landroid/content/Context;)V

    .line 347
    .line 348
    .line 349
    iput-object v10, v5, Lzi;->i:Lsi;

    .line 350
    .line 351
    new-instance v13, Ldk0;

    .line 352
    .line 353
    invoke-direct {v13, v10}, Ldk0;-><init>(Lsi;)V

    .line 354
    .line 355
    .line 356
    iput-object v13, v5, Lzi;->j:Ldk0;
    :try_end_8
    .catch Lti; {:try_start_8 .. :try_end_8} :catch_b
    .catch Lfh0; {:try_start_8 .. :try_end_8} :catch_a
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_9
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    .line 357
    .line 358
    move-wide v10, v11

    .line 359
    :try_start_9
    iget-object v12, v5, Lzi;->c:Lbj;
    :try_end_9
    .catch Lti; {:try_start_9 .. :try_end_9} :catch_8
    .catch Lfh0; {:try_start_9 .. :try_end_9} :catch_7
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_6
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 360
    .line 361
    move-wide/from16 v17, v10

    .line 362
    .line 363
    move-wide v10, v15

    .line 364
    :try_start_a
    invoke-virtual/range {v6 .. v13}, Lze;->a(Landroid/content/Context;Lc7;Leh;JLbj;Ldk0;)Lye;

    .line 365
    .line 366
    .line 367
    move-result-object v6

    .line 368
    iput-object v6, v5, Lzi;->g:Lye;

    .line 369
    .line 370
    iget-object v6, v5, Lzi;->c:Lbj;

    .line 371
    .line 372
    invoke-virtual {v6}, Lbj;->r()Loc;

    .line 373
    .line 374
    .line 375
    move-result-object v6

    .line 376
    if-eqz v6, :cond_9

    .line 377
    .line 378
    iget-object v6, v5, Lzi;->g:Lye;

    .line 379
    .line 380
    iget-object v6, v6, Lye;->g:Lcf1;

    .line 381
    .line 382
    invoke-virtual {v6}, Lcf1;->getValue()Ljava/lang/Object;

    .line 383
    .line 384
    .line 385
    move-result-object v6

    .line 386
    check-cast v6, Lzs;

    .line 387
    .line 388
    iget-object v8, v5, Lzi;->g:Lye;

    .line 389
    .line 390
    invoke-virtual {v8}, Lye;->b()Ljava/util/Set;

    .line 391
    .line 392
    .line 393
    move-result-object v8

    .line 394
    new-instance v9, Lei;

    .line 395
    .line 396
    invoke-direct {v9, v7, v6, v8}, Lei;-><init>(Landroid/content/Context;Lzs;Ljava/util/Set;)V

    .line 397
    .line 398
    .line 399
    iput-object v9, v5, Lzi;->h:Lei;

    .line 400
    .line 401
    iget-object v6, v5, Lzi;->j:Ldk0;

    .line 402
    .line 403
    iput-object v9, v6, Ldk0;->X:Ljava/lang/Object;

    .line 404
    .line 405
    instance-of v6, v1, Lwe;

    .line 406
    .line 407
    if-eqz v6, :cond_6

    .line 408
    .line 409
    move-object v6, v1

    .line 410
    check-cast v6, Lwe;

    .line 411
    .line 412
    iget-object v8, v5, Lzi;->g:Lye;

    .line 413
    .line 414
    invoke-virtual {v6, v8}, Lwe;->a(Lye;)V

    .line 415
    .line 416
    .line 417
    goto :goto_a

    .line 418
    :catch_3
    move-exception v0

    .line 419
    goto/16 :goto_10

    .line 420
    .line 421
    :catch_4
    move-exception v0

    .line 422
    goto/16 :goto_10

    .line 423
    .line 424
    :catch_5
    move-exception v0

    .line 425
    goto/16 :goto_10

    .line 426
    .line 427
    :cond_6
    :goto_a
    iget-object v6, v5, Lzi;->a:Lch;

    .line 428
    .line 429
    iget-object v8, v5, Lzi;->g:Lye;

    .line 430
    .line 431
    invoke-virtual {v6, v8}, Lch;->d(Lye;)V

    .line 432
    .line 433
    .line 434
    iget-object v6, v5, Lzi;->g:Lye;

    .line 435
    .line 436
    iget-object v6, v6, Lye;->e:Lne;

    .line 437
    .line 438
    iget-object v8, v5, Lzi;->a:Lch;

    .line 439
    .line 440
    invoke-virtual {v6, v8}, Lne;->b(Lch;)V

    .line 441
    .line 442
    .line 443
    new-instance v8, Lx0;

    .line 444
    .line 445
    iget-object v9, v5, Lzi;->a:Lch;

    .line 446
    .line 447
    iget-object v10, v5, Lzi;->i:Lsi;

    .line 448
    .line 449
    iget-object v11, v5, Lzi;->j:Ldk0;

    .line 450
    .line 451
    invoke-direct {v8, v9, v6, v10, v11}, Lx0;-><init>(Lch;Lne;Lsi;Ldk0;)V

    .line 452
    .line 453
    .line 454
    iput-object v8, v5, Lzi;->k:Lx0;

    .line 455
    .line 456
    iget-object v6, v5, Lzi;->a:Lch;

    .line 457
    .line 458
    invoke-virtual {v6}, Lch;->c()Ljava/util/LinkedHashSet;

    .line 459
    .line 460
    .line 461
    move-result-object v6

    .line 462
    invoke-virtual {v6}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 463
    .line 464
    .line 465
    move-result-object v6

    .line 466
    :goto_b
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 467
    .line 468
    .line 469
    move-result v8

    .line 470
    if-eqz v8, :cond_7

    .line 471
    .line 472
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 473
    .line 474
    .line 475
    move-result-object v8

    .line 476
    check-cast v8, Lvf;

    .line 477
    .line 478
    invoke-interface {v8}, Lvf;->k()Ltf;

    .line 479
    .line 480
    .line 481
    move-result-object v8

    .line 482
    iget-object v9, v5, Lzi;->k:Lx0;

    .line 483
    .line 484
    invoke-interface {v8, v9}, Ltf;->F(Lx0;)V

    .line 485
    .line 486
    .line 487
    goto :goto_b

    .line 488
    :cond_7
    iget-object v6, v5, Lzi;->n:Lxg;

    .line 489
    .line 490
    iget-object v8, v5, Lzi;->g:Lye;

    .line 491
    .line 492
    iget-object v9, v5, Lzi;->a:Lch;

    .line 493
    .line 494
    invoke-virtual {v6, v0, v8, v9}, Lxg;->g(Lvi;Lye;Lch;)V

    .line 495
    .line 496
    .line 497
    iget-object v6, v5, Lzi;->n:Lxg;

    .line 498
    .line 499
    iget-object v8, v5, Lzi;->h:Lei;

    .line 500
    .line 501
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 502
    .line 503
    .line 504
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 505
    .line 506
    .line 507
    iget-object v6, v6, Lxg;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 508
    .line 509
    invoke-virtual {v6, v8}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 510
    .line 511
    .line 512
    iget-object v6, v5, Lzi;->n:Lxg;

    .line 513
    .line 514
    iget-object v8, v5, Lzi;->g:Lye;

    .line 515
    .line 516
    iget-object v8, v8, Lye;->e:Lne;

    .line 517
    .line 518
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 519
    .line 520
    .line 521
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 522
    .line 523
    .line 524
    iget-object v6, v6, Lxg;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 525
    .line 526
    invoke-virtual {v6, v8}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 527
    .line 528
    .line 529
    iget-object v6, v5, Lzi;->a:Lch;

    .line 530
    .line 531
    invoke-virtual {v0, v6}, Lvi;->d(Lch;)V

    .line 532
    .line 533
    .line 534
    if-le v4, v2, :cond_8

    .line 535
    .line 536
    invoke-static {v3}, Lzi;->b(Lyg;)V

    .line 537
    .line 538
    .line 539
    :cond_8
    iget-object v2, v5, Lzi;->b:Ljava/lang/Object;

    .line 540
    .line 541
    monitor-enter v2
    :try_end_a
    .catch Lti; {:try_start_a .. :try_end_a} :catch_5
    .catch Lfh0; {:try_start_a .. :try_end_a} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_3
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 542
    :try_start_b
    sget-object v0, Lyi;->INITIALIZED:Lyi;

    .line 543
    .line 544
    iput-object v0, v5, Lzi;->p:Lyi;

    .line 545
    .line 546
    monitor-exit v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    .line 547
    :try_start_c
    invoke-virtual {v14, v3}, Lfb;->a(Ljava/lang/Object;)Z
    :try_end_c
    .catch Lti; {:try_start_c .. :try_end_c} :catch_5
    .catch Lfh0; {:try_start_c .. :try_end_c} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_c} :catch_3
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 548
    .line 549
    .line 550
    :goto_c
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 551
    .line 552
    .line 553
    goto/16 :goto_12

    .line 554
    .line 555
    :catchall_3
    move-exception v0

    .line 556
    :try_start_d
    monitor-exit v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    .line 557
    :try_start_e
    throw v0

    .line 558
    :cond_9
    new-instance v0, Lfh0;

    .line 559
    .line 560
    new-instance v2, Ljava/lang/IllegalArgumentException;

    .line 561
    .line 562
    const-string v6, "Invalid app configuration provided. Missing CameraDeviceSurfaceManager."

    .line 563
    .line 564
    invoke-direct {v2, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 565
    .line 566
    .line 567
    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 568
    .line 569
    .line 570
    throw v0

    .line 571
    :catch_6
    move-exception v0

    .line 572
    :goto_d
    move-wide/from16 v17, v10

    .line 573
    .line 574
    goto :goto_10

    .line 575
    :catch_7
    move-exception v0

    .line 576
    goto :goto_d

    .line 577
    :catch_8
    move-exception v0

    .line 578
    goto :goto_d

    .line 579
    :catch_9
    move-exception v0

    .line 580
    :goto_e
    move-wide/from16 v17, v11

    .line 581
    .line 582
    goto :goto_10

    .line 583
    :catch_a
    move-exception v0

    .line 584
    goto :goto_e

    .line 585
    :catch_b
    move-exception v0

    .line 586
    goto :goto_e

    .line 587
    :cond_a
    move-wide/from16 v17, v11

    .line 588
    .line 589
    new-instance v0, Lfh0;

    .line 590
    .line 591
    new-instance v2, Ljava/lang/IllegalArgumentException;

    .line 592
    .line 593
    const-string v6, "Invalid app configuration provided. Missing UseCaseConfigFactory."

    .line 594
    .line 595
    invoke-direct {v2, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 596
    .line 597
    .line 598
    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 599
    .line 600
    .line 601
    throw v0

    .line 602
    :catch_c
    move-exception v0

    .line 603
    :goto_f
    move-wide/from16 v17, v8

    .line 604
    .line 605
    goto :goto_10

    .line 606
    :catch_d
    move-exception v0

    .line 607
    goto :goto_f

    .line 608
    :catch_e
    move-exception v0

    .line 609
    goto :goto_f

    .line 610
    :cond_b
    move-wide/from16 v17, v8

    .line 611
    .line 612
    new-instance v0, Lfh0;

    .line 613
    .line 614
    new-instance v2, Ljava/lang/IllegalArgumentException;

    .line 615
    .line 616
    const-string v6, "Invalid app configuration provided. Missing CameraFactory."

    .line 617
    .line 618
    invoke-direct {v2, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 619
    .line 620
    .line 621
    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 622
    .line 623
    .line 624
    throw v0
    :try_end_e
    .catch Lti; {:try_start_e .. :try_end_e} :catch_5
    .catch Lfh0; {:try_start_e .. :try_end_e} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_e} :catch_3
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    .line 625
    :goto_10
    :try_start_f
    new-instance v2, Lyg;

    .line 626
    .line 627
    move-wide/from16 v10, v17

    .line 628
    .line 629
    invoke-direct {v2, v10, v11, v0}, Lyg;-><init>(JLjava/lang/Exception;)V

    .line 630
    .line 631
    .line 632
    iget-object v6, v5, Lzi;->l:Lp21;

    .line 633
    .line 634
    invoke-interface {v6, v2}, Lp21;->a(Lyg;)Lo21;

    .line 635
    .line 636
    .line 637
    move-result-object v12

    .line 638
    invoke-static {v2}, Lzi;->b(Lyg;)V

    .line 639
    .line 640
    .line 641
    iget-boolean v2, v12, Lo21;->b:Z

    .line 642
    .line 643
    if-eqz v2, :cond_d

    .line 644
    .line 645
    const v2, 0x7fffffff

    .line 646
    .line 647
    .line 648
    if-ge v4, v2, :cond_d

    .line 649
    .line 650
    const-string v2, "CameraX"

    .line 651
    .line 652
    new-instance v3, Ljava/lang/StringBuilder;

    .line 653
    .line 654
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 655
    .line 656
    .line 657
    const-string v6, "Retry init. Start time "

    .line 658
    .line 659
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 660
    .line 661
    .line 662
    invoke-virtual {v3, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 663
    .line 664
    .line 665
    const-string v6, " current time "

    .line 666
    .line 667
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 668
    .line 669
    .line 670
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 671
    .line 672
    .line 673
    move-result-wide v8

    .line 674
    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 675
    .line 676
    .line 677
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 678
    .line 679
    .line 680
    move-result-object v3

    .line 681
    invoke-static {v2, v3, v0}, Lnf2;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 682
    .line 683
    .line 684
    iget-object v0, v5, Lzi;->e:Landroid/os/Handler;

    .line 685
    .line 686
    move v9, v4

    .line 687
    new-instance v4, Lxi;

    .line 688
    .line 689
    move-wide/from16 v19, v10

    .line 690
    .line 691
    move-object v10, v7

    .line 692
    move-wide/from16 v7, v19

    .line 693
    .line 694
    move-object v6, v1

    .line 695
    move-object v11, v14

    .line 696
    invoke-direct/range {v4 .. v11}, Lxi;-><init>(Lzi;Ljava/util/concurrent/Executor;JILandroid/content/Context;Lfb;)V

    .line 697
    .line 698
    .line 699
    const-string v1, "retry_token"

    .line 700
    .line 701
    iget-wide v2, v12, Lo21;->a:J

    .line 702
    .line 703
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 704
    .line 705
    const/16 v7, 0x1c

    .line 706
    .line 707
    if-lt v6, v7, :cond_c

    .line 708
    .line 709
    invoke-static {v0, v4, v2, v3}, Luo;->x(Landroid/os/Handler;Lxi;J)Z

    .line 710
    .line 711
    .line 712
    goto :goto_11

    .line 713
    :cond_c
    invoke-static {v0, v4}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    .line 714
    .line 715
    .line 716
    move-result-object v4

    .line 717
    iput-object v1, v4, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 718
    .line 719
    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 720
    .line 721
    .line 722
    goto :goto_11

    .line 723
    :cond_d
    move-object v11, v14

    .line 724
    iget-object v1, v5, Lzi;->b:Ljava/lang/Object;

    .line 725
    .line 726
    monitor-enter v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    .line 727
    :try_start_10
    sget-object v2, Lyi;->INITIALIZING_ERROR:Lyi;

    .line 728
    .line 729
    iput-object v2, v5, Lzi;->p:Lyi;

    .line 730
    .line 731
    monitor-exit v1
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    .line 732
    :try_start_11
    iget-boolean v1, v12, Lo21;->c:Z

    .line 733
    .line 734
    if-eqz v1, :cond_e

    .line 735
    .line 736
    iget-object v1, v5, Lzi;->b:Ljava/lang/Object;

    .line 737
    .line 738
    monitor-enter v1
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    .line 739
    :try_start_12
    sget-object v0, Lyi;->INITIALIZED:Lyi;

    .line 740
    .line 741
    iput-object v0, v5, Lzi;->p:Lyi;

    .line 742
    .line 743
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_4

    .line 744
    :try_start_13
    invoke-virtual {v11, v3}, Lfb;->a(Ljava/lang/Object;)Z
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_6

    .line 745
    .line 746
    .line 747
    goto/16 :goto_c

    .line 748
    .line 749
    :catchall_4
    move-exception v0

    .line 750
    :try_start_14
    monitor-exit v1
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_4

    .line 751
    :try_start_15
    throw v0

    .line 752
    :cond_e
    instance-of v1, v0, Lti;

    .line 753
    .line 754
    if-eqz v1, :cond_f

    .line 755
    .line 756
    new-instance v1, Ljava/lang/StringBuilder;

    .line 757
    .line 758
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 759
    .line 760
    .line 761
    const-string v2, "Device reporting less cameras than anticipated. On real devices: Retrying initialization might resolve temporary camera errors. On emulators: Ensure virtual camera configuration matches supported camera features as reported by PackageManager#hasSystemFeature. Available cameras: "

    .line 762
    .line 763
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 764
    .line 765
    .line 766
    move-object v2, v0

    .line 767
    check-cast v2, Lti;

    .line 768
    .line 769
    iget v2, v2, Lti;->V:I

    .line 770
    .line 771
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 772
    .line 773
    .line 774
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 775
    .line 776
    .line 777
    move-result-object v1

    .line 778
    const-string v2, "CameraX"

    .line 779
    .line 780
    invoke-static {v2, v1, v0}, Lnf2;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 781
    .line 782
    .line 783
    new-instance v0, Lfh0;

    .line 784
    .line 785
    new-instance v2, Lhi;

    .line 786
    .line 787
    invoke-direct {v2, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 788
    .line 789
    .line 790
    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 791
    .line 792
    .line 793
    invoke-virtual {v11, v0}, Lfb;->c(Ljava/lang/Throwable;)Z

    .line 794
    .line 795
    .line 796
    goto :goto_11

    .line 797
    :cond_f
    instance-of v1, v0, Lfh0;

    .line 798
    .line 799
    if-eqz v1, :cond_10

    .line 800
    .line 801
    invoke-virtual {v11, v0}, Lfb;->c(Ljava/lang/Throwable;)Z

    .line 802
    .line 803
    .line 804
    goto :goto_11

    .line 805
    :cond_10
    new-instance v1, Lfh0;

    .line 806
    .line 807
    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 808
    .line 809
    .line 810
    invoke-virtual {v11, v1}, Lfb;->c(Ljava/lang/Throwable;)Z

    .line 811
    .line 812
    .line 813
    :goto_11
    iget-object v0, v5, Lzi;->n:Lxg;

    .line 814
    .line 815
    invoke-virtual {v0}, Lxg;->f()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_6

    .line 816
    .line 817
    .line 818
    goto/16 :goto_c

    .line 819
    .line 820
    :goto_12
    return-void

    .line 821
    :catchall_5
    move-exception v0

    .line 822
    :try_start_16
    monitor-exit v1
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_5

    .line 823
    :try_start_17
    throw v0
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_6

    .line 824
    :catchall_6
    move-exception v0

    .line 825
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 826
    .line 827
    .line 828
    throw v0

    .line 829
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
