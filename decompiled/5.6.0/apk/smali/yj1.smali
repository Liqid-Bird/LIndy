.class public final Lyj1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lgk1;

.field public final b:Ltf1;

.field public final c:Ljava/lang/Object;

.field public d:Lzm;

.field public final e:Lk5;

.field public final f:Ls4;

.field public g:Z

.field public final h:Ljava/util/LinkedHashMap;

.field public final i:Ljava/util/LinkedHashMap;

.field public final j:Ljava/util/LinkedHashSet;

.field public final k:Ljava/util/LinkedHashSet;

.field public l:Ln11;

.field public m:Lz1;

.field public n:La2;

.field public o:Lr8;

.field public final p:Luj1;

.field public final q:Lk5;


# direct methods
.method public constructor <init>(Lgk1;Ltf1;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lyj1;->a:Lgk1;

    .line 8
    .line 9
    iput-object p2, p0, Lyj1;->b:Ltf1;

    .line 10
    .line 11
    new-instance p1, Ljava/lang/Object;

    .line 12
    .line 13
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object p1, p0, Lyj1;->c:Ljava/lang/Object;

    .line 17
    .line 18
    const/4 p1, 0x0

    .line 19
    invoke-static {p1}, Lmv1;->b(I)Lk5;

    .line 20
    .line 21
    .line 22
    move-result-object p2

    .line 23
    iput-object p2, p0, Lyj1;->e:Lk5;

    .line 24
    .line 25
    new-instance p2, Ls4;

    .line 26
    .line 27
    invoke-direct {p2}, Ls4;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object p2, p0, Lyj1;->f:Ls4;

    .line 31
    .line 32
    new-instance p2, Ljava/util/LinkedHashMap;

    .line 33
    .line 34
    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 35
    .line 36
    .line 37
    iput-object p2, p0, Lyj1;->h:Ljava/util/LinkedHashMap;

    .line 38
    .line 39
    new-instance p2, Ljava/util/LinkedHashMap;

    .line 40
    .line 41
    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 42
    .line 43
    .line 44
    iput-object p2, p0, Lyj1;->i:Ljava/util/LinkedHashMap;

    .line 45
    .line 46
    new-instance p2, Ljava/util/LinkedHashSet;

    .line 47
    .line 48
    invoke-direct {p2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 49
    .line 50
    .line 51
    iput-object p2, p0, Lyj1;->j:Ljava/util/LinkedHashSet;

    .line 52
    .line 53
    new-instance p2, Ljava/util/LinkedHashSet;

    .line 54
    .line 55
    invoke-direct {p2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 56
    .line 57
    .line 58
    iput-object p2, p0, Lyj1;->k:Ljava/util/LinkedHashSet;

    .line 59
    .line 60
    new-instance p2, Luj1;

    .line 61
    .line 62
    invoke-direct {p2, p0}, Luj1;-><init>(Lyj1;)V

    .line 63
    .line 64
    .line 65
    iput-object p2, p0, Lyj1;->p:Luj1;

    .line 66
    .line 67
    invoke-static {p1}, Lmv1;->b(I)Lk5;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    iput-object p1, p0, Lyj1;->q:Lk5;

    .line 72
    .line 73
    return-void
.end method


# virtual methods
.method public final a(Lap;)Ljava/lang/Object;
    .locals 16

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    const-string v2, "Update RepeatingRequest: "

    .line 6
    .line 7
    instance-of v3, v0, Lwj1;

    .line 8
    .line 9
    if-eqz v3, :cond_0

    .line 10
    .line 11
    move-object v3, v0

    .line 12
    check-cast v3, Lwj1;

    .line 13
    .line 14
    iget v4, v3, Lwj1;->b0:I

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
    iput v4, v3, Lwj1;->b0:I

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    new-instance v3, Lwj1;

    .line 27
    .line 28
    invoke-direct {v3, v1, v0}, Lwj1;-><init>(Lyj1;Lap;)V

    .line 29
    .line 30
    .line 31
    :goto_0
    iget-object v0, v3, Lwj1;->Z:Ljava/lang/Object;

    .line 32
    .line 33
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    iget v5, v3, Lwj1;->b0:I

    .line 38
    .line 39
    const/4 v6, 0x0

    .line 40
    const/4 v7, 0x1

    .line 41
    const/4 v8, 0x0

    .line 42
    if-eqz v5, :cond_2

    .line 43
    .line 44
    if-ne v5, v7, :cond_1

    .line 45
    .line 46
    iget-object v3, v3, Lwj1;->Y:Lm01;

    .line 47
    .line 48
    :try_start_0
    invoke-static {v0}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 49
    .line 50
    .line 51
    goto :goto_1

    .line 52
    :catch_0
    move-exception v0

    .line 53
    goto/16 :goto_8

    .line 54
    .line 55
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 56
    .line 57
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    return-object v8

    .line 61
    :cond_2
    invoke-static {v0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    new-instance v5, Lm01;

    .line 65
    .line 66
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 67
    .line 68
    .line 69
    :try_start_1
    iget-object v0, v1, Lyj1;->a:Lgk1;

    .line 70
    .line 71
    invoke-virtual {v0}, Lgk1;->a()Llf;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    iput-object v5, v3, Lwj1;->Y:Lm01;

    .line 76
    .line 77
    iput v7, v3, Lwj1;->b0:I

    .line 78
    .line 79
    invoke-virtual {v0, v3}, Llf;->b(Lap;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v0
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_1

    .line 83
    if-ne v0, v4, :cond_3

    .line 84
    .line 85
    return-object v4

    .line 86
    :cond_3
    move-object v3, v5

    .line 87
    :goto_1
    :try_start_2
    move-object v4, v0

    .line 88
    check-cast v4, Ljava/lang/AutoCloseable;
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_0

    .line 89
    .line 90
    :try_start_3
    move-object v0, v4

    .line 91
    check-cast v0, Lof;

    .line 92
    .line 93
    iget-object v5, v1, Lyj1;->c:Ljava/lang/Object;

    .line 94
    .line 95
    monitor-enter v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 96
    :try_start_4
    iget-object v7, v1, Lyj1;->j:Ljava/util/LinkedHashSet;

    .line 97
    .line 98
    invoke-interface {v7}, Ljava/util/Set;->isEmpty()Z

    .line 99
    .line 100
    .line 101
    move-result v7

    .line 102
    if-eqz v7, :cond_4

    .line 103
    .line 104
    move-object v9, v8

    .line 105
    goto :goto_2

    .line 106
    :cond_4
    iget-object v14, v1, Lyj1;->l:Ln11;

    .line 107
    .line 108
    iget-object v7, v1, Lyj1;->j:Ljava/util/LinkedHashSet;

    .line 109
    .line 110
    invoke-static {v7}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 111
    .line 112
    .line 113
    move-result-object v10

    .line 114
    iget-object v7, v1, Lyj1;->b:Ltf1;

    .line 115
    .line 116
    iget-object v9, v1, Lyj1;->l:Ln11;

    .line 117
    .line 118
    invoke-interface {v7, v9}, Ltf1;->b(Ln11;)Ljava/util/Map;

    .line 119
    .line 120
    .line 121
    move-result-object v7

    .line 122
    iget-object v9, v1, Lyj1;->h:Ljava/util/LinkedHashMap;

    .line 123
    .line 124
    invoke-static {v9}, Lbp0;->f(Ljava/util/LinkedHashMap;)Ljava/util/Map;

    .line 125
    .line 126
    .line 127
    move-result-object v9

    .line 128
    new-instance v11, Ljava/util/LinkedHashMap;

    .line 129
    .line 130
    invoke-direct {v11, v7}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 131
    .line 132
    .line 133
    invoke-virtual {v11, v9}, Ljava/util/AbstractMap;->putAll(Ljava/util/Map;)V

    .line 134
    .line 135
    .line 136
    iget-object v7, v1, Lyj1;->i:Ljava/util/LinkedHashMap;

    .line 137
    .line 138
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 139
    .line 140
    .line 141
    new-instance v12, Ljava/util/LinkedHashMap;

    .line 142
    .line 143
    invoke-direct {v12, v7}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 144
    .line 145
    .line 146
    sget-object v7, Lhf1;->b:Lzp0;

    .line 147
    .line 148
    iget-object v9, v1, Lyj1;->e:Lk5;

    .line 149
    .line 150
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 151
    .line 152
    .line 153
    sget-object v13, Lk5;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 154
    .line 155
    invoke-virtual {v13, v9}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->incrementAndGet(Ljava/lang/Object;)I

    .line 156
    .line 157
    .line 158
    move-result v9

    .line 159
    new-instance v13, Ljava/lang/Integer;

    .line 160
    .line 161
    invoke-direct {v13, v9}, Ljava/lang/Integer;-><init>(I)V

    .line 162
    .line 163
    .line 164
    invoke-interface {v12, v7, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    .line 166
    .line 167
    iget-object v7, v1, Lyj1;->k:Ljava/util/LinkedHashSet;

    .line 168
    .line 169
    invoke-static {v7}, Lfm;->B(Ljava/util/Collection;)Ljava/util/ArrayList;

    .line 170
    .line 171
    .line 172
    move-result-object v13

    .line 173
    iget-object v7, v1, Lyj1;->p:Luj1;

    .line 174
    .line 175
    invoke-virtual {v13, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 176
    .line 177
    .line 178
    new-instance v9, Le11;

    .line 179
    .line 180
    const/16 v15, 0x20

    .line 181
    .line 182
    invoke-direct/range {v9 .. v15}, Le11;-><init>(Ljava/util/List;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashMap;Ljava/util/ArrayList;Ln11;I)V

    .line 183
    .line 184
    .line 185
    :goto_2
    iget-object v7, v1, Lyj1;->d:Lzm;

    .line 186
    .line 187
    iput-boolean v6, v1, Lyj1;->g:Z

    .line 188
    .line 189
    iput-object v8, v1, Lyj1;->d:Lzm;

    .line 190
    .line 191
    sget-object v10, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 192
    .line 193
    :try_start_5
    monitor-exit v5

    .line 194
    if-nez v9, :cond_6

    .line 195
    .line 196
    iget-object v2, v0, Lof;->V:Lgs0;

    .line 197
    .line 198
    invoke-virtual {v2}, Lgs0;->a()Z

    .line 199
    .line 200
    .line 201
    move-result v2

    .line 202
    if-nez v2, :cond_5

    .line 203
    .line 204
    iget-object v0, v0, Lof;->W:Lnd0;

    .line 205
    .line 206
    invoke-virtual {v0, v8}, Lnd0;->d(Le11;)V

    .line 207
    .line 208
    .line 209
    goto :goto_3

    .line 210
    :cond_5
    const-string v2, "Cannot call stopRepeating on "

    .line 211
    .line 212
    const-string v5, " after close."

    .line 213
    .line 214
    invoke-static {v2, v0, v5}, Lb5;->p(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 215
    .line 216
    .line 217
    :goto_3
    iput-object v7, v3, Lm01;->V:Ljava/lang/Object;

    .line 218
    .line 219
    goto :goto_6

    .line 220
    :catchall_0
    move-exception v0

    .line 221
    move-object v2, v0

    .line 222
    goto :goto_7

    .line 223
    :cond_6
    if-eqz v7, :cond_7

    .line 224
    .line 225
    iget-object v5, v1, Lyj1;->c:Ljava/lang/Object;

    .line 226
    .line 227
    monitor-enter v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 228
    :try_start_6
    iget-object v10, v1, Lyj1;->f:Ls4;

    .line 229
    .line 230
    new-instance v11, Lvj1;

    .line 231
    .line 232
    iget-object v12, v1, Lyj1;->e:Lk5;

    .line 233
    .line 234
    iget v12, v12, Lk5;->a:I

    .line 235
    .line 236
    invoke-direct {v11, v12, v7}, Lvj1;-><init>(ILzm;)V

    .line 237
    .line 238
    .line 239
    invoke-virtual {v10, v11}, Ls4;->addLast(Ljava/lang/Object;)V

    .line 240
    .line 241
    .line 242
    iget-object v7, v1, Lyj1;->q:Lk5;

    .line 243
    .line 244
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 245
    .line 246
    .line 247
    sget-object v10, Lk5;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 248
    .line 249
    invoke-virtual {v10, v7}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->incrementAndGet(Ljava/lang/Object;)I

    .line 250
    .line 251
    .line 252
    move-result v7
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 253
    :try_start_7
    monitor-exit v5

    .line 254
    new-instance v5, Ljava/lang/Integer;

    .line 255
    .line 256
    invoke-direct {v5, v7}, Ljava/lang/Integer;-><init>(I)V

    .line 257
    .line 258
    .line 259
    goto :goto_4

    .line 260
    :catchall_1
    move-exception v0

    .line 261
    monitor-exit v5

    .line 262
    throw v0

    .line 263
    :cond_7
    :goto_4
    const-string v5, "CXCP"

    .line 264
    .line 265
    invoke-static {v5}, Lnf2;->e(Ljava/lang/String;)Z

    .line 266
    .line 267
    .line 268
    move-result v5

    .line 269
    if-eqz v5, :cond_8

    .line 270
    .line 271
    const-string v5, "CXCP"

    .line 272
    .line 273
    new-instance v7, Ljava/lang/StringBuilder;

    .line 274
    .line 275
    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 276
    .line 277
    .line 278
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 279
    .line 280
    .line 281
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    move-result-object v2

    .line 285
    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    .line 287
    .line 288
    :cond_8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 289
    .line 290
    .line 291
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 292
    .line 293
    .line 294
    iget-object v2, v0, Lof;->V:Lgs0;

    .line 295
    .line 296
    invoke-virtual {v2}, Lgs0;->a()Z

    .line 297
    .line 298
    .line 299
    move-result v2

    .line 300
    if-nez v2, :cond_9

    .line 301
    .line 302
    iget-object v2, v0, Lof;->W:Lnd0;

    .line 303
    .line 304
    invoke-virtual {v2, v9}, Lnd0;->d(Le11;)V

    .line 305
    .line 306
    .line 307
    goto :goto_5

    .line 308
    :cond_9
    const-string v2, "Cannot call startRepeating on "

    .line 309
    .line 310
    const-string v5, " after close."

    .line 311
    .line 312
    invoke-static {v2, v0, v5}, Lb5;->p(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 313
    .line 314
    .line 315
    :goto_5
    iget-object v2, v9, Le11;->b:Ljava/util/Map;

    .line 316
    .line 317
    invoke-virtual {v1, v0, v2}, Lyj1;->b(Lof;Ljava/util/Map;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 318
    .line 319
    .line 320
    :goto_6
    :try_start_8
    invoke-static {v4, v8}, Lsv1;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V
    :try_end_8
    .catch Ljava/util/concurrent/CancellationException; {:try_start_8 .. :try_end_8} :catch_0

    .line 321
    .line 322
    .line 323
    goto :goto_a

    .line 324
    :catchall_2
    move-exception v0

    .line 325
    :try_start_9
    monitor-exit v5

    .line 326
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 327
    :goto_7
    :try_start_a
    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 328
    :catchall_3
    move-exception v0

    .line 329
    :try_start_b
    invoke-static {v4, v2}, Lsv1;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 330
    .line 331
    .line 332
    throw v0
    :try_end_b
    .catch Ljava/util/concurrent/CancellationException; {:try_start_b .. :try_end_b} :catch_0

    .line 333
    :catch_1
    move-exception v0

    .line 334
    move-object v3, v5

    .line 335
    :goto_8
    const-string v2, "CXCP"

    .line 336
    .line 337
    invoke-static {v2}, Lnf2;->e(Ljava/lang/String;)Z

    .line 338
    .line 339
    .line 340
    move-result v2

    .line 341
    if-eqz v2, :cond_a

    .line 342
    .line 343
    const-string v2, "CXCP"

    .line 344
    .line 345
    new-instance v4, Ljava/lang/StringBuilder;

    .line 346
    .line 347
    const-string v5, "Cannot acquire session at "

    .line 348
    .line 349
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 350
    .line 351
    .line 352
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 353
    .line 354
    .line 355
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 356
    .line 357
    .line 358
    move-result-object v4

    .line 359
    invoke-static {v2, v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 360
    .line 361
    .line 362
    :cond_a
    iget-object v2, v1, Lyj1;->c:Ljava/lang/Object;

    .line 363
    .line 364
    monitor-enter v2

    .line 365
    :try_start_c
    iget-boolean v0, v1, Lyj1;->g:Z

    .line 366
    .line 367
    if-eqz v0, :cond_b

    .line 368
    .line 369
    iput-boolean v6, v1, Lyj1;->g:Z

    .line 370
    .line 371
    iget-object v0, v1, Lyj1;->d:Lzm;

    .line 372
    .line 373
    iput-object v0, v3, Lm01;->V:Ljava/lang/Object;

    .line 374
    .line 375
    iput-object v8, v1, Lyj1;->d:Lzm;

    .line 376
    .line 377
    goto :goto_9

    .line 378
    :catchall_4
    move-exception v0

    .line 379
    goto :goto_b

    .line 380
    :cond_b
    :goto_9
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 381
    .line 382
    monitor-exit v2

    .line 383
    :goto_a
    iget-object v0, v3, Lm01;->V:Ljava/lang/Object;

    .line 384
    .line 385
    check-cast v0, Lzm;

    .line 386
    .line 387
    if-eqz v0, :cond_c

    .line 388
    .line 389
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 390
    .line 391
    invoke-virtual {v0, v1}, Lej0;->S(Ljava/lang/Object;)Z

    .line 392
    .line 393
    .line 394
    :cond_c
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 395
    .line 396
    return-object v0

    .line 397
    :goto_b
    monitor-exit v2

    .line 398
    throw v0
.end method

.method public final b(Lof;Ljava/util/Map;)V
    .locals 10

    .line 1
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    if-eqz p2, :cond_0

    .line 8
    .line 9
    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    move-object v0, v1

    .line 15
    :goto_0
    instance-of v2, v0, Ljava/lang/Integer;

    .line 16
    .line 17
    if-eqz v2, :cond_1

    .line 18
    .line 19
    check-cast v0, Ljava/lang/Integer;

    .line 20
    .line 21
    goto :goto_1

    .line 22
    :cond_1
    move-object v0, v1

    .line 23
    :goto_1
    if-eqz v0, :cond_2

    .line 24
    .line 25
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    sget-object v2, Lz1;->b:Ljava/util/List;

    .line 30
    .line 31
    invoke-static {v0}, Lcv1;->a(I)Lz1;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    move-object v3, v0

    .line 36
    goto :goto_2

    .line 37
    :cond_2
    move-object v3, v1

    .line 38
    :goto_2
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 39
    .line 40
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    if-eqz p2, :cond_3

    .line 44
    .line 45
    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    goto :goto_3

    .line 50
    :cond_3
    move-object v0, v1

    .line 51
    :goto_3
    instance-of v2, v0, Ljava/lang/Integer;

    .line 52
    .line 53
    if-eqz v2, :cond_4

    .line 54
    .line 55
    check-cast v0, Ljava/lang/Integer;

    .line 56
    .line 57
    goto :goto_4

    .line 58
    :cond_4
    move-object v0, v1

    .line 59
    :goto_4
    if-eqz v0, :cond_7

    .line 60
    .line 61
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 62
    .line 63
    .line 64
    move-result v0

    .line 65
    sget-object v2, La2;->b:Ljava/util/List;

    .line 66
    .line 67
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 68
    .line 69
    .line 70
    move-result-object v2

    .line 71
    :cond_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 72
    .line 73
    .line 74
    move-result v4

    .line 75
    if-eqz v4, :cond_6

    .line 76
    .line 77
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v4

    .line 81
    move-object v5, v4

    .line 82
    check-cast v5, La2;

    .line 83
    .line 84
    iget v5, v5, La2;->a:I

    .line 85
    .line 86
    if-ne v5, v0, :cond_5

    .line 87
    .line 88
    goto :goto_5

    .line 89
    :cond_6
    move-object v4, v1

    .line 90
    :goto_5
    check-cast v4, La2;

    .line 91
    .line 92
    goto :goto_6

    .line 93
    :cond_7
    move-object v4, v1

    .line 94
    :goto_6
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 95
    .line 96
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 97
    .line 98
    .line 99
    if-eqz p2, :cond_8

    .line 100
    .line 101
    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object p2

    .line 105
    goto :goto_7

    .line 106
    :cond_8
    move-object p2, v1

    .line 107
    :goto_7
    instance-of v0, p2, Ljava/lang/Integer;

    .line 108
    .line 109
    if-eqz v0, :cond_9

    .line 110
    .line 111
    check-cast p2, Ljava/lang/Integer;

    .line 112
    .line 113
    goto :goto_8

    .line 114
    :cond_9
    move-object p2, v1

    .line 115
    :goto_8
    if-eqz p2, :cond_c

    .line 116
    .line 117
    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    .line 118
    .line 119
    .line 120
    move-result p2

    .line 121
    sget-object v0, Lr8;->b:Ljava/util/List;

    .line 122
    .line 123
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 128
    .line 129
    .line 130
    move-result v2

    .line 131
    if-eqz v2, :cond_b

    .line 132
    .line 133
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    move-result-object v2

    .line 137
    move-object v5, v2

    .line 138
    check-cast v5, Lr8;

    .line 139
    .line 140
    iget v5, v5, Lr8;->a:I

    .line 141
    .line 142
    if-ne v5, p2, :cond_a

    .line 143
    .line 144
    move-object v1, v2

    .line 145
    :cond_b
    check-cast v1, Lr8;

    .line 146
    .line 147
    :cond_c
    move-object v5, v1

    .line 148
    const/4 p2, 0x0

    .line 149
    const/4 v0, 0x1

    .line 150
    if-eqz v3, :cond_d

    .line 151
    .line 152
    iget-object v1, p0, Lyj1;->m:Lz1;

    .line 153
    .line 154
    invoke-virtual {v3, v1}, Lz1;->equals(Ljava/lang/Object;)Z

    .line 155
    .line 156
    .line 157
    move-result v1

    .line 158
    if-nez v1, :cond_d

    .line 159
    .line 160
    move v1, v0

    .line 161
    goto :goto_9

    .line 162
    :cond_d
    move v1, p2

    .line 163
    :goto_9
    if-eqz v4, :cond_e

    .line 164
    .line 165
    iget-object v2, p0, Lyj1;->n:La2;

    .line 166
    .line 167
    invoke-virtual {v4, v2}, La2;->equals(Ljava/lang/Object;)Z

    .line 168
    .line 169
    .line 170
    move-result v2

    .line 171
    if-nez v2, :cond_e

    .line 172
    .line 173
    move v2, v0

    .line 174
    goto :goto_a

    .line 175
    :cond_e
    move v2, p2

    .line 176
    :goto_a
    if-eqz v5, :cond_f

    .line 177
    .line 178
    iget-object v6, p0, Lyj1;->o:Lr8;

    .line 179
    .line 180
    invoke-virtual {v5, v6}, Lr8;->equals(Ljava/lang/Object;)Z

    .line 181
    .line 182
    .line 183
    move-result v6

    .line 184
    if-nez v6, :cond_f

    .line 185
    .line 186
    move p2, v0

    .line 187
    :cond_f
    if-nez v1, :cond_10

    .line 188
    .line 189
    if-nez v2, :cond_10

    .line 190
    .line 191
    if-eqz p2, :cond_14

    .line 192
    .line 193
    :cond_10
    const-string v0, "CXCP"

    .line 194
    .line 195
    invoke-static {v0}, Lnf2;->e(Ljava/lang/String;)Z

    .line 196
    .line 197
    .line 198
    move-result v6

    .line 199
    if-eqz v6, :cond_11

    .line 200
    .line 201
    new-instance v6, Ljava/lang/StringBuilder;

    .line 202
    .line 203
    const-string v7, "UseCaseCameraState: Updating 3A modes: AE("

    .line 204
    .line 205
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 206
    .line 207
    .line 208
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 209
    .line 210
    .line 211
    const-string v7, ", changed="

    .line 212
    .line 213
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    .line 215
    .line 216
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 217
    .line 218
    .line 219
    const-string v1, "), AF("

    .line 220
    .line 221
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    .line 223
    .line 224
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 225
    .line 226
    .line 227
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    .line 229
    .line 230
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 231
    .line 232
    .line 233
    const-string v1, "), AWB("

    .line 234
    .line 235
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    .line 237
    .line 238
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 239
    .line 240
    .line 241
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 242
    .line 243
    .line 244
    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 245
    .line 246
    .line 247
    const/16 p2, 0x29

    .line 248
    .line 249
    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 250
    .line 251
    .line 252
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 253
    .line 254
    .line 255
    move-result-object p2

    .line 256
    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    .line 258
    .line 259
    :cond_11
    const/4 v8, 0x0

    .line 260
    const/16 v9, 0x38

    .line 261
    .line 262
    const/4 v6, 0x0

    .line 263
    const/4 v7, 0x0

    .line 264
    move-object v2, p1

    .line 265
    invoke-static/range {v2 .. v9}, Lme;->a(Lof;Lz1;La2;Lr8;Ljava/util/List;Ljava/util/List;Ljava/util/List;I)Lov;

    .line 266
    .line 267
    .line 268
    if-eqz v3, :cond_12

    .line 269
    .line 270
    iput-object v3, p0, Lyj1;->m:Lz1;

    .line 271
    .line 272
    :cond_12
    if-eqz v4, :cond_13

    .line 273
    .line 274
    iput-object v4, p0, Lyj1;->n:La2;

    .line 275
    .line 276
    :cond_13
    if-eqz v5, :cond_14

    .line 277
    .line 278
    iput-object v5, p0, Lyj1;->o:Lr8;

    .line 279
    .line 280
    :cond_14
    return-void
.end method

.method public final c(Ljava/util/LinkedHashMap;Ljava/util/Map;Ljava/util/Set;Ln11;Ljava/util/Set;Lap;)Ljava/lang/Object;
    .locals 7

    .line 1
    const-string v0, "UseCaseCameraState#updateState: parameters = "

    .line 2
    .line 3
    instance-of v1, p6, Lxj1;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    move-object v1, p6

    .line 8
    check-cast v1, Lxj1;

    .line 9
    .line 10
    iget v2, v1, Lxj1;->b0:I

    .line 11
    .line 12
    const/high16 v3, -0x80000000

    .line 13
    .line 14
    and-int v4, v2, v3

    .line 15
    .line 16
    if-eqz v4, :cond_0

    .line 17
    .line 18
    sub-int/2addr v2, v3

    .line 19
    iput v2, v1, Lxj1;->b0:I

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    new-instance v1, Lxj1;

    .line 23
    .line 24
    invoke-direct {v1, p0, p6}, Lxj1;-><init>(Lyj1;Lap;)V

    .line 25
    .line 26
    .line 27
    :goto_0
    iget-object p6, v1, Lxj1;->Z:Ljava/lang/Object;

    .line 28
    .line 29
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    iget v3, v1, Lxj1;->b0:I

    .line 34
    .line 35
    const/4 v4, 0x1

    .line 36
    if-eqz v3, :cond_2

    .line 37
    .line 38
    if-ne v3, v4, :cond_1

    .line 39
    .line 40
    iget-object p0, v1, Lxj1;->Y:Lm01;

    .line 41
    .line 42
    invoke-static {p6}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    goto/16 :goto_2

    .line 46
    .line 47
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 48
    .line 49
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    const/4 p0, 0x0

    .line 53
    return-object p0

    .line 54
    :cond_2
    invoke-static {p6}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    new-instance p6, Lm01;

    .line 58
    .line 59
    invoke-direct {p6}, Ljava/lang/Object;-><init>()V

    .line 60
    .line 61
    .line 62
    iget-object v3, p0, Lyj1;->c:Ljava/lang/Object;

    .line 63
    .line 64
    monitor-enter v3

    .line 65
    :try_start_0
    const-string v5, "CXCP"

    .line 66
    .line 67
    invoke-static {v5}, Lnf2;->e(Ljava/lang/String;)Z

    .line 68
    .line 69
    .line 70
    move-result v5

    .line 71
    if-eqz v5, :cond_3

    .line 72
    .line 73
    const-string v5, "CXCP"

    .line 74
    .line 75
    new-instance v6, Ljava/lang/StringBuilder;

    .line 76
    .line 77
    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    const-string v0, ", internalParameters = "

    .line 84
    .line 85
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    const-string v0, ", streams = "

    .line 92
    .line 93
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    const-string v0, ", template = "

    .line 100
    .line 101
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    invoke-virtual {v6, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 105
    .line 106
    .line 107
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    .line 113
    .line 114
    goto :goto_1

    .line 115
    :catchall_0
    move-exception p0

    .line 116
    goto :goto_3

    .line 117
    :cond_3
    :goto_1
    if-eqz p1, :cond_4

    .line 118
    .line 119
    iget-object v0, p0, Lyj1;->h:Ljava/util/LinkedHashMap;

    .line 120
    .line 121
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 122
    .line 123
    .line 124
    iget-object v0, p0, Lyj1;->h:Ljava/util/LinkedHashMap;

    .line 125
    .line 126
    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 127
    .line 128
    .line 129
    :cond_4
    if-eqz p2, :cond_5

    .line 130
    .line 131
    iget-object p1, p0, Lyj1;->i:Ljava/util/LinkedHashMap;

    .line 132
    .line 133
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->clear()V

    .line 134
    .line 135
    .line 136
    iget-object p1, p0, Lyj1;->i:Ljava/util/LinkedHashMap;

    .line 137
    .line 138
    invoke-interface {p1, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 139
    .line 140
    .line 141
    :cond_5
    if-eqz p3, :cond_6

    .line 142
    .line 143
    iget-object p1, p0, Lyj1;->j:Ljava/util/LinkedHashSet;

    .line 144
    .line 145
    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 146
    .line 147
    .line 148
    iget-object p1, p0, Lyj1;->j:Ljava/util/LinkedHashSet;

    .line 149
    .line 150
    invoke-interface {p1, p3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 151
    .line 152
    .line 153
    :cond_6
    if-eqz p4, :cond_7

    .line 154
    .line 155
    iput-object p4, p0, Lyj1;->l:Ln11;

    .line 156
    .line 157
    :cond_7
    if-eqz p5, :cond_8

    .line 158
    .line 159
    iget-object p1, p0, Lyj1;->k:Ljava/util/LinkedHashSet;

    .line 160
    .line 161
    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 162
    .line 163
    .line 164
    iget-object p1, p0, Lyj1;->k:Ljava/util/LinkedHashSet;

    .line 165
    .line 166
    invoke-interface {p1, p5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 167
    .line 168
    .line 169
    :cond_8
    iget-object p1, p0, Lyj1;->d:Lzm;

    .line 170
    .line 171
    if-nez p1, :cond_9

    .line 172
    .line 173
    new-instance p1, Lzm;

    .line 174
    .line 175
    invoke-direct {p1}, Lzm;-><init>()V

    .line 176
    .line 177
    .line 178
    iput-object p1, p0, Lyj1;->d:Lzm;

    .line 179
    .line 180
    :cond_9
    iget-boolean p2, p0, Lyj1;->g:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 181
    .line 182
    if-eqz p2, :cond_a

    .line 183
    .line 184
    monitor-exit v3

    .line 185
    return-object p1

    .line 186
    :cond_a
    :try_start_1
    iput-boolean v4, p0, Lyj1;->g:Z

    .line 187
    .line 188
    iput-object p1, p6, Lm01;->V:Ljava/lang/Object;

    .line 189
    .line 190
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 191
    .line 192
    monitor-exit v3

    .line 193
    iput-object p6, v1, Lxj1;->Y:Lm01;

    .line 194
    .line 195
    iput v4, v1, Lxj1;->b0:I

    .line 196
    .line 197
    invoke-virtual {p0, v1}, Lyj1;->a(Lap;)Ljava/lang/Object;

    .line 198
    .line 199
    .line 200
    move-result-object p0

    .line 201
    if-ne p0, v2, :cond_b

    .line 202
    .line 203
    return-object v2

    .line 204
    :cond_b
    move-object p0, p6

    .line 205
    :goto_2
    iget-object p0, p0, Lm01;->V:Ljava/lang/Object;

    .line 206
    .line 207
    return-object p0

    .line 208
    :goto_3
    monitor-exit v3

    .line 209
    throw p0
.end method
