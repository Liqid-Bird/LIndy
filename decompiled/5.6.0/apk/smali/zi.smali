.class public final Lzi;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final s:Ljava/lang/Object;

.field public static final t:Landroid/util/SparseArray;


# instance fields
.field public final a:Lch;

.field public final b:Ljava/lang/Object;

.field public final c:Lbj;

.field public final d:Ljava/util/concurrent/Executor;

.field public final e:Landroid/os/Handler;

.field public final f:Landroid/os/HandlerThread;

.field public g:Lye;

.field public h:Lei;

.field public i:Lsi;

.field public j:Ldk0;

.field public k:Lx0;

.field public final l:Lp21;

.field public final m:Lib;

.field public final n:Lxg;

.field public final o:Lcf1;

.field public p:Lyi;

.field public q:Lkn0;

.field public final r:Ljava/lang/Integer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/Object;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lzi;->s:Ljava/lang/Object;

    .line 7
    .line 8
    new-instance v0, Landroid/util/SparseArray;

    .line 9
    .line 10
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v0, Lzi;->t:Landroid/util/SparseArray;

    .line 14
    .line 15
    return-void
.end method

.method public constructor <init>(Lm40;Lnl0;)V
    .locals 10

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lch;

    .line 5
    .line 6
    invoke-direct {v0}, Lch;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lzi;->a:Lch;

    .line 10
    .line 11
    new-instance v0, Ljava/lang/Object;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lzi;->b:Ljava/lang/Object;

    .line 17
    .line 18
    sget-object v0, Lyi;->UNINITIALIZED:Lyi;

    .line 19
    .line 20
    iput-object v0, p0, Lzi;->p:Lyi;

    .line 21
    .line 22
    sget-object v0, Lwg0;->X:Lwg0;

    .line 23
    .line 24
    iput-object v0, p0, Lzi;->q:Lkn0;

    .line 25
    .line 26
    invoke-static {p1}, Lzo;->a(Landroid/content/Context;)Landroid/content/Context;

    .line 27
    .line 28
    .line 29
    move-result-object v3

    .line 30
    const/16 v1, 0x280

    .line 31
    .line 32
    const/4 v2, 0x0

    .line 33
    if-eqz p2, :cond_0

    .line 34
    .line 35
    iget-object p1, p2, Lnl0;->a:Lbj;

    .line 36
    .line 37
    iput-object p1, p0, Lzi;->c:Lbj;

    .line 38
    .line 39
    goto/16 :goto_7

    .line 40
    .line 41
    :cond_0
    const-string p2, "CameraX"

    .line 42
    .line 43
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    :goto_0
    instance-of v4, v0, Landroid/content/ContextWrapper;

    .line 48
    .line 49
    if-eqz v4, :cond_2

    .line 50
    .line 51
    instance-of v4, v0, Landroid/app/Application;

    .line 52
    .line 53
    if-eqz v4, :cond_1

    .line 54
    .line 55
    check-cast v0, Landroid/app/Application;

    .line 56
    .line 57
    goto :goto_1

    .line 58
    :cond_1
    check-cast v0, Landroid/content/ContextWrapper;

    .line 59
    .line 60
    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    goto :goto_0

    .line 65
    :cond_2
    move-object v0, v2

    .line 66
    :goto_1
    instance-of v4, v0, Laj;

    .line 67
    .line 68
    if-eqz v4, :cond_3

    .line 69
    .line 70
    check-cast v0, Laj;

    .line 71
    .line 72
    goto :goto_6

    .line 73
    :cond_3
    :try_start_0
    invoke-static {p1}, Lzo;->a(Landroid/content/Context;)Landroid/content/Context;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    new-instance v4, Landroid/content/ComponentName;

    .line 82
    .line 83
    const-class v5, Landroidx/camera/core/impl/MetadataHolderService;

    .line 84
    .line 85
    invoke-direct {v4, p1, v5}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v0, v4, v1}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    iget-object p1, p1, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    .line 93
    .line 94
    if-eqz p1, :cond_4

    .line 95
    .line 96
    const-string v0, "androidx.camera.core.impl.MetadataHolderService.DEFAULT_CONFIG_PROVIDER"

    .line 97
    .line 98
    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object p1

    .line 102
    goto :goto_3

    .line 103
    :catch_0
    move-exception v0

    .line 104
    :goto_2
    move-object p1, v0

    .line 105
    goto :goto_5

    .line 106
    :catch_1
    move-exception v0

    .line 107
    goto :goto_2

    .line 108
    :catch_2
    move-exception v0

    .line 109
    goto :goto_2

    .line 110
    :catch_3
    move-exception v0

    .line 111
    goto :goto_2

    .line 112
    :catch_4
    move-exception v0

    .line 113
    goto :goto_2

    .line 114
    :catch_5
    move-exception v0

    .line 115
    goto :goto_2

    .line 116
    :catch_6
    move-exception v0

    .line 117
    goto :goto_2

    .line 118
    :cond_4
    move-object p1, v2

    .line 119
    :goto_3
    if-nez p1, :cond_5

    .line 120
    .line 121
    const-string p1, "No default CameraXConfig.Provider specified in meta-data. The most likely cause is you did not include a default implementation in your build such as \'camera-camera2\'."

    .line 122
    .line 123
    invoke-static {p2, p1}, Lnf2;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    :goto_4
    move-object v0, v2

    .line 127
    goto :goto_6

    .line 128
    :cond_5
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 129
    .line 130
    .line 131
    move-result-object p1

    .line 132
    invoke-virtual {p1, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 133
    .line 134
    .line 135
    move-result-object p1

    .line 136
    invoke-virtual {p1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object p1

    .line 140
    move-object v0, p1

    .line 141
    check-cast v0, Laj;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 142
    .line 143
    goto :goto_6

    .line 144
    :goto_5
    const-string v0, "Failed to retrieve default CameraXConfig.Provider from meta-data"

    .line 145
    .line 146
    invoke-static {p2, v0, p1}, Lnf2;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 147
    .line 148
    .line 149
    goto :goto_4

    .line 150
    :goto_6
    if-eqz v0, :cond_13

    .line 151
    .line 152
    invoke-interface {v0}, Laj;->getCameraXConfig()Lbj;

    .line 153
    .line 154
    .line 155
    move-result-object p1

    .line 156
    iput-object p1, p0, Lzi;->c:Lbj;

    .line 157
    .line 158
    :goto_7
    iget-object p1, p1, Lbj;->V:Lhu0;

    .line 159
    .line 160
    sget-object p2, Lbj;->f0:Lf7;

    .line 161
    .line 162
    invoke-virtual {p1, p2, v2}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    .line 164
    .line 165
    move-result-object p1

    .line 166
    check-cast p1, Loz0;

    .line 167
    .line 168
    if-eqz p1, :cond_6

    .line 169
    .line 170
    const-string p2, "CameraX"

    .line 171
    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    .line 173
    .line 174
    const-string v1, "QuirkSettings from CameraXConfig: "

    .line 175
    .line 176
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 177
    .line 178
    .line 179
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 180
    .line 181
    .line 182
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    invoke-static {p2, v0}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    .line 188
    .line 189
    goto :goto_a

    .line 190
    :cond_6
    const-string p1, "QuirkSettingsLoader"

    .line 191
    .line 192
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 193
    .line 194
    .line 195
    move-result-object p2

    .line 196
    :try_start_1
    new-instance v0, Landroid/content/ComponentName;

    .line 197
    .line 198
    const-class v4, Lqz0;

    .line 199
    .line 200
    invoke-direct {v0, v3, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 201
    .line 202
    .line 203
    invoke-virtual {p2, v0, v1}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;

    .line 204
    .line 205
    .line 206
    move-result-object p2

    .line 207
    iget-object p2, p2, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    .line 208
    .line 209
    if-nez p2, :cond_7

    .line 210
    .line 211
    const-string p2, "No metadata in MetadataHolderService."

    .line 212
    .line 213
    invoke-static {p1, p2}, Lnf2;->k(Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    .line 215
    .line 216
    :goto_8
    move-object p1, v2

    .line 217
    goto :goto_9

    .line 218
    :cond_7
    invoke-static {v3, p2}, Lqg2;->a(Landroid/content/Context;Landroid/os/Bundle;)Loz0;

    .line 219
    .line 220
    .line 221
    move-result-object p1
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_7

    .line 222
    goto :goto_9

    .line 223
    :catch_7
    const-string p2, "QuirkSettings$MetadataHolderService is not found."

    .line 224
    .line 225
    invoke-static {p1, p2}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    .line 227
    .line 228
    goto :goto_8

    .line 229
    :goto_9
    const-string p2, "CameraX"

    .line 230
    .line 231
    new-instance v0, Ljava/lang/StringBuilder;

    .line 232
    .line 233
    const-string v1, "QuirkSettings from app metadata: "

    .line 234
    .line 235
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 236
    .line 237
    .line 238
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 239
    .line 240
    .line 241
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 242
    .line 243
    .line 244
    move-result-object v0

    .line 245
    invoke-static {p2, v0}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    .line 247
    .line 248
    :goto_a
    if-nez p1, :cond_8

    .line 249
    .line 250
    sget-object p1, Lpz0;->b:Loz0;

    .line 251
    .line 252
    const-string p2, "CameraX"

    .line 253
    .line 254
    new-instance v0, Ljava/lang/StringBuilder;

    .line 255
    .line 256
    const-string v1, "QuirkSettings by default: "

    .line 257
    .line 258
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 259
    .line 260
    .line 261
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 262
    .line 263
    .line 264
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 265
    .line 266
    .line 267
    move-result-object v0

    .line 268
    invoke-static {p2, v0}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    .line 270
    .line 271
    :cond_8
    sget-object p2, Lpz0;->c:Lpz0;

    .line 272
    .line 273
    iget-object p2, p2, Lpz0;->a:Lbs0;

    .line 274
    .line 275
    iget-object v1, p2, Lbs0;->c:Ljava/lang/Object;

    .line 276
    .line 277
    monitor-enter v1

    .line 278
    :try_start_2
    iget-object v0, p2, Lbs0;->d:Ljava/lang/Object;

    .line 279
    .line 280
    check-cast v0, Ljava/util/concurrent/atomic/AtomicReference;

    .line 281
    .line 282
    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    .line 284
    .line 285
    move-result-object v0

    .line 286
    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 287
    .line 288
    .line 289
    move-result p1

    .line 290
    const/4 v0, 0x0

    .line 291
    const/4 v4, 0x1

    .line 292
    if-eqz p1, :cond_9

    .line 293
    .line 294
    monitor-exit v1

    .line 295
    goto :goto_c

    .line 296
    :catchall_0
    move-exception v0

    .line 297
    move-object p0, v0

    .line 298
    goto/16 :goto_16

    .line 299
    .line 300
    :cond_9
    iget p1, p2, Lbs0;->a:I

    .line 301
    .line 302
    add-int/2addr p1, v4

    .line 303
    iput p1, p2, Lbs0;->a:I

    .line 304
    .line 305
    iget-boolean v5, p2, Lbs0;->b:Z

    .line 306
    .line 307
    if-eqz v5, :cond_a

    .line 308
    .line 309
    monitor-exit v1

    .line 310
    goto :goto_c

    .line 311
    :cond_a
    iput-boolean v4, p2, Lbs0;->b:Z

    .line 312
    .line 313
    iget-object v5, p2, Lbs0;->f:Ljava/lang/Object;

    .line 314
    .line 315
    check-cast v5, Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 316
    .line 317
    invoke-virtual {v5}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    .line 318
    .line 319
    .line 320
    move-result-object v5

    .line 321
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 322
    :goto_b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 323
    .line 324
    .line 325
    move-result v1

    .line 326
    if-eqz v1, :cond_b

    .line 327
    .line 328
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 329
    .line 330
    .line 331
    move-result-object v1

    .line 332
    check-cast v1, Lvb1;

    .line 333
    .line 334
    invoke-virtual {v1, p1}, Lvb1;->a(I)V

    .line 335
    .line 336
    .line 337
    goto :goto_b

    .line 338
    :cond_b
    iget-object v5, p2, Lbs0;->c:Ljava/lang/Object;

    .line 339
    .line 340
    monitor-enter v5

    .line 341
    :try_start_3
    iget v1, p2, Lbs0;->a:I

    .line 342
    .line 343
    if-ne v1, p1, :cond_12

    .line 344
    .line 345
    iput-boolean v0, p2, Lbs0;->b:Z

    .line 346
    .line 347
    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 348
    :goto_c
    iget-object p1, p0, Lzi;->c:Lbj;

    .line 349
    .line 350
    iget-object p1, p1, Lbj;->V:Lhu0;

    .line 351
    .line 352
    sget-object p2, Lbj;->Z:Lf7;

    .line 353
    .line 354
    invoke-virtual {p1, p2, v2}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 355
    .line 356
    .line 357
    move-result-object p1

    .line 358
    check-cast p1, Ljava/util/concurrent/Executor;

    .line 359
    .line 360
    iget-object p2, p0, Lzi;->c:Lbj;

    .line 361
    .line 362
    iget-object p2, p2, Lbj;->V:Lhu0;

    .line 363
    .line 364
    sget-object v1, Lbj;->a0:Lf7;

    .line 365
    .line 366
    invoke-virtual {p2, v1, v2}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    .line 368
    .line 369
    move-result-object p2

    .line 370
    check-cast p2, Landroid/os/Handler;

    .line 371
    .line 372
    if-nez p1, :cond_c

    .line 373
    .line 374
    new-instance p1, Lwe;

    .line 375
    .line 376
    invoke-direct {p1}, Lwe;-><init>()V

    .line 377
    .line 378
    .line 379
    :cond_c
    iput-object p1, p0, Lzi;->d:Ljava/util/concurrent/Executor;

    .line 380
    .line 381
    if-nez p2, :cond_d

    .line 382
    .line 383
    new-instance p2, Landroid/os/HandlerThread;

    .line 384
    .line 385
    const-string v1, "CameraX-scheduler"

    .line 386
    .line 387
    const/16 v5, 0xa

    .line 388
    .line 389
    invoke-direct {p2, v1, v5}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 390
    .line 391
    .line 392
    iput-object p2, p0, Lzi;->f:Landroid/os/HandlerThread;

    .line 393
    .line 394
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 395
    .line 396
    .line 397
    invoke-virtual {p2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 398
    .line 399
    .line 400
    move-result-object p2

    .line 401
    invoke-static {p2}, Lyd2;->a(Landroid/os/Looper;)Landroid/os/Handler;

    .line 402
    .line 403
    .line 404
    move-result-object p2

    .line 405
    iput-object p2, p0, Lzi;->e:Landroid/os/Handler;

    .line 406
    .line 407
    goto :goto_d

    .line 408
    :cond_d
    iput-object v2, p0, Lzi;->f:Landroid/os/HandlerThread;

    .line 409
    .line 410
    iput-object p2, p0, Lzi;->e:Landroid/os/Handler;

    .line 411
    .line 412
    :goto_d
    iget-object v1, p0, Lzi;->c:Lbj;

    .line 413
    .line 414
    sget-object v5, Lbj;->b0:Lf7;

    .line 415
    .line 416
    invoke-interface {v1, v5, v2}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 417
    .line 418
    .line 419
    move-result-object v1

    .line 420
    check-cast v1, Ljava/lang/Integer;

    .line 421
    .line 422
    iput-object v1, p0, Lzi;->r:Ljava/lang/Integer;

    .line 423
    .line 424
    sget-object v2, Lzi;->s:Ljava/lang/Object;

    .line 425
    .line 426
    monitor-enter v2

    .line 427
    if-nez v1, :cond_e

    .line 428
    .line 429
    :try_start_4
    monitor-exit v2

    .line 430
    goto :goto_f

    .line 431
    :catchall_1
    move-exception v0

    .line 432
    move-object p0, v0

    .line 433
    goto/16 :goto_14

    .line 434
    .line 435
    :cond_e
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 436
    .line 437
    .line 438
    move-result v5

    .line 439
    const-string v6, "minLogLevel"

    .line 440
    .line 441
    const/4 v7, 0x3

    .line 442
    const/4 v8, 0x6

    .line 443
    invoke-static {v5, v7, v8, v6}, Lng2;->d(IIILjava/lang/String;)V

    .line 444
    .line 445
    .line 446
    sget-object v5, Lzi;->t:Landroid/util/SparseArray;

    .line 447
    .line 448
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 449
    .line 450
    .line 451
    move-result v6

    .line 452
    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 453
    .line 454
    .line 455
    move-result-object v6

    .line 456
    if-eqz v6, :cond_f

    .line 457
    .line 458
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 459
    .line 460
    .line 461
    move-result v6

    .line 462
    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 463
    .line 464
    .line 465
    move-result-object v6

    .line 466
    check-cast v6, Ljava/lang/Integer;

    .line 467
    .line 468
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 469
    .line 470
    .line 471
    move-result v6

    .line 472
    add-int/2addr v6, v4

    .line 473
    goto :goto_e

    .line 474
    :cond_f
    move v6, v4

    .line 475
    :goto_e
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 476
    .line 477
    .line 478
    move-result v1

    .line 479
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 480
    .line 481
    .line 482
    move-result-object v6

    .line 483
    invoke-virtual {v5, v1, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 484
    .line 485
    .line 486
    invoke-static {}, Lzi;->c()V

    .line 487
    .line 488
    .line 489
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 490
    :goto_f
    iget-object v1, p0, Lzi;->c:Lbj;

    .line 491
    .line 492
    iget-object v1, v1, Lbj;->V:Lhu0;

    .line 493
    .line 494
    sget-object v2, Lbj;->e0:Lf7;

    .line 495
    .line 496
    sget-object v5, Lp21;->a:Lah;

    .line 497
    .line 498
    invoke-virtual {v1, v2, v5}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 499
    .line 500
    .line 501
    move-result-object v1

    .line 502
    check-cast v1, Lp21;

    .line 503
    .line 504
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 505
    .line 506
    .line 507
    invoke-interface {v1}, Lp21;->b()J

    .line 508
    .line 509
    .line 510
    move-result-wide v5

    .line 511
    instance-of v2, v1, Lah;

    .line 512
    .line 513
    if-eqz v2, :cond_10

    .line 514
    .line 515
    check-cast v1, Lah;

    .line 516
    .line 517
    iget v1, v1, Lah;->b:I

    .line 518
    .line 519
    packed-switch v1, :pswitch_data_0

    .line 520
    .line 521
    .line 522
    new-instance v1, Lah;

    .line 523
    .line 524
    invoke-direct {v1, v5, v6, v4}, Lah;-><init>(JI)V

    .line 525
    .line 526
    .line 527
    goto :goto_10

    .line 528
    :pswitch_0
    new-instance v1, Lah;

    .line 529
    .line 530
    invoke-direct {v1, v5, v6, v0}, Lah;-><init>(JI)V

    .line 531
    .line 532
    .line 533
    goto :goto_10

    .line 534
    :cond_10
    new-instance v2, Ltg1;

    .line 535
    .line 536
    invoke-direct {v2, v5, v6, v1}, Ltg1;-><init>(JLp21;)V

    .line 537
    .line 538
    .line 539
    move-object v1, v2

    .line 540
    :goto_10
    iput-object v1, p0, Lzi;->l:Lp21;

    .line 541
    .line 542
    new-instance v1, Lxg;

    .line 543
    .line 544
    new-instance v2, Lfe0;

    .line 545
    .line 546
    invoke-direct {v2, p2}, Lfe0;-><init>(Landroid/os/Handler;)V

    .line 547
    .line 548
    .line 549
    invoke-direct {v1, p1, v2}, Lxg;-><init>(Ljava/util/concurrent/Executor;Lfe0;)V

    .line 550
    .line 551
    .line 552
    iput-object v1, p0, Lzi;->n:Lxg;

    .line 553
    .line 554
    new-instance p2, Lwi;

    .line 555
    .line 556
    invoke-direct {p2, v3}, Lwi;-><init>(Landroid/content/Context;)V

    .line 557
    .line 558
    .line 559
    new-instance v1, Lcf1;

    .line 560
    .line 561
    invoke-direct {v1, p2}, Lcf1;-><init>(Lj90;)V

    .line 562
    .line 563
    .line 564
    iput-object v1, p0, Lzi;->o:Lcf1;

    .line 565
    .line 566
    iget-object p2, p0, Lzi;->b:Ljava/lang/Object;

    .line 567
    .line 568
    monitor-enter p2

    .line 569
    :try_start_5
    iget-object v1, p0, Lzi;->p:Lyi;

    .line 570
    .line 571
    sget-object v2, Lyi;->UNINITIALIZED:Lyi;

    .line 572
    .line 573
    if-ne v1, v2, :cond_11

    .line 574
    .line 575
    move v0, v4

    .line 576
    :cond_11
    const-string v1, "CameraX.initInternal() should only be called once per instance"

    .line 577
    .line 578
    invoke-static {v1, v0}, Lng2;->f(Ljava/lang/String;Z)V

    .line 579
    .line 580
    .line 581
    sget-object v0, Lyi;->INITIALIZING:Lyi;

    .line 582
    .line 583
    iput-object v0, p0, Lzi;->p:Lyi;

    .line 584
    .line 585
    new-instance v6, Lfb;

    .line 586
    .line 587
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 588
    .line 589
    .line 590
    new-instance v0, Lw11;

    .line 591
    .line 592
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 593
    .line 594
    .line 595
    iput-object v0, v6, Lfb;->c:Lw11;

    .line 596
    .line 597
    new-instance v9, Lib;

    .line 598
    .line 599
    invoke-direct {v9, v6}, Lib;-><init>(Lfb;)V

    .line 600
    .line 601
    .line 602
    iput-object v9, v6, Lfb;->b:Lib;

    .line 603
    .line 604
    const-class v0, Lgp;

    .line 605
    .line 606
    iput-object v0, v6, Lfb;->a:Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 607
    .line 608
    :try_start_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 609
    .line 610
    .line 611
    move-result-wide v7

    .line 612
    new-instance v1, Lxi;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_8
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 613
    .line 614
    const/4 v5, 0x1

    .line 615
    move-object v2, p0

    .line 616
    move-object v4, p1

    .line 617
    :try_start_7
    invoke-direct/range {v1 .. v8}, Lxi;-><init>(Lzi;Landroid/content/Context;Ljava/util/concurrent/Executor;ILfb;J)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_9
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 618
    .line 619
    .line 620
    :try_start_8
    invoke-interface {v4, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 621
    .line 622
    .line 623
    const-string p1, "CameraX initInternal"

    .line 624
    .line 625
    iput-object p1, v6, Lfb;->a:Ljava/lang/Object;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 626
    .line 627
    goto :goto_13

    .line 628
    :catch_8
    move-exception v0

    .line 629
    :goto_11
    move-object p1, v0

    .line 630
    goto :goto_12

    .line 631
    :catch_9
    move-exception v0

    .line 632
    move-object p0, v2

    .line 633
    goto :goto_11

    .line 634
    :goto_12
    :try_start_9
    invoke-virtual {v9, p1}, Lib;->b(Ljava/lang/Throwable;)Z

    .line 635
    .line 636
    .line 637
    :goto_13
    monitor-exit p2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 638
    iput-object v9, p0, Lzi;->m:Lib;

    .line 639
    .line 640
    return-void

    .line 641
    :catchall_2
    move-exception v0

    .line 642
    move-object p0, v0

    .line 643
    :try_start_a
    monitor-exit p2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 644
    throw p0

    .line 645
    :goto_14
    :try_start_b
    monitor-exit v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 646
    throw p0

    .line 647
    :catchall_3
    move-exception v0

    .line 648
    move-object p0, v0

    .line 649
    goto :goto_15

    .line 650
    :cond_12
    :try_start_c
    iget-object p1, p2, Lbs0;->f:Ljava/lang/Object;

    .line 651
    .line 652
    check-cast p1, Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 653
    .line 654
    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    .line 655
    .line 656
    .line 657
    move-result-object p1

    .line 658
    iget v1, p2, Lbs0;->a:I

    .line 659
    .line 660
    monitor-exit v5

    .line 661
    move-object v5, p1

    .line 662
    move p1, v1

    .line 663
    goto/16 :goto_b

    .line 664
    .line 665
    :goto_15
    monitor-exit v5
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 666
    throw p0

    .line 667
    :goto_16
    :try_start_d
    monitor-exit v1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    .line 668
    throw p0

    .line 669
    :cond_13
    const-string p0, "CameraX is not configured properly. The most likely cause is you did not include a default implementation in your build such as \'camera-camera2\'."

    .line 670
    .line 671
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 672
    .line 673
    .line 674
    throw v2

    .line 675
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public static a(Ljava/lang/Integer;)V
    .locals 3

    .line 1
    sget-object v0, Lzi;->s:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    if-nez p0, :cond_0

    .line 5
    .line 6
    :try_start_0
    monitor-exit v0

    .line 7
    return-void

    .line 8
    :catchall_0
    move-exception p0

    .line 9
    goto :goto_1

    .line 10
    :cond_0
    sget-object v1, Lzi;->t:Landroid/util/SparseArray;

    .line 11
    .line 12
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    check-cast v2, Ljava/lang/Integer;

    .line 21
    .line 22
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    add-int/lit8 v2, v2, -0x1

    .line 27
    .line 28
    if-nez v2, :cond_1

    .line 29
    .line 30
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    invoke-virtual {v1, p0}, Landroid/util/SparseArray;->remove(I)V

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 39
    .line 40
    .line 41
    move-result p0

    .line 42
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    invoke-virtual {v1, p0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    :goto_0
    invoke-static {}, Lzi;->c()V

    .line 50
    .line 51
    .line 52
    monitor-exit v0

    .line 53
    return-void

    .line 54
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    throw p0
.end method

.method public static b(Lyg;)V
    .locals 6

    .line 1
    invoke-static {}, Lph2;->b()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_4

    .line 6
    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    iget p0, p0, Lyg;->a:I

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 p0, -0x1

    .line 13
    :goto_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 14
    .line 15
    const/16 v1, 0x1d

    .line 16
    .line 17
    const-string v2, "CX:CameraProvider-RetryStatus"

    .line 18
    .line 19
    if-lt v0, v1, :cond_1

    .line 20
    .line 21
    invoke-static {v2}, Lph2;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-static {p0, v0}, Lp4;->h(ILjava/lang/String;)V

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :cond_1
    invoke-static {v2}, Lph2;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    const-string v1, "traceCounter"

    .line 34
    .line 35
    :try_start_0
    sget-object v2, Lph2;->e:Ljava/lang/reflect/Method;

    .line 36
    .line 37
    if-nez v2, :cond_2

    .line 38
    .line 39
    const-class v2, Landroid/os/Trace;

    .line 40
    .line 41
    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    .line 42
    .line 43
    const-class v4, Ljava/lang/String;

    .line 44
    .line 45
    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 46
    .line 47
    filled-new-array {v3, v4, v5}, [Ljava/lang/Class;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    invoke-virtual {v2, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    sput-object v2, Lph2;->e:Ljava/lang/reflect/Method;

    .line 56
    .line 57
    goto :goto_1

    .line 58
    :catch_0
    move-exception p0

    .line 59
    goto :goto_2

    .line 60
    :cond_2
    :goto_1
    if-eqz v2, :cond_3

    .line 61
    .line 62
    sget-wide v3, Lph2;->a:J

    .line 63
    .line 64
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    filled-new-array {v3, v0, p0}, [Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    const/4 v0, 0x0

    .line 77
    invoke-virtual {v2, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    goto :goto_3

    .line 81
    :cond_3
    const-string p0, "Required value was null."

    .line 82
    .line 83
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 84
    .line 85
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    :goto_2
    invoke-static {v1, p0}, Lph2;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 90
    .line 91
    .line 92
    :cond_4
    :goto_3
    return-void
.end method

.method public static c()V
    .locals 3

    .line 1
    sget-object v0, Lzi;->t:Landroid/util/SparseArray;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x3

    .line 8
    if-nez v1, :cond_0

    .line 9
    .line 10
    sput v2, Lnf2;->a:I

    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    if-eqz v1, :cond_1

    .line 18
    .line 19
    sput v2, Lnf2;->a:I

    .line 20
    .line 21
    return-void

    .line 22
    :cond_1
    const/4 v1, 0x4

    .line 23
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    if-eqz v2, :cond_2

    .line 28
    .line 29
    sput v1, Lnf2;->a:I

    .line 30
    .line 31
    return-void

    .line 32
    :cond_2
    const/4 v1, 0x5

    .line 33
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    if-eqz v2, :cond_3

    .line 38
    .line 39
    sput v1, Lnf2;->a:I

    .line 40
    .line 41
    return-void

    .line 42
    :cond_3
    const/4 v1, 0x6

    .line 43
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    if-eqz v0, :cond_4

    .line 48
    .line 49
    sput v1, Lnf2;->a:I

    .line 50
    .line 51
    :cond_4
    return-void
.end method
