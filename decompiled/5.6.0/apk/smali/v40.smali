.class public final Lv40;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static y:J = 0x1L

.field public static final z:Ljava/util/HashMap;


# instance fields
.field public final a:Lio/flutter/embedding/engine/FlutterJNI;

.field public final b:Lio/flutter/embedding/engine/renderer/e;

.field public final c:Llt;

.field public final d:Ljw;

.field public final e:Lwn0;

.field public final f:Lo4;

.field public final g:Lc80;

.field public final h:Lmr1;

.field public final i:Ld50;

.field public final j:Lyc0;

.field public final k:Ld21;

.field public final l:Ldk0;

.field public final m:Lv21;

.field public final n:Lmr1;

.field public final o:Lo61;

.field public final p:Ld50;

.field public final q:Loe1;

.field public final r:Ldk0;

.field public final s:Llw0;

.field public final t:Lkw0;

.field public final u:Lx0;

.field public final v:Ljava/util/HashSet;

.field public final w:J

.field public final x:Lt40;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lv40;->z:Ljava/util/HashMap;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lio/flutter/embedding/engine/FlutterJNI;Llw0;ZZ)V
    .locals 13

    .line 1
    move-object/from16 v0, p3

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Ljava/util/HashSet;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object v1, p0, Lv40;->v:Ljava/util/HashSet;

    .line 12
    .line 13
    new-instance v1, Lt40;

    .line 14
    .line 15
    invoke-direct {v1, p0}, Lt40;-><init>(Lv40;)V

    .line 16
    .line 17
    .line 18
    iput-object v1, p0, Lv40;->x:Lt40;

    .line 19
    .line 20
    sget-wide v1, Lv40;->y:J

    .line 21
    .line 22
    const-wide/16 v3, 0x1

    .line 23
    .line 24
    add-long/2addr v3, v1

    .line 25
    sput-wide v3, Lv40;->y:J

    .line 26
    .line 27
    iput-wide v1, p0, Lv40;->w:J

    .line 28
    .line 29
    sget-object v3, Lv40;->z:Ljava/util/HashMap;

    .line 30
    .line 31
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    invoke-virtual {v3, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    const/4 v1, 0x0

    .line 39
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    invoke-virtual {p1, v2, v1}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    .line 48
    .line 49
    .line 50
    move-result-object v2
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 51
    goto :goto_0

    .line 52
    :catch_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    :goto_0
    invoke-static {}, Lo4;->t()Lo4;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    if-nez p2, :cond_0

    .line 61
    .line 62
    iget-object v4, v3, Lo4;->X:Ljava/lang/Object;

    .line 63
    .line 64
    new-instance v4, Lio/flutter/embedding/engine/FlutterJNI;

    .line 65
    .line 66
    invoke-direct {v4}, Lio/flutter/embedding/engine/FlutterJNI;-><init>()V

    .line 67
    .line 68
    .line 69
    goto :goto_1

    .line 70
    :cond_0
    move-object v4, p2

    .line 71
    :goto_1
    iput-object v4, p0, Lv40;->a:Lio/flutter/embedding/engine/FlutterJNI;

    .line 72
    .line 73
    new-instance v6, Llt;

    .line 74
    .line 75
    iget-wide v7, p0, Lv40;->w:J

    .line 76
    .line 77
    invoke-direct {v6, v4, v2, v7, v8}, Llt;-><init>(Lio/flutter/embedding/engine/FlutterJNI;Landroid/content/res/AssetManager;J)V

    .line 78
    .line 79
    .line 80
    iput-object v6, p0, Lv40;->c:Llt;

    .line 81
    .line 82
    iget-object v2, v6, Llt;->Y:Lrt;

    .line 83
    .line 84
    invoke-virtual {v4, v2}, Lio/flutter/embedding/engine/FlutterJNI;->setPlatformMessageHandler(Lwv0;)V

    .line 85
    .line 86
    .line 87
    invoke-static {}, Lo4;->t()Lo4;

    .line 88
    .line 89
    .line 90
    move-result-object v2

    .line 91
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 92
    .line 93
    .line 94
    new-instance v2, Lo4;

    .line 95
    .line 96
    invoke-direct {v2, v6, v4}, Lo4;-><init>(Llt;Lio/flutter/embedding/engine/FlutterJNI;)V

    .line 97
    .line 98
    .line 99
    iput-object v2, p0, Lv40;->f:Lo4;

    .line 100
    .line 101
    new-instance v2, Lbj2;

    .line 102
    .line 103
    invoke-direct {v2, v6}, Lbj2;-><init>(Llt;)V

    .line 104
    .line 105
    .line 106
    new-instance v2, Lc80;

    .line 107
    .line 108
    invoke-direct {v2, v6}, Lc80;-><init>(Llt;)V

    .line 109
    .line 110
    .line 111
    iput-object v2, p0, Lv40;->g:Lc80;

    .line 112
    .line 113
    new-instance v2, Ldk0;

    .line 114
    .line 115
    const/4 v5, 0x2

    .line 116
    invoke-direct {v2, v6, v5}, Ldk0;-><init>(Llt;I)V

    .line 117
    .line 118
    .line 119
    new-instance v5, Lmr1;

    .line 120
    .line 121
    const/16 v7, 0x11

    .line 122
    .line 123
    invoke-direct {v5, v6, v7}, Lmr1;-><init>(Llt;I)V

    .line 124
    .line 125
    .line 126
    iput-object v5, p0, Lv40;->h:Lmr1;

    .line 127
    .line 128
    new-instance v5, Ld50;

    .line 129
    .line 130
    const/16 v7, 0x13

    .line 131
    .line 132
    invoke-direct {v5, v6, v7}, Ld50;-><init>(Llt;I)V

    .line 133
    .line 134
    .line 135
    iput-object v5, p0, Lv40;->i:Ld50;

    .line 136
    .line 137
    new-instance v5, Lyc0;

    .line 138
    .line 139
    const/4 v7, 0x3

    .line 140
    invoke-direct {v5, v6, v7}, Lyc0;-><init>(Llt;I)V

    .line 141
    .line 142
    .line 143
    iput-object v5, p0, Lv40;->j:Lyc0;

    .line 144
    .line 145
    new-instance v5, Ldk0;

    .line 146
    .line 147
    const/16 v7, 0xd

    .line 148
    .line 149
    invoke-direct {v5, v6, v7}, Ldk0;-><init>(Llt;I)V

    .line 150
    .line 151
    .line 152
    iput-object v5, p0, Lv40;->l:Ldk0;

    .line 153
    .line 154
    new-instance v11, Ldk0;

    .line 155
    .line 156
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 157
    .line 158
    .line 159
    move-result-object v5

    .line 160
    invoke-direct {v11, v6, v5}, Ldk0;-><init>(Llt;Landroid/content/pm/PackageManager;)V

    .line 161
    .line 162
    .line 163
    new-instance v12, Ld21;

    .line 164
    .line 165
    new-instance v5, Lx0;

    .line 166
    .line 167
    sget-object v8, Llb1;->V:Llb1;

    .line 168
    .line 169
    const/4 v9, 0x0

    .line 170
    const/16 v10, 0xc

    .line 171
    .line 172
    const-string v7, "flutter/restoration"

    .line 173
    .line 174
    invoke-direct/range {v5 .. v10}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 175
    .line 176
    .line 177
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 178
    .line 179
    .line 180
    iput-boolean v1, v12, Ld21;->b:Z

    .line 181
    .line 182
    iput-boolean v1, v12, Ld21;->c:Z

    .line 183
    .line 184
    new-instance v1, Ld50;

    .line 185
    .line 186
    const/16 v7, 0x18

    .line 187
    .line 188
    invoke-direct {v1, v7, v12}, Ld50;-><init>(ILjava/lang/Object;)V

    .line 189
    .line 190
    .line 191
    iput-object v5, v12, Ld21;->e:Ljava/lang/Object;

    .line 192
    .line 193
    move/from16 v7, p5

    .line 194
    .line 195
    iput-boolean v7, v12, Ld21;->a:Z

    .line 196
    .line 197
    invoke-virtual {v5, v1}, Lx0;->E(Lnq0;)V

    .line 198
    .line 199
    .line 200
    iput-object v12, p0, Lv40;->k:Ld21;

    .line 201
    .line 202
    new-instance v1, Lv21;

    .line 203
    .line 204
    invoke-direct {v1, v6}, Lv21;-><init>(Llt;)V

    .line 205
    .line 206
    .line 207
    iput-object v1, p0, Lv40;->m:Lv21;

    .line 208
    .line 209
    new-instance v1, Lmr1;

    .line 210
    .line 211
    const/16 v5, 0x16

    .line 212
    .line 213
    invoke-direct {v1, v6, v5}, Lmr1;-><init>(Llt;I)V

    .line 214
    .line 215
    .line 216
    iput-object v1, p0, Lv40;->n:Lmr1;

    .line 217
    .line 218
    new-instance v1, Lo61;

    .line 219
    .line 220
    invoke-direct {v1, v6}, Lo61;-><init>(Llt;)V

    .line 221
    .line 222
    .line 223
    iput-object v1, p0, Lv40;->o:Lo61;

    .line 224
    .line 225
    new-instance v5, Ld50;

    .line 226
    .line 227
    const/16 v7, 0x1b

    .line 228
    .line 229
    invoke-direct {v5, v6, v7}, Ld50;-><init>(Llt;I)V

    .line 230
    .line 231
    .line 232
    iput-object v5, p0, Lv40;->p:Ld50;

    .line 233
    .line 234
    new-instance v12, Loe1;

    .line 235
    .line 236
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 237
    .line 238
    .line 239
    new-instance v5, Lx0;

    .line 240
    .line 241
    const/4 v10, 0x2

    .line 242
    const-string v7, "flutter/system"

    .line 243
    .line 244
    sget-object v8, Lqi0;->a:Lqi0;

    .line 245
    .line 246
    invoke-direct/range {v5 .. v10}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 247
    .line 248
    .line 249
    iput-object v5, v12, Loe1;->V:Ljava/lang/Object;

    .line 250
    .line 251
    iput-object v12, p0, Lv40;->q:Loe1;

    .line 252
    .line 253
    new-instance v5, Ldk0;

    .line 254
    .line 255
    const/16 v7, 0x19

    .line 256
    .line 257
    invoke-direct {v5, v6, v7}, Ldk0;-><init>(Llt;I)V

    .line 258
    .line 259
    .line 260
    iput-object v5, p0, Lv40;->r:Ldk0;

    .line 261
    .line 262
    new-instance v5, Lwn0;

    .line 263
    .line 264
    invoke-direct {v5, p1, v2}, Lwn0;-><init>(Landroid/content/Context;Ldk0;)V

    .line 265
    .line 266
    .line 267
    iput-object v5, p0, Lv40;->e:Lwn0;

    .line 268
    .line 269
    iget-object v2, v3, Lo4;->W:Ljava/lang/Object;

    .line 270
    .line 271
    check-cast v2, Lp50;

    .line 272
    .line 273
    invoke-virtual {v4}, Lio/flutter/embedding/engine/FlutterJNI;->isAttached()Z

    .line 274
    .line 275
    .line 276
    move-result v6

    .line 277
    const/4 v7, 0x0

    .line 278
    if-nez v6, :cond_1

    .line 279
    .line 280
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 281
    .line 282
    .line 283
    move-result-object v6

    .line 284
    invoke-virtual {v2, v6}, Lp50;->e(Landroid/content/Context;)V

    .line 285
    .line 286
    .line 287
    invoke-virtual {v2, p1, v7}, Lp50;->a(Landroid/content/Context;[Ljava/lang/String;)V

    .line 288
    .line 289
    .line 290
    :cond_1
    new-instance v6, Lkw0;

    .line 291
    .line 292
    invoke-direct {v6}, Lkw0;-><init>()V

    .line 293
    .line 294
    .line 295
    iget-object v8, v0, Llw0;->V:Lw40;

    .line 296
    .line 297
    iput-object v8, v6, Lkw0;->V:Lw40;

    .line 298
    .line 299
    iput-object v4, v6, Lkw0;->Y:Lio/flutter/embedding/engine/FlutterJNI;

    .line 300
    .line 301
    iput-object v4, v0, Llw0;->Y:Lio/flutter/embedding/engine/FlutterJNI;

    .line 302
    .line 303
    iget-object v8, p0, Lv40;->x:Lt40;

    .line 304
    .line 305
    invoke-virtual {v4, v8}, Lio/flutter/embedding/engine/FlutterJNI;->addEngineLifecycleListener(Lu40;)V

    .line 306
    .line 307
    .line 308
    invoke-virtual {v4, v0}, Lio/flutter/embedding/engine/FlutterJNI;->setPlatformViewsController(Llw0;)V

    .line 309
    .line 310
    .line 311
    invoke-virtual {v4, v6}, Lio/flutter/embedding/engine/FlutterJNI;->setPlatformViewsController2(Lkw0;)V

    .line 312
    .line 313
    .line 314
    invoke-virtual {v4, v5}, Lio/flutter/embedding/engine/FlutterJNI;->setLocalizationPlugin(Lwn0;)V

    .line 315
    .line 316
    .line 317
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 318
    .line 319
    .line 320
    invoke-virtual {v4, v7}, Lio/flutter/embedding/engine/FlutterJNI;->setDeferredComponentManager(Lpv;)V

    .line 321
    .line 322
    .line 323
    invoke-virtual {v4, v1}, Lio/flutter/embedding/engine/FlutterJNI;->setSettingsChannel(Lo61;)V

    .line 324
    .line 325
    .line 326
    invoke-virtual {v4}, Lio/flutter/embedding/engine/FlutterJNI;->isAttached()Z

    .line 327
    .line 328
    .line 329
    move-result v1

    .line 330
    if-nez v1, :cond_3

    .line 331
    .line 332
    invoke-virtual {v4}, Lio/flutter/embedding/engine/FlutterJNI;->attachToNative()V

    .line 333
    .line 334
    .line 335
    invoke-virtual {v4}, Lio/flutter/embedding/engine/FlutterJNI;->isAttached()Z

    .line 336
    .line 337
    .line 338
    move-result v1

    .line 339
    if-eqz v1, :cond_2

    .line 340
    .line 341
    goto :goto_2

    .line 342
    :cond_2
    const-string p0, "FlutterEngine failed to attach to its native Object reference."

    .line 343
    .line 344
    invoke-static {p0}, Lb5;->s(Ljava/lang/String;)V

    .line 345
    .line 346
    .line 347
    throw v7

    .line 348
    :cond_3
    :goto_2
    new-instance v1, Lio/flutter/embedding/engine/renderer/e;

    .line 349
    .line 350
    invoke-direct {v1, v4}, Lio/flutter/embedding/engine/renderer/e;-><init>(Lio/flutter/embedding/engine/FlutterJNI;)V

    .line 351
    .line 352
    .line 353
    iput-object v1, p0, Lv40;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 354
    .line 355
    iput-object v0, p0, Lv40;->s:Llw0;

    .line 356
    .line 357
    iput-object v6, p0, Lv40;->t:Lkw0;

    .line 358
    .line 359
    new-instance v1, Lx0;

    .line 360
    .line 361
    invoke-direct {v1, v0, v6}, Lx0;-><init>(Llw0;Lkw0;)V

    .line 362
    .line 363
    .line 364
    iput-object v1, p0, Lv40;->u:Lx0;

    .line 365
    .line 366
    new-instance v0, Ljw;

    .line 367
    .line 368
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 369
    .line 370
    .line 371
    move-result-object v1

    .line 372
    invoke-direct {v0, v1, p0, v2}, Ljw;-><init>(Landroid/content/Context;Lv40;Lp50;)V

    .line 373
    .line 374
    .line 375
    iput-object v0, p0, Lv40;->d:Ljw;

    .line 376
    .line 377
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 378
    .line 379
    .line 380
    move-result-object v1

    .line 381
    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 382
    .line 383
    .line 384
    move-result-object v1

    .line 385
    invoke-virtual {v5, v1}, Lwn0;->c(Landroid/content/res/Configuration;)V

    .line 386
    .line 387
    .line 388
    if-eqz p4, :cond_4

    .line 389
    .line 390
    iget-object v1, v2, Lp50;->e:Lo4;

    .line 391
    .line 392
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 393
    .line 394
    .line 395
    invoke-static {p0}, Lqd2;->a(Lv40;)V

    .line 396
    .line 397
    .line 398
    :cond_4
    invoke-static {p1, p0}, Ldi2;->a(Landroid/content/Context;Lv40;)V

    .line 399
    .line 400
    .line 401
    new-instance p0, Lvx0;

    .line 402
    .line 403
    invoke-direct {p0, v11}, Lvx0;-><init>(Ldk0;)V

    .line 404
    .line 405
    .line 406
    invoke-virtual {v0, p0}, Ljw;->a(Ls50;)V

    .line 407
    .line 408
    .line 409
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 7

    .line 1
    iget-object v0, p0, Lv40;->v:Ljava/util/HashSet;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    check-cast v1, Lu40;

    .line 18
    .line 19
    invoke-interface {v1}, Lu40;->a()V

    .line 20
    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    iget-object v0, p0, Lv40;->d:Ljw;

    .line 24
    .line 25
    invoke-virtual {v0}, Ljw;->e()V

    .line 26
    .line 27
    .line 28
    new-instance v1, Ljava/util/HashSet;

    .line 29
    .line 30
    iget-object v2, v0, Ljw;->b:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v2, Ljava/util/HashMap;

    .line 33
    .line 34
    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    invoke-direct {v1, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    if-eqz v3, :cond_4

    .line 50
    .line 51
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    check-cast v3, Ljava/lang/Class;

    .line 56
    .line 57
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    check-cast v4, Ls50;

    .line 62
    .line 63
    if-nez v4, :cond_1

    .line 64
    .line 65
    goto :goto_1

    .line 66
    :cond_1
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v5

    .line 70
    const-string v6, "FlutterEngineConnectionRegistry#remove "

    .line 71
    .line 72
    invoke-virtual {v6, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v5

    .line 76
    invoke-static {v5}, Lhh1;->b(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    :try_start_0
    instance-of v5, v4, Lh1;

    .line 80
    .line 81
    if-eqz v5, :cond_3

    .line 82
    .line 83
    invoke-virtual {v0}, Ljw;->f()Z

    .line 84
    .line 85
    .line 86
    move-result v5

    .line 87
    if-eqz v5, :cond_2

    .line 88
    .line 89
    move-object v5, v4

    .line 90
    check-cast v5, Lh1;

    .line 91
    .line 92
    invoke-interface {v5}, Lh1;->onDetachedFromActivity()V

    .line 93
    .line 94
    .line 95
    :cond_2
    iget-object v5, v0, Ljw;->f:Ljava/io/Serializable;

    .line 96
    .line 97
    check-cast v5, Ljava/util/HashMap;

    .line 98
    .line 99
    invoke-virtual {v5, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    :cond_3
    iget-object v5, v0, Ljw;->e:Ljava/lang/Object;

    .line 103
    .line 104
    check-cast v5, Lr50;

    .line 105
    .line 106
    invoke-interface {v4, v5}, Ls50;->onDetachedFromEngine(Lr50;)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 110
    .line 111
    .line 112
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 113
    .line 114
    .line 115
    goto :goto_1

    .line 116
    :catchall_0
    move-exception p0

    .line 117
    :try_start_1
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 118
    .line 119
    .line 120
    goto :goto_2

    .line 121
    :catchall_1
    move-exception v0

    .line 122
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 123
    .line 124
    .line 125
    :goto_2
    throw p0

    .line 126
    :cond_4
    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    .line 127
    .line 128
    .line 129
    iget-object v0, p0, Lv40;->s:Llw0;

    .line 130
    .line 131
    iget-object v1, v0, Llw0;->f0:Landroid/util/SparseArray;

    .line 132
    .line 133
    :goto_3
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    .line 134
    .line 135
    .line 136
    move-result v2

    .line 137
    const/4 v3, 0x0

    .line 138
    if-lez v2, :cond_5

    .line 139
    .line 140
    invoke-virtual {v1, v3}, Landroid/util/SparseArray;->keyAt(I)I

    .line 141
    .line 142
    .line 143
    move-result v2

    .line 144
    iget-object v3, v0, Llw0;->p0:Lv21;

    .line 145
    .line 146
    invoke-virtual {v3, v2}, Lv21;->r(I)V

    .line 147
    .line 148
    .line 149
    goto :goto_3

    .line 150
    :cond_5
    iget-object v0, p0, Lv40;->t:Lkw0;

    .line 151
    .line 152
    iget-object v1, v0, Lkw0;->b0:Landroid/util/SparseArray;

    .line 153
    .line 154
    :goto_4
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    .line 155
    .line 156
    .line 157
    move-result v2

    .line 158
    if-lez v2, :cond_6

    .line 159
    .line 160
    invoke-virtual {v1, v3}, Landroid/util/SparseArray;->keyAt(I)I

    .line 161
    .line 162
    .line 163
    move-result v2

    .line 164
    iget-object v4, v0, Lkw0;->m0:Ld50;

    .line 165
    .line 166
    invoke-virtual {v4, v2}, Ld50;->m(I)V

    .line 167
    .line 168
    .line 169
    goto :goto_4

    .line 170
    :cond_6
    iget-object v0, p0, Lv40;->c:Llt;

    .line 171
    .line 172
    iget-object v0, v0, Llt;->V:Lio/flutter/embedding/engine/FlutterJNI;

    .line 173
    .line 174
    const/4 v1, 0x0

    .line 175
    invoke-virtual {v0, v1}, Lio/flutter/embedding/engine/FlutterJNI;->setPlatformMessageHandler(Lwv0;)V

    .line 176
    .line 177
    .line 178
    iget-object v0, p0, Lv40;->x:Lt40;

    .line 179
    .line 180
    iget-object v2, p0, Lv40;->a:Lio/flutter/embedding/engine/FlutterJNI;

    .line 181
    .line 182
    invoke-virtual {v2, v0}, Lio/flutter/embedding/engine/FlutterJNI;->removeEngineLifecycleListener(Lu40;)V

    .line 183
    .line 184
    .line 185
    invoke-virtual {v2, v1}, Lio/flutter/embedding/engine/FlutterJNI;->setDeferredComponentManager(Lpv;)V

    .line 186
    .line 187
    .line 188
    invoke-virtual {v2}, Lio/flutter/embedding/engine/FlutterJNI;->detachFromNativeAndReleaseResources()V

    .line 189
    .line 190
    .line 191
    invoke-static {}, Lo4;->t()Lo4;

    .line 192
    .line 193
    .line 194
    move-result-object v0

    .line 195
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 196
    .line 197
    .line 198
    iget-wide v0, p0, Lv40;->w:J

    .line 199
    .line 200
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 201
    .line 202
    .line 203
    move-result-object p0

    .line 204
    sget-object v0, Lv40;->z:Ljava/util/HashMap;

    .line 205
    .line 206
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    .line 208
    .line 209
    return-void
.end method
