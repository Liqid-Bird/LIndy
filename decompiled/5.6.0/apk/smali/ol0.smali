.class public final Lol0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Ljava/lang/Object;

.field public b:Lnl0;

.field public c:Lma0;

.field public d:Lkn0;

.field public e:Lzi;

.field public f:Lrl0;

.field public g:Landroid/content/Context;

.field public final h:Ljava/util/HashMap;

.field public final i:Ljava/util/HashSet;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/lang/Object;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lol0;->a:Ljava/lang/Object;

    .line 10
    .line 11
    sget-object v0, Lwg0;->X:Lwg0;

    .line 12
    .line 13
    iput-object v0, p0, Lol0;->d:Lkn0;

    .line 14
    .line 15
    new-instance v0, Ljava/util/HashMap;

    .line 16
    .line 17
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 18
    .line 19
    .line 20
    iput-object v0, p0, Lol0;->h:Ljava/util/HashMap;

    .line 21
    .line 22
    new-instance v0, Ljava/util/HashSet;

    .line 23
    .line 24
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 25
    .line 26
    .line 27
    iput-object v0, p0, Lol0;->i:Ljava/util/HashSet;

    .line 28
    .line 29
    return-void
.end method

.method public static a(Lol0;Lyl0;Leh;Ldh1;)Lml0;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    move-object/from16 v3, p3

    .line 8
    .line 9
    sget-object v9, Lao;->Y:Lao;

    .line 10
    .line 11
    const-string v4, "CX:bindToLifecycle-internal"

    .line 12
    .line 13
    invoke-static {v4}, Lph2;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v4

    .line 17
    invoke-static {v4}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    :try_start_0
    invoke-static {}, Lnh2;->a()V

    .line 21
    .line 22
    .line 23
    iget-object v4, v0, Lol0;->e:Lzi;

    .line 24
    .line 25
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    iget-object v4, v4, Lzi;->a:Lch;

    .line 29
    .line 30
    invoke-virtual {v4}, Lch;->c()Ljava/util/LinkedHashSet;

    .line 31
    .line 32
    .line 33
    move-result-object v4

    .line 34
    invoke-virtual {v2, v4}, Leh;->c(Ljava/util/LinkedHashSet;)Lvf;

    .line 35
    .line 36
    .line 37
    move-result-object v5

    .line 38
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    const/4 v4, 0x1

    .line 42
    invoke-interface {v5, v4}, Lvf;->j(Z)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, v2}, Lol0;->d(Leh;)Lw1;

    .line 46
    .line 47
    .line 48
    move-result-object v7

    .line 49
    const/4 v6, 0x0

    .line 50
    invoke-static {v7, v6}, Lmx1;->b(Lw1;Lw1;)Lrf;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    iget-object v8, v0, Lol0;->f:Lrl0;

    .line 55
    .line 56
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    iget-object v10, v8, Lrl0;->a:Ljava/lang/Object;

    .line 60
    .line 61
    monitor-enter v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 62
    :try_start_1
    new-instance v11, Lt7;

    .line 63
    .line 64
    invoke-static {v1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 65
    .line 66
    .line 67
    move-result v12

    .line 68
    invoke-direct {v11, v12, v2}, Lt7;-><init>(ILrf;)V

    .line 69
    .line 70
    .line 71
    iget-object v12, v8, Lrl0;->b:Ljava/util/HashMap;

    .line 72
    .line 73
    invoke-virtual {v12, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v11

    .line 77
    check-cast v11, Lml0;

    .line 78
    .line 79
    if-eqz v11, :cond_2

    .line 80
    .line 81
    iget-object v12, v11, Lml0;->X:Lri;

    .line 82
    .line 83
    iget-object v13, v12, Lri;->V:Lx1;

    .line 84
    .line 85
    iget-object v13, v13, Lx1;->V:Lvf;

    .line 86
    .line 87
    invoke-interface {v13}, Lvf;->d()Z

    .line 88
    .line 89
    .line 90
    move-result v13

    .line 91
    if-nez v13, :cond_1

    .line 92
    .line 93
    iget-object v12, v12, Lri;->W:Lx1;

    .line 94
    .line 95
    if-eqz v12, :cond_0

    .line 96
    .line 97
    iget-object v12, v12, Lx1;->V:Lvf;

    .line 98
    .line 99
    invoke-interface {v12}, Lvf;->d()Z

    .line 100
    .line 101
    .line 102
    move-result v12

    .line 103
    if-eqz v12, :cond_0

    .line 104
    .line 105
    goto :goto_0

    .line 106
    :cond_0
    const/4 v12, 0x0

    .line 107
    goto :goto_1

    .line 108
    :cond_1
    :goto_0
    move v12, v4

    .line 109
    :goto_1
    if-eqz v12, :cond_2

    .line 110
    .line 111
    invoke-virtual {v8, v11}, Lrl0;->k(Lml0;)V

    .line 112
    .line 113
    .line 114
    monitor-exit v10

    .line 115
    move-object v11, v6

    .line 116
    goto :goto_2

    .line 117
    :catchall_0
    move-exception v0

    .line 118
    goto/16 :goto_6

    .line 119
    .line 120
    :cond_2
    monitor-exit v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 121
    :goto_2
    :try_start_2
    iget-object v8, v0, Lol0;->f:Lrl0;

    .line 122
    .line 123
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 124
    .line 125
    .line 126
    iget-object v10, v8, Lrl0;->a:Ljava/lang/Object;

    .line 127
    .line 128
    monitor-enter v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 129
    :try_start_3
    iget-object v8, v8, Lrl0;->b:Ljava/util/HashMap;

    .line 130
    .line 131
    invoke-virtual {v8}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 132
    .line 133
    .line 134
    move-result-object v8

    .line 135
    invoke-static {v8}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    .line 136
    .line 137
    .line 138
    move-result-object v8

    .line 139
    monitor-exit v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 140
    :try_start_4
    iget-object v10, v3, Ldh1;->f:Ljava/lang/Object;

    .line 141
    .line 142
    check-cast v10, Ljava/util/List;

    .line 143
    .line 144
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 145
    .line 146
    .line 147
    move-result-object v10

    .line 148
    :cond_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    .line 149
    .line 150
    .line 151
    move-result v12

    .line 152
    if-eqz v12, :cond_6

    .line 153
    .line 154
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    move-result-object v12

    .line 158
    check-cast v12, Laj1;

    .line 159
    .line 160
    invoke-interface {v8}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 161
    .line 162
    .line 163
    move-result-object v13

    .line 164
    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    .line 165
    .line 166
    .line 167
    move-result v14

    .line 168
    if-eqz v14, :cond_3

    .line 169
    .line 170
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 171
    .line 172
    .line 173
    move-result-object v14

    .line 174
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 175
    .line 176
    .line 177
    check-cast v14, Lml0;

    .line 178
    .line 179
    iget-object v15, v14, Lml0;->V:Ljava/lang/Object;

    .line 180
    .line 181
    monitor-enter v15
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 182
    move-object/from16 p2, v6

    .line 183
    .line 184
    :try_start_5
    iget-object v6, v14, Lml0;->X:Lri;

    .line 185
    .line 186
    invoke-virtual {v6}, Lri;->y()Ljava/util/List;

    .line 187
    .line 188
    .line 189
    move-result-object v6

    .line 190
    check-cast v6, Ljava/util/ArrayList;

    .line 191
    .line 192
    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 193
    .line 194
    .line 195
    move-result v6

    .line 196
    monitor-exit v15
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 197
    if-eqz v6, :cond_4

    .line 198
    .line 199
    :try_start_6
    invoke-virtual {v14}, Lml0;->r()Lyl0;

    .line 200
    .line 201
    .line 202
    move-result-object v6

    .line 203
    invoke-virtual {v6, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 204
    .line 205
    .line 206
    move-result v6

    .line 207
    if-eqz v6, :cond_5

    .line 208
    .line 209
    :cond_4
    move-object/from16 v6, p2

    .line 210
    .line 211
    goto :goto_3

    .line 212
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 213
    .line 214
    const-string v1, "Use case %s already bound to a different lifecycle."

    .line 215
    .line 216
    filled-new-array {v12}, [Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    move-result-object v2

    .line 220
    invoke-static {v2, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 221
    .line 222
    .line 223
    move-result-object v2

    .line 224
    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 225
    .line 226
    .line 227
    move-result-object v1

    .line 228
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 229
    .line 230
    .line 231
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 232
    :catchall_1
    move-exception v0

    .line 233
    :try_start_7
    monitor-exit v15
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 234
    :try_start_8
    throw v0

    .line 235
    :cond_6
    move-object/from16 p2, v6

    .line 236
    .line 237
    if-nez v11, :cond_8

    .line 238
    .line 239
    iget-object v14, v0, Lol0;->f:Lrl0;

    .line 240
    .line 241
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 242
    .line 243
    .line 244
    iget-object v4, v0, Lol0;->e:Lzi;

    .line 245
    .line 246
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 247
    .line 248
    .line 249
    iget-object v4, v4, Lzi;->k:Lx0;

    .line 250
    .line 251
    if-eqz v4, :cond_7

    .line 252
    .line 253
    new-instance v6, Lri;

    .line 254
    .line 255
    iget-object v8, v4, Lx0;->X:Ljava/lang/Object;

    .line 256
    .line 257
    move-object v11, v8

    .line 258
    check-cast v11, Lne;

    .line 259
    .line 260
    iget-object v8, v4, Lx0;->Z:Ljava/lang/Object;

    .line 261
    .line 262
    move-object v12, v8

    .line 263
    check-cast v12, Ldk0;

    .line 264
    .line 265
    iget-object v4, v4, Lx0;->Y:Ljava/lang/Object;

    .line 266
    .line 267
    move-object v13, v4

    .line 268
    check-cast v13, Lek1;

    .line 269
    .line 270
    move-object/from16 v8, p2

    .line 271
    .line 272
    move-object v10, v9

    .line 273
    move-object v4, v6

    .line 274
    move-object/from16 v6, p2

    .line 275
    .line 276
    invoke-direct/range {v4 .. v13}, Lri;-><init>(Lvf;Lvf;Lw1;Lw1;Lao;Lao;Lne;Ldk0;Lek1;)V

    .line 277
    .line 278
    .line 279
    iget-object v5, v0, Lol0;->e:Lzi;

    .line 280
    .line 281
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 282
    .line 283
    .line 284
    iget-object v5, v5, Lzi;->o:Lcf1;

    .line 285
    .line 286
    invoke-virtual {v5}, Lcf1;->getValue()Ljava/lang/Object;

    .line 287
    .line 288
    .line 289
    move-result-object v5

    .line 290
    check-cast v5, Ly21;

    .line 291
    .line 292
    invoke-virtual {v14, v1, v4, v5}, Lrl0;->b(Lyl0;Lri;Ly21;)Lml0;

    .line 293
    .line 294
    .line 295
    move-result-object v11

    .line 296
    goto :goto_4

    .line 297
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 298
    .line 299
    const-string v1, "CameraX not initialized yet."

    .line 300
    .line 301
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 302
    .line 303
    .line 304
    throw v0

    .line 305
    :cond_8
    :goto_4
    iget-object v4, v3, Ldh1;->f:Ljava/lang/Object;

    .line 306
    .line 307
    check-cast v4, Ljava/util/List;

    .line 308
    .line 309
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 310
    .line 311
    .line 312
    move-result v4

    .line 313
    if-eqz v4, :cond_9

    .line 314
    .line 315
    goto :goto_5

    .line 316
    :cond_9
    iget-object v4, v0, Lol0;->f:Lrl0;

    .line 317
    .line 318
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 319
    .line 320
    .line 321
    iget-object v5, v0, Lol0;->e:Lzi;

    .line 322
    .line 323
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 324
    .line 325
    .line 326
    iget-object v5, v5, Lzi;->g:Lye;

    .line 327
    .line 328
    if-eqz v5, :cond_a

    .line 329
    .line 330
    iget-object v5, v5, Lye;->e:Lne;

    .line 331
    .line 332
    invoke-virtual {v4, v11, v3, v5}, Lrl0;->a(Lml0;Ldh1;Lne;)V

    .line 333
    .line 334
    .line 335
    iget-object v0, v0, Lol0;->i:Ljava/util/HashSet;

    .line 336
    .line 337
    new-instance v3, Lt7;

    .line 338
    .line 339
    invoke-static {v1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 340
    .line 341
    .line 342
    move-result v1

    .line 343
    invoke-direct {v3, v1, v2}, Lt7;-><init>(ILrf;)V

    .line 344
    .line 345
    .line 346
    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 347
    .line 348
    .line 349
    :goto_5
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 350
    .line 351
    .line 352
    return-object v11

    .line 353
    :cond_a
    :try_start_9
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 354
    .line 355
    const-string v1, "CameraX not initialized yet."

    .line 356
    .line 357
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 358
    .line 359
    .line 360
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 361
    :catchall_2
    move-exception v0

    .line 362
    :try_start_a
    monitor-exit v10
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 363
    :try_start_b
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    .line 364
    :goto_6
    :try_start_c
    monitor-exit v10
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 365
    :try_start_d
    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    .line 366
    :catchall_3
    move-exception v0

    .line 367
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 368
    .line 369
    .line 370
    throw v0
.end method


# virtual methods
.method public final b(Lbj;)V
    .locals 3

    .line 1
    const-string v0, "CX:configureInstanceInternal"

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
    :try_start_0
    iget-object v0, p0, Lol0;->a:Ljava/lang/Object;

    .line 11
    .line 12
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 13
    :try_start_1
    iget-object v1, p0, Lol0;->b:Lnl0;

    .line 14
    .line 15
    if-nez v1, :cond_0

    .line 16
    .line 17
    const/4 v1, 0x1

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    const/4 v1, 0x0

    .line 20
    :goto_0
    const-string v2, "CameraX has already been configured. To use a different configuration, shutdown() must be called."

    .line 21
    .line 22
    invoke-static {v2, v1}, Lng2;->f(Ljava/lang/String;Z)V

    .line 23
    .line 24
    .line 25
    new-instance v1, Lnl0;

    .line 26
    .line 27
    invoke-direct {v1, p1}, Lnl0;-><init>(Lbj;)V

    .line 28
    .line 29
    .line 30
    iput-object v1, p0, Lol0;->b:Lnl0;

    .line 31
    .line 32
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 33
    .line 34
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 35
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :catchall_0
    move-exception p0

    .line 40
    :try_start_3
    monitor-exit v0

    .line 41
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 42
    :catchall_1
    move-exception p0

    .line 43
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 44
    .line 45
    .line 46
    throw p0
.end method

.method public final c(Leh;)Lee;
    .locals 3

    .line 1
    iget-object p1, p1, Leh;->a:Ljava/util/LinkedHashSet;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    check-cast v0, Laf;

    .line 24
    .line 25
    sget-object v0, Laf;->a:Lr7;

    .line 26
    .line 27
    invoke-static {v0, v0}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    if-nez v1, :cond_0

    .line 32
    .line 33
    sget-object v1, Ld10;->a:Ljava/lang/Object;

    .line 34
    .line 35
    monitor-enter v1

    .line 36
    :try_start_0
    sget-object v2, Ld10;->b:Ljava/util/HashMap;

    .line 37
    .line 38
    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    check-cast v0, Lde;

    .line 43
    .line 44
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    iget-object v0, p0, Lol0;->g:Landroid/content/Context;

    .line 46
    .line 47
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    .line 49
    .line 50
    goto :goto_0

    .line 51
    :catchall_0
    move-exception p0

    .line 52
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 53
    throw p0

    .line 54
    :cond_1
    sget-object p0, Lfe;->a:Lee;

    .line 55
    .line 56
    return-object p0
.end method

.method public final d(Leh;)Lw1;
    .locals 4

    .line 1
    const-string v0, "CX:getCameraInfo"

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
    :try_start_0
    iget-object v0, p0, Lol0;->e:Lzi;

    .line 11
    .line 12
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    iget-object v0, v0, Lzi;->a:Lch;

    .line 16
    .line 17
    invoke-virtual {v0}, Lch;->c()Ljava/util/LinkedHashSet;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-virtual {p1, v0}, Leh;->c(Ljava/util/LinkedHashSet;)Lvf;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-interface {v0}, Lvf;->k()Ltf;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0, p1}, Lol0;->c(Leh;)Lee;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    invoke-interface {v0}, Ltf;->f()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    iget-object v2, p1, Lee;->V:Lr7;

    .line 44
    .line 45
    const/4 v3, 0x0

    .line 46
    invoke-static {v1, v3, v2}, Lmx1;->a(Ljava/lang/String;Ljava/lang/String;Lr7;)Lrf;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    iget-object v2, p0, Lol0;->a:Ljava/lang/Object;

    .line 51
    .line 52
    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 53
    :try_start_1
    iget-object v3, p0, Lol0;->h:Ljava/util/HashMap;

    .line 54
    .line 55
    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object v3

    .line 59
    if-nez v3, :cond_0

    .line 60
    .line 61
    new-instance v3, Lw1;

    .line 62
    .line 63
    invoke-direct {v3, v0, p1}, Lw1;-><init>(Ltf;Lce;)V

    .line 64
    .line 65
    .line 66
    iget-object p0, p0, Lol0;->h:Ljava/util/HashMap;

    .line 67
    .line 68
    invoke-virtual {p0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    goto :goto_0

    .line 72
    :catchall_0
    move-exception p0

    .line 73
    goto :goto_1

    .line 74
    :cond_0
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 75
    .line 76
    :try_start_2
    monitor-exit v2

    .line 77
    check-cast v3, Lw1;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 78
    .line 79
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 80
    .line 81
    .line 82
    return-object v3

    .line 83
    :goto_1
    :try_start_3
    monitor-exit v2

    .line 84
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 85
    :catchall_1
    move-exception p0

    .line 86
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 87
    .line 88
    .line 89
    throw p0
.end method

.method public final e(Lzi;Landroid/content/Context;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lol0;->a:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iput-object p1, p0, Lol0;->e:Lzi;

    .line 5
    .line 6
    iput-object p2, p0, Lol0;->g:Landroid/content/Context;

    .line 7
    .line 8
    if-eqz p1, :cond_0

    .line 9
    .line 10
    iget-object p1, p1, Lzi;->n:Lxg;

    .line 11
    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    invoke-static {}, Loo0;->c()Ljava/util/concurrent/ScheduledExecutorService;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    new-instance v1, Lwg;

    .line 22
    .line 23
    invoke-direct {v1, p0, p2}, Lwg;-><init>(Lol0;Ljava/util/concurrent/ScheduledExecutorService;)V

    .line 24
    .line 25
    .line 26
    iget-object v2, p1, Lxg;->n:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 27
    .line 28
    invoke-virtual {v2, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    new-instance v1, Lsg;

    .line 32
    .line 33
    invoke-direct {v1, p1, p0}, Lsg;-><init>(Lxg;Lol0;)V

    .line 34
    .line 35
    .line 36
    check-cast p2, Lfe0;

    .line 37
    .line 38
    invoke-virtual {p2, v1}, Lfe0;->execute(Ljava/lang/Runnable;)V

    .line 39
    .line 40
    .line 41
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :catchall_0
    move-exception p0

    .line 45
    goto :goto_1

    .line 46
    :cond_0
    :goto_0
    monitor-exit v0

    .line 47
    return-void

    .line 48
    :goto_1
    monitor-exit v0

    .line 49
    throw p0
.end method

.method public final f(I)V
    .locals 5

    .line 1
    iget-object p0, p0, Lol0;->e:Lzi;

    .line 2
    .line 3
    if-eqz p0, :cond_8

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lzi;->g:Lye;

    .line 9
    .line 10
    if-eqz p0, :cond_7

    .line 11
    .line 12
    iget-object p0, p0, Lye;->e:Lne;

    .line 13
    .line 14
    iget-object v0, p0, Lne;->b:Ljava/lang/Object;

    .line 15
    .line 16
    monitor-enter v0

    .line 17
    :try_start_0
    iput p1, p0, Lne;->e:I

    .line 18
    .line 19
    iget-object v1, p0, Lne;->c:Lch;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 20
    .line 21
    monitor-exit v0

    .line 22
    if-nez v1, :cond_0

    .line 23
    .line 24
    goto :goto_3

    .line 25
    :cond_0
    const/4 v0, 0x0

    .line 26
    const/4 v2, 0x2

    .line 27
    const/4 v3, 0x1

    .line 28
    if-ne p1, v2, :cond_1

    .line 29
    .line 30
    move v4, v3

    .line 31
    goto :goto_0

    .line 32
    :cond_1
    move v4, v0

    .line 33
    :goto_0
    iput-boolean v4, p0, Lne;->f:Z

    .line 34
    .line 35
    invoke-virtual {v1}, Lch;->c()Ljava/util/LinkedHashSet;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    if-eqz v1, :cond_6

    .line 51
    .line 52
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v1

    .line 56
    check-cast v1, Lvf;

    .line 57
    .line 58
    instance-of v4, v1, Lxf;

    .line 59
    .line 60
    if-eqz v4, :cond_3

    .line 61
    .line 62
    check-cast v1, Lxf;

    .line 63
    .line 64
    goto :goto_2

    .line 65
    :cond_3
    const/4 v1, 0x0

    .line 66
    :goto_2
    if-eqz v1, :cond_2

    .line 67
    .line 68
    if-eq p1, v3, :cond_5

    .line 69
    .line 70
    if-eq p1, v2, :cond_4

    .line 71
    .line 72
    goto :goto_1

    .line 73
    :cond_4
    iget-object v1, v1, Lxf;->V:Lik1;

    .line 74
    .line 75
    iget-object v4, v1, Lik1;->k:Ljava/lang/Object;

    .line 76
    .line 77
    monitor-enter v4

    .line 78
    :try_start_1
    iput-boolean v0, v1, Lik1;->o:Z

    .line 79
    .line 80
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 81
    .line 82
    monitor-exit v4

    .line 83
    goto :goto_1

    .line 84
    :catchall_0
    move-exception p0

    .line 85
    monitor-exit v4

    .line 86
    throw p0

    .line 87
    :cond_5
    iget-object v1, v1, Lxf;->V:Lik1;

    .line 88
    .line 89
    iget-object v4, v1, Lik1;->k:Ljava/lang/Object;

    .line 90
    .line 91
    monitor-enter v4

    .line 92
    :try_start_2
    iput-boolean v3, v1, Lik1;->o:Z

    .line 93
    .line 94
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 95
    .line 96
    monitor-exit v4

    .line 97
    goto :goto_1

    .line 98
    :catchall_1
    move-exception p0

    .line 99
    monitor-exit v4

    .line 100
    throw p0

    .line 101
    :cond_6
    :goto_3
    return-void

    .line 102
    :catchall_2
    move-exception p0

    .line 103
    monitor-exit v0

    .line 104
    throw p0

    .line 105
    :cond_7
    const-string p0, "CameraX not initialized yet."

    .line 106
    .line 107
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 108
    .line 109
    .line 110
    :cond_8
    return-void
.end method

.method public final g()V
    .locals 1

    .line 1
    const-string v0, "CX:unbindAll"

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
    :try_start_0
    invoke-static {}, Lnh2;->a()V

    .line 11
    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-virtual {p0, v0}, Lol0;->f(I)V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lol0;->f:Lrl0;

    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    iget-object p0, p0, Lol0;->i:Ljava/util/HashSet;

    .line 23
    .line 24
    invoke-virtual {v0, p0}, Lrl0;->j(Ljava/util/HashSet;)V

    .line 25
    .line 26
    .line 27
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    .line 29
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 30
    .line 31
    .line 32
    return-void

    .line 33
    :catchall_0
    move-exception p0

    .line 34
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 35
    .line 36
    .line 37
    throw p0
.end method
